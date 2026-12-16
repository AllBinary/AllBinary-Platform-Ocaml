#!/usr/bin/env bash

# Compiles the generated OCaml sources and archives this library's modules.
# OCaml module names come from the file names so all compiled modules go in one output directory.
# OCaml compiles modules in dependency order so ocamldep -sort orders the library and dependency sources.
# The compiled modules of each Maven dependency are unpacked into a directory per dependency under the dependency directory.

set -uo pipefail

export PATH="/usr/local/bin:/usr/bin:/bin:$PATH"

source_dir="$(cygpath -u "$1")"
output_dir="$(cygpath -u "$2")"
library_name="$3"
compiler="$4"
read -r -a compiler_flags <<< "$5"
fail_on_error="$6"
dependency_directory="$(cygpath -u "$7")"
shift 7

case "$compiler" in
    ocamlopt*) object_extension="cmx"; archive_extension="cmxa" ;;
    *) object_extension="cmo"; archive_extension="cma" ;;
esac

rm -rf "$output_dir"
mkdir -p "$output_dir"

# The runtime uses the OCaml system threads for java.lang.Thread
include_flags=(-I "$output_dir" -I +threads)

# Each Maven dependency is unpacked into its own directory. A module can be in more than one of them, like a platform class
# such as TsUtil, and OCaml needs one interface for a module so the one the other dependency modules were compiled with is used.
# The chosen files of every dependency are copied into one merged directory that is found with -I.
target_dir="$(dirname "$(dirname "$(dirname "$output_dir")")")"
merged_dir="$target_dir/ocaml-dependencies-merged"
rm -rf "$merged_dir"
mkdir -p "$merged_dir"
dependency_dirs=()
if [ -d "$dependency_directory" ]; then
    # 12-14 s12 (coordinator decision 2, Java class path order): the dependency folders in the order of the module's Maven class
    # path. maven-dependency-plugin unpack-dependencies unpacks the project's artifacts one after the other in the resolution
    # order that is the class path order, into a new folder each (target/ocaml-dependencies is new after clean), so the folders'
    # creation (birth) times give that order (name order breaks a tie; the modification time when there is no birth time).
    while IFS=$'\t' read -r _ candidate; do
        dependency_dirs+=("$candidate")
    done < <(for candidate in "$dependency_directory"/*/META-INF/ocaml; do
                 [ -d "$candidate" ] || continue
                 created="$(stat -c '%.9W' "${candidate%/META-INF/ocaml}" 2> /dev/null)"
                 case "$created" in ''|-|0|0.000000000|\?) created="$(stat -c '%.9Y' "${candidate%/META-INF/ocaml}")" ;; esac
                 printf '%s\t%s\n' "$created" "$candidate"
             done | sort -s -t$'\t' -k1,1n)
    # A dependency directory with the modules directly in it
    if [ "${#dependency_dirs[@]}" -eq 0 ] && compgen -G "$dependency_directory/*.cmi" > /dev/null; then
        dependency_dirs+=("$dependency_directory")
    fi
fi
if [ "${#dependency_dirs[@]}" -gt 0 ]; then
    declare -A module_dirs=()
    for dir in "${dependency_dirs[@]}"; do
        for cmi in "$dir"/*.cmi; do
            [ -e "$cmi" ] || continue
            module="${cmi##*/}"
            module="${module%.cmi}"
            module_dirs[$module]+="$dir"$'\n'
        done
    done
    # 12-14 s12 (coordinator decision 2): a module in more than one dependency, whose copies are the SAME JAVA CLASS (one package),
    # is taken from the dependency FIRST ON THE MODULE'S MAVEN CLASS PATH (dependency_dirs is in class path order, so the first
    # folder of module_dirs), like the JVM loads the first class of a name; a dependency unit compiled against another copy is
    # dropped by the check program generator and compiled again against the winner (run check, below). Copies that are DIFFERENT
    # Java classes with one simple name (org.allbinary.media.audio.BasicPlayer and org.microemu.midp.media.BasicPlayer: two
    # classes in Java, one module name in OCaml's flat module names) are not a class path question: as before s12, the copy most
    # of the using modules expect wins (checksum vote below). A copy's Java package is the "(* package .. *)" line of its source
    # in the jar (META-INF/ocaml/sources), else the qualified name string of its object file; an unknown package counts as
    # another class (the vote, as before).
    java_package_of() {
        local package_line
        if [ -f "$1/sources/$2.ml" ]; then
            package_line="$(grep -m 1 -E '^\(\* package [A-Za-z0-9_.]+ \*\)' "$1/sources/$2.ml")"
            if [ -n "$package_line" ]; then
                package_line="${package_line#(\* package }"
                printf '%s\n' "${package_line% \*)}"
            else
                printf '%s\n' "(default package)"
            fi
        elif [ -f "$1/$2.o" ]; then
            package_line="$(LC_ALL=C grep -aoP "[a-z][A-Za-z0-9_]*(\\.[A-Za-z0-9_]+)*(?=\\.$2(?![A-Za-z0-9_]))" "$1/$2.o" | head -1)"
            printf '%s\n' "$package_line"
        fi
    }
    # 12-15 s13 (speed only, the same packages): the package lines of a dependency's sources are read by one grep per dependency
    # folder (java_package_of started 3 processes for every copy of every duplicate module, ~2.5 min of a late module's build);
    # java_package_of is only called for a copy without a source in the jar.
    declare -A source_packages=()
    for dir in "${dependency_dirs[@]}"; do
        package_sources=("$dir"/sources/*.ml)
        [ -e "${package_sources[0]}" ] || continue
        for package_source in "${package_sources[@]}"; do
            package_source="${package_source##*/}"
            source_packages["$dir/${package_source%.ml}"]="(default package)"
        done
        while IFS= read -r package_line; do
            package_source="${package_line%%:*}"
            package_source="${package_source##*/}"
            package_line="${package_line#*:(\* package }"
            source_packages["$dir/${package_source%.ml}"]="${package_line%% \*)*}"
        done < <(grep -m 1 -HE '^\(\* package [A-Za-z0-9_.]+ \*\)' "${package_sources[@]}")
    done
    # vote_modules: "classes" = copies of different Java packages, "unknown" = a copy without a Java package (the runtime modules)
    declare -A vote_modules=()
    has_duplicates=false
    for module in "${!module_dirs[@]}"; do
        case "${module_dirs[$module]%$'\n'}" in *$'\n'*) ;; *) continue ;; esac
        mapfile -t dirs <<< "${module_dirs[$module]%$'\n'}"
        first_package=""
        for dir in "${dirs[@]}"; do
            package="${source_packages[$dir/$module]:-}"
            [ -n "$package" ] || package="$(java_package_of "$dir" "$module")"
            if [ -z "$package" ]; then
                vote_modules[$module]="unknown"
                has_duplicates=true
                break
            fi
            if [ -n "$first_package" ] && [ "$package" != "$first_package" ]; then
                vote_modules[$module]="classes"
                has_duplicates=true
                break
            fi
            first_package="$package"
        done
    done
    # The interface checksum and module name of every interface each dependency module imports (only for the vote)
    imports_file="$merged_dir/.imports"
    used_file="$merged_dir/.used"
    : > "$imports_file"
    : > "$used_file"
    # 12-10 OCaml check strength s8 (speed only, the same choice as before): the checksum of each dependency interface itself
    # (the first "<checksum> <module>" line of its own ocamlobjinfo part, what a run on that one .cmi gave) is kept from the
    # per folder run below, and the expected checksum of every duplicate module is counted in one awk. Before, each duplicate
    # module took 3-4 awk/sort/uniq forks and one ocamlobjinfo per folder copy (~60% of a module's build time).
    declare -A self_checksums=()
    declare -A expected_checksums=()
    if [ "$has_duplicates" = true ]; then
        # One ocamlobjinfo per dependency folder (a run per interface was slow on Windows): each interface's part of the
        # output starts with its File line, which gives the module name the awk used. A folder whose run fails is read one
        # interface at a time as before.
        for dir in "${dependency_dirs[@]}"; do
            cmis=()
            for cmi in "$dir"/*.cmi; do
                [ -e "$cmi" ] && cmis+=("$cmi")
            done
            [ "${#cmis[@]}" -gt 0 ] || continue
            if ocamlobjinfo "${cmis[@]}" > "$imports_file.part" 2> /dev/null; then
                while IFS=$'\t' read -r self_name self_checksum; do
                    self_checksums["$dir/$self_name"]="$self_checksum"
                done < <(awk -v imports="$imports_file" '/^File / { self = substr($0, 6); sub(/.*\//, "", self); sub(/\.cmi$/, "", self); seen = 0 } NF == 2 && $2 == self && !seen { seen = 1; print self "\t" $1 } NF == 2 && $2 != self { print self " " $1 " " $2 >> imports }' "$imports_file.part")
            else
                for cmi in "${cmis[@]}"; do
                    while IFS=$'\t' read -r self_name self_checksum; do
                        self_checksums["$dir/$self_name"]="$self_checksum"
                    done < <(ocamlobjinfo "$cmi" | awk -v self="$(basename "$cmi" .cmi)" -v imports="$imports_file" 'NF == 2 && $2 == self && !seen { seen = 1; print self "\t" $1 } NF == 2 && $2 != self { print self " " $1 " " $2 >> imports }')
                done
            fi
            rm -f "$imports_file.part"
        done
        # The dependency modules this library uses directly and through the interfaces they import.
        # Only their checksums count since those are the interfaces the library is compiled with.
        if [ "$(find "$source_dir" -type f -name '*.ml' | head -1)" != "" ]; then
            find "$source_dir" -type f -name '*.ml' -print0 | xargs -0 ocamldep -modules 2> /dev/null | cut -d: -f2- | tr ' ' '\n' | grep -v '^$' | sort -u > "$used_file.direct"
            awk 'FNR == NR { used[$1] = 1; queue[++count] = $1; next } { imports[$1] = imports[$1] " " $3 }
                END {
                    for (index_ = 1; index_ <= count; index_++) {
                        split(imports[queue[index_]], names, " ")
                        for (name in names) { if (!(names[name] in used)) { used[names[name]] = 1; queue[++count] = names[name] } }
                    }
                    for (name in used) print name
                }' "$used_file.direct" "$imports_file" > "$used_file"
            rm -f "$used_file.direct"
        fi
        # The checksum most of the used modules expect, otherwise the one most of the dependency modules expect, for every
        # module at once. A tie goes to the greater checksum, as the old `sort | uniq -c | sort -rn | awk 'NR == 1'` did
        # (GNU sort -r also reverses its last resort whole line comparison). The used names are read in BEGIN: an empty used
        # file gives no used module (the old FNR == NR form then printed nothing too).
        while read -r expected_name expected_checksum; do
            expected_checksums["$expected_name"]="$expected_checksum"
        done < <(awk -v used_path="$used_file" '
            BEGIN { while ((getline line < used_path) > 0) { split(line, parts, " "); used[parts[1]] = 1 } }
            { all[$3 SUBSEP $2]++; if ($1 in used) fromUsed[$3 SUBSEP $2]++ }
            END {
                for (key in fromUsed) {
                    split(key, parts, SUBSEP); name = parts[1]; checksum = parts[2]; count = fromUsed[key]
                    if (!(name in usedBest) || count > usedCount[name] || (count == usedCount[name] && (checksum "") > (usedBest[name] ""))) { usedBest[name] = checksum; usedCount[name] = count }
                }
                for (key in all) {
                    split(key, parts, SUBSEP); name = parts[1]; checksum = parts[2]; count = all[key]
                    if (!(name in allBest) || count > allCount[name] || (count == allCount[name] && (checksum "") > (allBest[name] ""))) { allBest[name] = checksum; allCount[name] = count }
                }
                for (name in allBest) print name " " ((name in usedBest) ? usedBest[name] : allBest[name])
            }' "$imports_file")
    fi
    merged_files=()
    # 12-14 s11: the dependency folder each merged module came from (its sources folder is used when the run check has to
    # compile the module again, below)
    declare -A chosen_dirs=()
    unknown_votes=()
    for module in "${!module_dirs[@]}"; do
        # The first folder on the class path (s12)
        chosen="${module_dirs[$module]%%$'\n'*}"
        if [ -n "${vote_modules[$module]:-}" ]; then
            # Different Java classes with one simple name: the checksum most of the used modules expect, otherwise the one most of
            # the dependency modules expect (counted above), as before s12
            mapfile -t dirs <<< "${module_dirs[$module]%$'\n'}"
            expected="${expected_checksums[$module]:-}"
            for dir in "${dirs[@]}"; do
                checksum="${self_checksums[$dir/$module]:-}"
                if [ -n "$expected" ] && [ "$checksum" = "$expected" ]; then
                    chosen="$dir"
                    break
                fi
            done
            # 12-15 s13 (coordinator): a vote that decides between different Java classes is listed with every class and the chosen
            # one; the modules without a Java package in the jars (the runtime modules every jar carries) are listed in one line
            if [ "${vote_modules[$module]}" = "classes" ]; then
                echo "OCaml merge: VOTE between different Java classes with the module name $module (checksum vote, not class path order), chosen ${source_packages[$chosen/$module]:-unknown package}.$module of ${chosen%/META-INF/ocaml}"
                for dir in "${dirs[@]}"; do
                    dependency_name="${dir%/META-INF/ocaml}"
                    echo "OCaml merge:   $module candidate ${source_packages[$dir/$module]:-unknown package}.$module checksum ${self_checksums[$dir/$module]:-unknown} in ${dependency_name##*/}"
                done
            else
                unknown_votes+=("$module")
            fi
        fi
        merged_files+=("$chosen/$module".*)
        chosen_dirs[$module]="$chosen"
    done
    [ "${#unknown_votes[@]}" -gt 0 ] && echo "OCaml merge: ${#unknown_votes[@]} modules without a Java package in the jars (runtime modules) taken by the checksum vote: ${unknown_votes[*]}"
    rm -f "$imports_file" "$used_file"
    # One cp for the chosen files of every module (a cp per module was slow on Windows)
    [ "${#merged_files[@]}" -gt 0 ] && cp "${merged_files[@]}" "$merged_dir/"
    for dir in "${dependency_dirs[@]}"; do
        cp "$dir"/*.cmxa "$dir"/*.cma "$dir"/*.a "$merged_dir/" 2> /dev/null || true
    done
    include_flags+=(-I "$merged_dir")
fi

sources=()
while IFS= read -r -d '' source; do
    sources+=("$source")
done < <(find "$source_dir" -type f -name '*.ml' -print0 | sort -z)

# Dependencies such as the Allbinary_java runtime module are compiled so the library modules can use them but are not archived
dependency_sources=()
for dependency_dir in "$@"; do
    dependency_dir="$(cygpath -u "$dependency_dir")"
    if [ -d "$dependency_dir" ]; then
        while IFS= read -r -d '' source; do
            dependency_sources+=("$source")
        done < <(find "$dependency_dir" -type f -name '*.ml' -print0 | sort -z)
    else
        echo "Warning: OCaml dependency source directory does not exist: $dependency_dir" >&2
    fi
done

compiled=0
failures=()
library_objects=()

if ! sorted_sources="$(ocamldep -sort "${dependency_sources[@]}" "${sources[@]}" 2> "$output_dir/ocamldep.log")"; then
    echo "Warning: ocamldep could not sort the sources so some modules may compile before modules they use. See $output_dir/ocamldep.log" >&2
fi

# A platform module, like org.allbinary.J2MEUtil, is in more than one library like a Java class on the class path.
# -no-keep-locs keeps source paths out of the interfaces so modules with the same signature have the same interface,
# and -opaque keeps modules from depending on the implementation of another so any library's version can be linked.
platform_flags=(-no-keep-locs -opaque)

for source in $sorted_sources; do
    module_file="${source##*/}"
    module_file="${module_file%.ml}"
    if "$compiler" -c "${compiler_flags[@]}" "${platform_flags[@]}" "${include_flags[@]}" -o "$output_dir/$module_file.$object_extension" "$source"; then
        for library_source in "${sources[@]}"; do
            if [ "$library_source" = "$source" ]; then
                compiled=$((compiled + 1))
                library_objects+=("$output_dir/$module_file.$object_extension")
            fi
        done
    else
        failures+=("$source")
    fi
done

if [ "${#library_objects[@]}" -gt 0 ]; then
    "$compiler" -a -o "$output_dir/$library_name.$archive_extension" "${library_objects[@]}" || failures+=("archive $library_name.$archive_extension")
fi

# 12-14 s11: the library's sources go in its jar (META-INF/ocaml/sources, not read by the merge) so a library that defines a
# class of this one again, which wins like the first class on a Java class path, can compile the units of this library that
# use that class again for its run check (below)
if [ "${#sources[@]}" -gt 0 ]; then
    mkdir -p "$output_dir/sources" && cp -f "${sources[@]}" "$output_dir/sources/" || failures+=("copy of the sources into $output_dir/sources")
fi

echo "OCaml modules compiled: $compiled of ${#sources[@]}"

# A library with no OCaml sources is only right when its Java project has none, otherwise the conversion is missing.
# The Java project is the same path in the Java tree: the tree folder without ocaml (workingocaml -> working) and the project
# folder without Ocaml (CommonJavaLibraryOcamlM -> CommonJavaLibraryM). OCAML_JAVA_TREE_PARENT is the folder of the Java trees
# for a copy of an OCaml tree somewhere else.
if [ "${#sources[@]}" -eq 0 ]; then
    tree_pattern='/(working|work|working_thirdparty|AllBinary-Platform-Integration)ocaml/'
    java_source_dir="$(printf '%s\n' "$source_dir" | sed -E "s#${tree_pattern}#/\\1/#; s#Ocaml([MP]?)(/|\$)#\\1\\2#g")"
    if [ ! -d "$java_source_dir" ] && [ -n "${OCAML_JAVA_TREE_PARENT:-}" ]; then
        java_source_dir="$(cygpath -u "$OCAML_JAVA_TREE_PARENT")/$(printf '%s\n' "$java_source_dir" | sed -E 's#^.*/(working|work|working_thirdparty|AllBinary-Platform-Integration)/#\1/#')"
    fi
    if [ "$java_source_dir" != "$source_dir" ] && [ -d "$java_source_dir" ]; then
        java_count="$(find "$java_source_dir" -type f -name '*.java' | wc -l)"
        if [ "$java_count" -gt 0 ]; then
            failures+=("no OCaml sources for the $java_count Java sources of $java_source_dir")
        fi
    fi
fi

# A late bound call by name, java_call_static "Class.method" or java_new "Class", is looked up when it runs so the compiler does
# not check it. The names each library registers are written next to its modules for the libraries that use it, and a call is a
# failure when its class registers other members (the class is linked) but not that name, like a dependency method that was
# removed or renamed. A class that registers nothing in the program fails too (12-09, below).
registered_file="$output_dir/$library_name.registered"
registration_pattern='java_register_(static|constructor) "[^"]+"'
if [ "${#sources[@]}" -gt 0 ]; then
    grep -ohE "$registration_pattern" "${sources[@]}" | sort -u > "$registered_file"
else
    : > "$registered_file"
fi
known_file="$output_dir/.registered-known"
{
    cat "$registered_file"
    [ "${#dependency_sources[@]}" -gt 0 ] && grep -ohE "$registration_pattern" "${dependency_sources[@]}"
    for dir in "${dependency_dirs[@]}"; do
        if compgen -G "$dir/*.registered" > /dev/null; then
            cat "$dir"/*.registered
        else
            # A dependency built before the names were written: every name like string in its archives counts as registered
            LC_ALL=C grep -aohE '[A-Z][A-Za-z0-9_]*(\.[A-Za-z_][A-Za-z0-9_]*)?' "$dir"/*.a "$dir"/*.cma 2> /dev/null | sort -u | awk '{ if (index($0, ".")) print "java_register_static \"" $0 "\""; else print "java_register_constructor \"" $0 "\"" }'
        fi
    done
} | sort -u > "$known_file"
if [ "${#sources[@]}" -gt 0 ]; then
    late_bound_report="$(grep -oHE '(java_call_static|java_new) "[^"]+"' "${sources[@]}" | awk -v known_file="$known_file" '
        BEGIN {
            while ((getline line < known_file) > 0) {
                split(line, parts, "\""); name = parts[2]
                if (line ~ /^java_register_static/) { statics[name] = 1; class_ = name; sub(/\.[^.]*$/, "", class_) } else { constructors[name] = 1; class_ = name }
                classes[class_] = 1
            }
        }
        {
            split($0, parts, "\""); name = parts[2]; file = $0; sub(/:[^:]*$/, "", file)
            if ($0 ~ /:java_call_static/) { found = (name in statics); class_ = name; sub(/\.[^.]*$/, "", class_) } else { found = (name in constructors); class_ = name }
            if (found) next
            if (class_ in classes) { if (!((name, file) in reported)) { reported[name, file] = 1; print "missing " name " (" file ")" } } else { unknown++; if (!(name in unknown_names)) { unknown_names[name] = 1; print "unregistered " name " (" file ")" } }
        }
        END { print "unknown " (unknown + 0) }')"
    # 12-09: a class registered nowhere in the program (this library, its dependencies and the runtime) is a run time
    # ClassNotFoundException / NoSuchMethodError when the call is reached, so it fails the library like a missing class fails
    # a Teal or C3 project: the class is registered in the runtime (Java library classes, allbinary_java_lang.ml), the
    # dependency is added, or the converter is fixed. Each name is listed once.
    while IFS= read -r line; do
        case "$line" in
            missing*) failures+=("late bound name not registered by its class: ${line#missing }") ;;
            unregistered*) failures+=("late bound name of a class registered nowhere in the program: ${line#unregistered }") ;;
            unknown*) [ "${line#unknown }" != "0" ] && echo "Late bound names of classes not registered in this library or its dependencies: ${line#unknown }" ;;
        esac
    done <<< "$late_bound_report"
fi
rm -f "$known_file"

# 12-09 check strength (Teal/C3 precedent): compiling only checks types, so the library is also linked into a program and
# run. The program is every unit: this library's modules and the runtime modules compiled above, every module of the merged
# dependency folder (like -linkall, so the late bound classes of the dependencies are registered), unix + threads and the C
# stubs of the runtime sources (Java_native). OCaml initializes every linked unit before the main unit, which runs each
# class's eager static code (static fields, static blocks, registrations); OcamlProgramGenerator writes the main unit, which
# then forces every lazy static cell of every class of this library (a converted Java throwable one leaves is reported and the
# run goes on; any other OCaml exception, like Failure, Not_found or an unresolved late bound name, makes the program exit 3
# after the count line) and prints "OCaml static initializers run: N (K left an exception)". The library fails on a link error, a crash (an
# exception the eager static code of a module leaves stops the program), a non zero exit, a timeout (OCAML_RUN_TIMEOUT,
# default 120 s) or a missing count line or one whose N is not the number of library sources. 12-12 (s9): the last two non
# empty run lines must be this build's run key line and the count line, and K must be the number of classes reported.
if [ "${#sources[@]}" -gt 0 ] && [ "${#failures[@]}" -eq 0 ]; then
    run_dir="$target_dir/ocaml-run"
    rm -rf "$run_dir"
    mkdir -p "$run_dir"
    generator="G:/mnt/bc/mydev/work/allbinary_src/JavaAsXmlToLanguageLibraryM/src/main/java/org/allbinary/converter/ocaml/OcamlProgramGenerator.java"
    run_failure=""
    if [ "$object_extension" != "cmx" ]; then
        run_failure="the run check needs ocamlopt (compiler $compiler)"
    else
        # The library's own units first (its runtime modules too), then the dependency units of other names
        link_candidates=("$output_dir"/*.cmx)
        if [ "${#dependency_dirs[@]}" -gt 0 ]; then
            for cmx in "$merged_dir"/*.cmx; do
                [ -e "$cmx" ] || continue
                [ -e "$output_dir/${cmx##*/}" ] || link_candidates+=("$cmx")
            done
        fi
        ocamlobjinfo "${link_candidates[@]}" > "$run_dir/objinfo.txt" 2> "$run_dir/objinfo.err" || run_failure="ocamlobjinfo failed (see $run_dir/objinfo.err)"
        : > "$run_dir/classes.txt"
        # 12-15 s13 (speed only): one cygpath for all sources
        mapfile -t windows_sources < <(printf '%s\n' "${sources[@]}" | cygpath -w -f -)
        for source_index in "${!sources[@]}"; do
            module_file="${sources[$source_index]##*/}"
            module_file="${module_file%.ml}"
            printf '%s\t%s\n' "${module_file^}" "${windows_sources[$source_index]%$'\r'}" >> "$run_dir/classes.txt"
        done
        # The runtime modules are linked first (their registrations of the Java library classes come before any static code)
        : > "$run_dir/runtime.txt"
        for source in "${dependency_sources[@]}"; do
            module_file="${source##*/}"
            module_file="${module_file%.ml}"
            printf '%s\n' "${module_file^}" >> "$run_dir/runtime.txt"
        done
        # 12-12 check strength s9 (XD Pascal / Mach precedent): a run key new for every build. The generator prints "OCaml static
        # initializers to run: N key K" and the main unit prints "OCaml run key: K" on the line before its count line; the run
        # passes only when its LAST TWO non empty lines are exactly those two lines with the generator's N and K (CR removed),
        # so a line printed by library code (a fake count line before a System.exit(0)) can not pass.
        run_key="k$(date +%s%N)r${RANDOM}${RANDOM}p$$"
        expected_count=""
        # 12-14 OCaml integration s11 (coordinator decision, option a): like the first class on a Java class path, a class this
        # library defines wins over a dependency's class of the same name (that dependency unit is not linked, as before). A
        # dependency unit compiled against the other version of such a class (it imports that interface with another checksum,
        # like TempMIDP's OpenGLESGraphics against TempMIDP's stand-in lcdui Graphics in the integration midp) can not be linked
        # with this library ("make inconsistent assumptions over interface"): the generator lists those units and the units that
        # import theirs in dropped.txt (exit 5). Each is compiled again here from the source its dependency's jar carries
        # (META-INF/ocaml/sources) against this library's interfaces, listed in the build output, and the generator runs again on
        # the units with the compiled ones in place of the dropped ones. A dropped unit without a source, one that does not
        # compile, or a second drop list fails the library. No dropped unit: the same program as before.
        dropped_file="$run_dir/dropped.txt"
        generator_status=0
        if [ -z "$run_failure" ]; then
            generated="$(java "$generator" "$(cygpath -w "$run_dir/objinfo.txt")" "$(cygpath -w "$run_dir/classes.txt")" "$(cygpath -w "$run_dir/jcheck_main.ml")" "$(cygpath -w "$run_dir/link.txt")" "$(cygpath -w "$run_dir/runtime.txt")" "$run_key" "$(cygpath -w "$dropped_file")" 2>&1 | tr -d '\r')"
            generator_status=$?
            if [ "$generator_status" = "5" ] && [ -f "$dropped_file" ]; then
                echo "$generated"
                recompiled_dir="$run_dir/recompiled"
                mkdir -p "$recompiled_dir"
                recompile_sources=()
                while IFS=$'\t' read -r dropped_unit dropped_path dropped_reason; do
                    [ -n "$dropped_unit" ] || continue
                    dropped_module="$(basename "$dropped_path" ".$object_extension")"
                    dropped_dir="${chosen_dirs[$dropped_module]:-}"
                    if [ -n "$dropped_dir" ] && [ -f "$dropped_dir/sources/$dropped_module.ml" ]; then
                        echo "OCaml check: dependency unit $dropped_unit dropped ($dropped_reason), compiled again from $dropped_dir/sources/$dropped_module.ml against this library's interfaces"
                        cp -f "$dropped_dir/sources/$dropped_module.ml" "$recompiled_dir/"
                        recompile_sources+=("$recompiled_dir/$dropped_module.ml")
                    else
                        echo "OCaml check: dependency unit $dropped_unit dropped ($dropped_reason), no source in ${dropped_dir:-its dependency}/sources"
                        run_failure="dependency unit $dropped_unit imports an interface this library defines with another checksum and its jar has no source to compile it again"
                    fi
                done < <(tr -d '\r' < "$dropped_file")
                # 12-14 s12 (coordinator decision 4, Java semantics): every dropped unit is compiled (a failure no longer stops the
                # others); the ones that do not compile against the linked interfaces are left out of the program only when Java
                # would never load them: the generator's --leave-out mode adds the units that import them and refuses (the module
                # fails) when a unit that stays imports one or names one late bound. Each left out unit is listed in the output.
                declare -A left_out=()
                if [ -z "$run_failure" ]; then
                    if ! recompile_sorted="$(ocamldep -sort -I "$recompiled_dir" "${recompile_sources[@]}" 2> "$recompiled_dir/ocamldep.log")"; then
                        recompile_sorted="${recompile_sources[*]}"
                    fi
                    : > "$run_dir/failed.txt"
                    recompile_failed=0
                    for source in $recompile_sorted; do
                        module_file="$(basename "$source" .ml)"
                        if ! "$compiler" -c "${compiler_flags[@]}" "${platform_flags[@]}" -I "$recompiled_dir" "${include_flags[@]}" -o "$recompiled_dir/$module_file.$object_extension" "$source" > "$recompiled_dir/$module_file.log" 2>&1; then
                            echo "OCaml check: dependency unit ${module_file^} does not compile against the linked interfaces: $(grep -m 1 -E '^Error' "$recompiled_dir/$module_file.log")"
                            printf '%s\n' "${module_file^}" >> "$run_dir/failed.txt"
                            recompile_failed=$((recompile_failed + 1))
                        fi
                    done
                    if [ "$recompile_failed" -gt 0 ]; then
                        leave_out_output="$(java "$generator" --leave-out "$(cygpath -w "$run_dir/objinfo.txt")" "$(cygpath -w "$run_dir/classes.txt")" "$(cygpath -w "$run_dir/runtime.txt")" "$(cygpath -w "$dropped_file")" "$(cygpath -w "$run_dir/failed.txt")" "$(cygpath -w "$run_dir/leftout.txt")" 2>&1 | tr -d '\r')"
                        leave_out_status=$?
                        printf '%s\n' "$leave_out_output"
                        if [ "$leave_out_status" != "0" ]; then
                            run_failure="dropped dependency units do not compile against this library's interfaces and are needed: $(printf '%s\n' "$leave_out_output" | head -c 2000) First error: $(head -c 2000 "$recompiled_dir/$(head -1 "$run_dir/failed.txt").log" 2> /dev/null)"
                        else
                            while IFS=$'\t' read -r left_unit left_path left_reason; do
                                [ -n "$left_unit" ] && left_out["$(basename "$left_path" ".$object_extension")"]=1
                            done < <(tr -d '\r' < "$run_dir/leftout.txt")
                        fi
                    fi
                fi
                # 12-15 s13: the library's own units that were compiled against a dropped unit keep the interface checksums that unit
                # assumed (javase-swt BareMain imports the root AllBinaryMidlet and with it the 2.0.4 MIDlet checksum): the generator
                # lists them in dropped.txt.own; each is compiled again from the library's source after the dropped units, for the
                # program only (the library's output is unchanged), and listed. One that does not compile fails the library.
                declare -A own_again=()
                own_again_dir="$run_dir/recompiled-own"
                if [ -z "$run_failure" ] && [ -s "$dropped_file.own" ]; then
                    mkdir -p "$own_again_dir"
                    own_again_sources=()
                    while IFS=$'\t' read -r own_unit own_path own_reason; do
                        [ -n "$own_unit" ] || continue
                        own_module="${own_path##*/}"
                        own_module="${own_module%.$object_extension}"
                        own_source=""
                        for source in "${sources[@]}"; do
                            source_module="${source##*/}"
                            [ "${source_module%.ml}" = "$own_module" ] && own_source="$source"
                        done
                        if [ -n "$own_source" ]; then
                            echo "OCaml check: library unit $own_unit compiled again for the program ($own_reason)"
                            cp -f "$own_source" "$own_again_dir/"
                            own_again_sources+=("$own_again_dir/$own_module.ml")
                            own_again[$own_module]=1
                        else
                            run_failure="library unit $own_unit has to be compiled again for the program ($own_reason) but its source was not found"
                        fi
                    done < <(tr -d '\r' < "$dropped_file.own")
                    if [ -z "$run_failure" ] && [ "${#own_again_sources[@]}" -gt 0 ]; then
                        if ! own_again_sorted="$(ocamldep -sort -I "$own_again_dir" -I "$recompiled_dir" "${own_again_sources[@]}" 2> "$own_again_dir/ocamldep.log")"; then
                            own_again_sorted="${own_again_sources[*]}"
                        fi
                        for source in $own_again_sorted; do
                            module_file="${source##*/}"
                            module_file="${module_file%.ml}"
                            if ! "$compiler" -c "${compiler_flags[@]}" "${platform_flags[@]}" -I "$own_again_dir" -I "$recompiled_dir" "${include_flags[@]}" -o "$own_again_dir/$module_file.$object_extension" "$source" > "$own_again_dir/$module_file.log" 2>&1; then
                                run_failure="library unit ${module_file^} does not compile again against the compiled dropped units: $(grep -m 1 -A 3 -E '^Error' "$own_again_dir/$module_file.log")"
                                break
                            fi
                        done
                    fi
                fi
                if [ -z "$run_failure" ]; then
                    link_candidates=()
                    for cmx in "$output_dir"/*.cmx; do
                        module_file="${cmx##*/}"
                        if [ -n "${own_again[${module_file%.cmx}]:-}" ]; then
                            link_candidates+=("$own_again_dir/$module_file")
                        else
                            link_candidates+=("$cmx")
                        fi
                    done
                    for cmx in "$recompiled_dir"/*.cmx; do
                        [ -e "$cmx" ] || continue
                        module_file="${cmx##*/}"
                        [ -n "${left_out[${module_file%.cmx}]:-}" ] || link_candidates+=("$cmx")
                    done
                    for cmx in "$merged_dir"/*.cmx; do
                        [ -e "$cmx" ] || continue
                        module_file="${cmx##*/}"
                        [ -e "$output_dir/$module_file" ] || [ -e "$recompiled_dir/$module_file" ] || [ -n "${left_out[${module_file%.cmx}]:-}" ] || link_candidates+=("$cmx")
                    done
                    mv -f "$dropped_file" "$run_dir/dropped-first.txt"
                    if ! ocamlobjinfo "${link_candidates[@]}" > "$run_dir/objinfo.txt" 2> "$run_dir/objinfo.err"; then
                        run_failure="ocamlobjinfo failed after compiling the dropped units again (see $run_dir/objinfo.err)"
                    else
                        generated="$(java "$generator" "$(cygpath -w "$run_dir/objinfo.txt")" "$(cygpath -w "$run_dir/classes.txt")" "$(cygpath -w "$run_dir/jcheck_main.ml")" "$(cygpath -w "$run_dir/link.txt")" "$(cygpath -w "$run_dir/runtime.txt")" "$run_key" "$(cygpath -w "$dropped_file")" 2>&1 | tr -d '\r')"
                        generator_status=$?
                        if [ "$generator_status" = "5" ]; then
                            run_failure="dependency units still import interfaces this library defines with another checksum after compiling the dropped units again: $(tr '\t\r\n' '  ;' < "$dropped_file")"
                        fi
                    fi
                fi
            fi
        fi
        if [ -z "$run_failure" ]; then
            if [ "$generator_status" != "0" ]; then
                run_failure="check program generator failed: $generated"
            else
                echo "$generated"
                to_run_line="$(printf '%s\n' "$generated" | grep -E '^OCaml static initializers to run: [0-9]+ key [A-Za-z0-9]+$')"
                if [[ "$to_run_line" =~ ^OCaml\ static\ initializers\ to\ run:\ ([0-9]+)\ key\ ([A-Za-z0-9]+)$ ]] && [ "${BASH_REMATCH[2]}" = "$run_key" ]; then
                    expected_count="${BASH_REMATCH[1]}"
                    [ "$expected_count" = "${#sources[@]}" ] || run_failure="the check program has $expected_count classes, the library ${#sources[@]} sources"
                else
                    run_failure="the check program generator printed no 'static initializers to run' line with this build's key"
                fi
            fi
        fi
        stub_objects=()
        if [ -z "$run_failure" ]; then
            for dependency_dir in "$@"; do
                dependency_dir="$(cygpath -u "$dependency_dir")"
                [ -d "$dependency_dir" ] || continue
                while IFS= read -r -d '' stub; do
                    stub_object="$run_dir/$(basename "$stub" .c).o"
                    if (cd "$run_dir" && "$compiler" -c -ccopt -O2 "$stub" > "$run_dir/stub.log" 2>&1); then
                        stub_objects+=("$stub_object")
                    else
                        run_failure="C stub $stub did not compile (see $run_dir/stub.log)"
                    fi
                done < <(find "$dependency_dir" -type f -name '*.c' -print0 | sort -z)
            done
        fi
        if [ -z "$run_failure" ]; then
            mapfile -t link_units < <(tr -d '\r' < "$run_dir/link.txt")
            # OCaml check session 3 (12-09): the link runs in $run_dir/l on hard links (copies if linking fails) of the units
            # by name, so the command has short names: with full paths a link command over ~64K characters made ocamlopt use
            # a response file whose quoted names flexlink can not read ("Cannot find file '/tmp/camlstartup..o'",
            # microemu-jsr-135 309 units)
            link_dir="$run_dir/l"
            mkdir -p "$link_dir"
            link_names=()
            link_files=()
            for link_unit in "${link_units[@]}"; do
                link_base="${link_unit##*/}"
                link_base="${link_base%.cmx}"
                link_files+=("$link_unit" "${link_unit%.cmx}.o")
                link_names+=("$link_base.cmx")
            done
            # 12-15 s13 (speed only, the same links): one ln for all units (4 processes per unit took ~4 min for 1000 units); one
            # ln per unit as before, or a copy, when it fails
            if ! ln -f "${link_files[@]}" "$link_dir/" 2>/dev/null; then
                for link_unit in "${link_units[@]}"; do
                    link_base="${link_unit##*/}"
                    link_base="${link_base%.cmx}"
                    ln -f "$link_unit" "$link_dir/$link_base.cmx" 2>/dev/null || cp -f "$link_unit" "$link_dir/$link_base.cmx" || run_failure="link unit $link_unit not found"
                    ln -f "${link_unit%.cmx}.o" "$link_dir/$link_base.o" 2>/dev/null || cp -f "${link_unit%.cmx}.o" "$link_dir/$link_base.o" || run_failure="link object of $link_unit not found"
                done
            fi
            link_stubs=()
            for stub_object in "${stub_objects[@]}"; do
                cp -f "$stub_object" "$link_dir/" && link_stubs+=("$(basename "$stub_object")")
            done
            # 12-16 s15 (coordinator decision 2): the main unit reads the interfaces of the units it is linked with: the library's own
            # units compiled again (recompiled-own) and the dependency units compiled again (recompiled) come first, as for their own
            # compiles (ImageCacheLazyJ2ME main read the stale output ImageCache.cmi, which imports the old Screen). No dropped unit:
            # neither folder exists and the command is the same as before.
            main_include_flags=()
            if [ -n "${own_again_dir:-}" ] && [ -d "$own_again_dir" ]; then
                main_include_flags+=(-I "$own_again_dir")
            fi
            if [ -n "${recompiled_dir:-}" ] && [ -d "$recompiled_dir" ]; then
                main_include_flags+=(-I "$recompiled_dir")
            fi
            main_include_flags+=("${include_flags[@]}")
            if [ -n "$run_failure" ]; then
                :
            elif ! "$compiler" -c -w -a "${platform_flags[@]}" "${main_include_flags[@]}" -o "$run_dir/jcheck_main.cmx" "$run_dir/jcheck_main.ml" > "$run_dir/main.log" 2>&1; then
                run_failure="check main unit did not compile: $(head -c 2000 "$run_dir/main.log")"
            elif ! cp -f "$run_dir/jcheck_main.cmx" "$run_dir/jcheck_main.o" "$link_dir/" || ! (cd "$link_dir" && "$compiler" -o "$run_dir/jcheck.exe" -I +threads unix.cmxa threads.cmxa "${link_stubs[@]}" "${link_names[@]}" jcheck_main.cmx > "$run_dir/link.log" 2>&1); then
                run_failure="link failed: $(head -c 3000 "$run_dir/link.log")"
            else
                run_output="$(cd "$run_dir" && timeout "${OCAML_RUN_TIMEOUT:-120}" ./jcheck.exe 2>&1 | tr -d '\r')"
                run_status=$?
                printf '%s\n' "$run_output" > "$run_dir/run.log"
                printf '%s\n' "$run_output" | grep -E '^OCaml static initializer exception: ' | head -50
                # The last two non empty lines must be the key line and the count line (s9); the classes the main unit reported
                # as leaving a Java throwable ("OCaml static initializer exception: <class>.") must be as many as the count says
                last_lines="$(printf '%s\n' "$run_output" | grep -v -E '^[[:space:]]*$' | tail -2)"
                key_line=""
                count_line=""
                if [ "$(printf '%s\n' "$last_lines" | wc -l)" = "2" ]; then
                    key_line="${last_lines%%$'\n'*}"
                    count_line="${last_lines#*$'\n'}"
                fi
                reported_classes="$(printf '%s\n' "$run_output" | grep -oE "^OCaml static initializer exception: [A-Za-z0-9_']+\." | sort -u | wc -l)"
                if [ "$run_status" != "0" ]; then
                    run_failure="run exit $run_status (124 = timeout): $(printf '%s\n' "$run_output" | tail -5)"
                elif [ "$key_line" != "OCaml run key: $run_key" ]; then
                    run_failure="the run did not end with this build's key line and the count line: $(printf '%s\n' "$run_output" | tail -5)"
                elif ! [[ "$count_line" =~ ^OCaml\ static\ initializers\ run:\ ([0-9]+)\ \(([0-9]+)\ left\ an\ exception\)$ ]]; then
                    run_failure="the last run line is not the static initializer count line: $(printf '%s\n' "$run_output" | tail -5)"
                else
                    echo "$count_line"
                    run_count="${BASH_REMATCH[1]}"
                    run_left="${BASH_REMATCH[2]}"
                    if [ "$run_count" != "$expected_count" ] || [ "$run_count" != "${#sources[@]}" ]; then
                        run_failure="static initializers run $run_count of ${#sources[@]} classes (generator $expected_count)"
                    elif [ "$run_left" != "$reported_classes" ]; then
                        run_failure="count line says $run_left classes left an exception, the run reported $reported_classes"
                    fi
                fi
            fi
        fi
    fi
    [ -n "$run_failure" ] && failures+=("run check: $run_failure")
fi

if [ "${#failures[@]}" -gt 0 ]; then
    echo "OCaml build failures: ${#failures[@]}" >&2
    printf '  %s\n' "${failures[@]}" >&2
    if [ "$fail_on_error" = "true" ]; then
        exit 1
    fi
fi
exit 0
