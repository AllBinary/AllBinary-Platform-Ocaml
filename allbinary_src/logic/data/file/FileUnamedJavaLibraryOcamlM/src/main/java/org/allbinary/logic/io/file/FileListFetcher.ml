(*

  AllBinary Open License Version 1
  Copyright (c) 2011 AllBinary
  
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
  
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
  
  Created By: Travis Berthelot
    
*)
(* Generated Code Do Not Modify *)
(* package org.allbinary.logic.io.file *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.logic.io.file.directory.DirectoryBooleanFileVisitor *)
(* import org.allbinary.logic.io.file.directory.DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor *)
(* import org.allbinary.logic.io.file.directory.DirectoryOrIncludeFileExtensionBooleanFileVisitor *)
(* import org.allbinary.logic.io.file.directory.SubDirectory *)
(* import org.allbinary.logic.io.file.filter.VisitorFileFilter *)
(* import org.allbinary.util.BasicArrayList *)
(* import org.allbinary.util.BasicArrayListD *)

class fileListFetcher () =
  object
    val mutable subDirectory : SubDirectory.subDirectory = (Obj.magic 0)
    method subDirectory = subDirectory
    method set_subDirectory value' = subDirectory <- value'
    

    method getFiles : 'return. string -> 'return = fun ((path : string)) ->
        begin
        (try
            let files : BasicArrayList.basicArrayList ref = ref (((subDirectory#search_j1 ((Obj.magic (java_call_static "AbFile.createAbFile" (Obj.repr (path)))))) :> BasicArrayList.basicArrayList)) in ();
            (Obj.magic (!files))
        with e -> begin
            ignore (prerr_endline (Printexc.to_string e));
            (print_endline (java_string_of (Obj.repr (((("Error: " ^ java_string_of (Obj.repr (e))) ^ "\nMsg: ") ^ (Printexc.to_string e))))))
        end);
        (Obj.magic ((Obj.magic 0)))
        end

    method getFiles_j1 : 'return. string -> 'return = fun ((path : string)) ->
        begin
        (try
            let files : BasicArrayList.basicArrayList ref = ref (((subDirectory#search_j1 ((Obj.magic (java_call_static "AbFile.createAbFile" (Obj.repr (path)))))) :> BasicArrayList.basicArrayList)) in ();
            (Obj.magic (!files))
        with e -> begin
            ignore (prerr_endline (Printexc.to_string e));
            (print_endline (java_string_of (Obj.repr (((("Error: " ^ java_string_of (Obj.repr (e))) ^ "\nMsg: ") ^ (Printexc.to_string e))))))
        end);
        (Obj.magic ((Obj.magic 0)))
        end
    

    method getFiles_j2 : 'return. string * string array -> 'return = fun ((path : string), (includeExtensions : string array)) ->
        begin
        (try
            let includeExtensionBasicArrayList : BasicArrayList.basicArrayList ref = ref (((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList)) in ();
            let size : int ref = ref ((Array.length includeExtensions)) in ();
            for index = 0 to !size - 1 do
                ignore (!includeExtensionBasicArrayList#add (includeExtensions.(index)))
            done;
            let visitorFileFilter : VisitorFileFilter.visitorFileFilter ref = ref (((new VisitorFileFilter.visitorFileFilter (((new DirectoryOrIncludeFileExtensionBooleanFileVisitor.directoryOrIncludeFileExtensionBooleanFileVisitor (!includeExtensionBasicArrayList)) : DirectoryOrIncludeFileExtensionBooleanFileVisitor.directoryOrIncludeFileExtensionBooleanFileVisitor :> VisitorInterface.visitorInterface))) :> VisitorFileFilter.visitorFileFilter)) in ();
            let files : BasicArrayList.basicArrayList ref = ref (((subDirectory#search_j2_FileFilter_AbFile (!visitorFileFilter, (Obj.magic (java_call_static "AbFile.createAbFile" (Obj.repr (path)))))) :> BasicArrayList.basicArrayList)) in ();
            (Obj.magic (!files))
        with e -> begin
            ignore (prerr_endline (Printexc.to_string e));
            (print_endline (java_string_of (Obj.repr (((("Error: " ^ java_string_of (Obj.repr (e))) ^ "\nMsg: ") ^ (Printexc.to_string e))))))
        end);
        (Obj.magic ((Obj.magic 0)))
        end

    method getFiles_j2_String_StringArr : 'return. string * string array -> 'return = fun ((path : string), (includeExtensions : string array)) ->
        begin
        (try
            let includeExtensionBasicArrayList : BasicArrayList.basicArrayList ref = ref (((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList)) in ();
            let size : int ref = ref ((Array.length includeExtensions)) in ();
            for index = 0 to !size - 1 do
                ignore (!includeExtensionBasicArrayList#add (includeExtensions.(index)))
            done;
            let visitorFileFilter : VisitorFileFilter.visitorFileFilter ref = ref (((new VisitorFileFilter.visitorFileFilter (((new DirectoryOrIncludeFileExtensionBooleanFileVisitor.directoryOrIncludeFileExtensionBooleanFileVisitor (!includeExtensionBasicArrayList)) : DirectoryOrIncludeFileExtensionBooleanFileVisitor.directoryOrIncludeFileExtensionBooleanFileVisitor :> VisitorInterface.visitorInterface))) :> VisitorFileFilter.visitorFileFilter)) in ();
            let files : BasicArrayList.basicArrayList ref = ref (((subDirectory#search_j2_FileFilter_AbFile (!visitorFileFilter, (Obj.magic (java_call_static "AbFile.createAbFile" (Obj.repr (path)))))) :> BasicArrayList.basicArrayList)) in ();
            (Obj.magic (!files))
        with e -> begin
            ignore (prerr_endline (Printexc.to_string e));
            (print_endline (java_string_of (Obj.repr (((("Error: " ^ java_string_of (Obj.repr (e))) ^ "\nMsg: ") ^ (Printexc.to_string e))))))
        end);
        (Obj.magic ((Obj.magic 0)))
        end
    

    method getFiles_j2_String_String : 'return. string * string -> 'return = fun ((path : string), (includeExtension : string)) ->
        begin
        (try
            let includeExtensionBasicArrayList : BasicArrayList.basicArrayList ref = ref (((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList)) in ();
            ignore (!includeExtensionBasicArrayList#add (includeExtension));
            let visitorFileFilter : VisitorFileFilter.visitorFileFilter ref = ref (((new VisitorFileFilter.visitorFileFilter (((new DirectoryOrIncludeFileExtensionBooleanFileVisitor.directoryOrIncludeFileExtensionBooleanFileVisitor (!includeExtensionBasicArrayList)) : DirectoryOrIncludeFileExtensionBooleanFileVisitor.directoryOrIncludeFileExtensionBooleanFileVisitor :> VisitorInterface.visitorInterface))) :> VisitorFileFilter.visitorFileFilter)) in ();
            let files : BasicArrayList.basicArrayList ref = ref (((subDirectory#search_j2_FileFilter_AbFile (!visitorFileFilter, (Obj.magic (java_call_static "AbFile.createAbFile" (Obj.repr (path)))))) :> BasicArrayList.basicArrayList)) in ();
            (Obj.magic (!files))
        with e -> begin
            ignore (prerr_endline (Printexc.to_string e));
            (print_endline (java_string_of (Obj.repr (((("Error: " ^ java_string_of (Obj.repr (e))) ^ "\nMsg: ") ^ (Printexc.to_string e))))))
        end);
        (Obj.magic ((Obj.magic 0)))
        end
    

    method getFiles_j3 : 'return. string * string * string -> 'return = fun ((path : string), (pathIncludes : string), (includeExtension : string)) ->
        begin
        (try
            let includeExtensionBasicArrayList : BasicArrayList.basicArrayList ref = ref (((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList)) in ();
            ignore (!includeExtensionBasicArrayList#add (includeExtension));
            let visitorFileFilter : VisitorFileFilter.visitorFileFilter ref = ref (((new VisitorFileFilter.visitorFileFilter (((new DirectoryOrIncludeFileExtensionBooleanFileVisitor.directoryOrIncludeFileExtensionBooleanFileVisitor (!includeExtensionBasicArrayList, pathIncludes)) : DirectoryOrIncludeFileExtensionBooleanFileVisitor.directoryOrIncludeFileExtensionBooleanFileVisitor :> VisitorInterface.visitorInterface))) :> VisitorFileFilter.visitorFileFilter)) in ();
            let files : BasicArrayList.basicArrayList ref = ref (((subDirectory#search_j2_FileFilter_AbFile (!visitorFileFilter, (Obj.magic (java_call_static "AbFile.createAbFile" (Obj.repr (path)))))) :> BasicArrayList.basicArrayList)) in ();
            (Obj.magic (!files))
        with e -> begin
            ignore (prerr_endline (Printexc.to_string e));
            (print_endline (java_string_of (Obj.repr (((("Error: " ^ java_string_of (Obj.repr (e))) ^ "\nMsg: ") ^ (Printexc.to_string e))))))
        end);
        (Obj.magic ((Obj.magic 0)))
        end
    

    method getTrackedFiles : 'return. string * string array -> 'return = fun ((path : string), (includeExtensions : string array)) ->
        begin
        (try
            let includeExtensionBasicArrayList : BasicArrayList.basicArrayList ref = ref (((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList)) in ();
            let size : int ref = ref ((Array.length includeExtensions)) in ();
            for index = 0 to !size - 1 do
                ignore (!includeExtensionBasicArrayList#add (includeExtensions.(index)))
            done;
            let visitorFileFilter : VisitorFileFilter.visitorFileFilter ref = ref (((new VisitorFileFilter.visitorFileFilter (((new DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.directoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor (!includeExtensionBasicArrayList)) : DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.directoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor :> VisitorInterface.visitorInterface))) :> VisitorFileFilter.visitorFileFilter)) in ();
            let files : BasicArrayList.basicArrayList ref = ref (((subDirectory#search_j2_FileFilter_AbFile (!visitorFileFilter, (Obj.magic (java_call_static "AbFile.createAbFile" (Obj.repr (path)))))) :> BasicArrayList.basicArrayList)) in ();
            (Obj.magic (!files))
        with e -> begin
            ignore (prerr_endline (Printexc.to_string e));
            (print_endline (java_string_of (Obj.repr (((("Error: " ^ java_string_of (Obj.repr (e))) ^ "\nMsg: ") ^ (Printexc.to_string e))))))
        end);
        (Obj.magic ((Obj.magic 0)))
        end

    method getTrackedFiles_j2_String_StringArr : 'return. string * string array -> 'return = fun ((path : string), (includeExtensions : string array)) ->
        begin
        (try
            let includeExtensionBasicArrayList : BasicArrayList.basicArrayList ref = ref (((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList)) in ();
            let size : int ref = ref ((Array.length includeExtensions)) in ();
            for index = 0 to !size - 1 do
                ignore (!includeExtensionBasicArrayList#add (includeExtensions.(index)))
            done;
            let visitorFileFilter : VisitorFileFilter.visitorFileFilter ref = ref (((new VisitorFileFilter.visitorFileFilter (((new DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.directoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor (!includeExtensionBasicArrayList)) : DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.directoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor :> VisitorInterface.visitorInterface))) :> VisitorFileFilter.visitorFileFilter)) in ();
            let files : BasicArrayList.basicArrayList ref = ref (((subDirectory#search_j2_FileFilter_AbFile (!visitorFileFilter, (Obj.magic (java_call_static "AbFile.createAbFile" (Obj.repr (path)))))) :> BasicArrayList.basicArrayList)) in ();
            (Obj.magic (!files))
        with e -> begin
            ignore (prerr_endline (Printexc.to_string e));
            (print_endline (java_string_of (Obj.repr (((("Error: " ^ java_string_of (Obj.repr (e))) ^ "\nMsg: ") ^ (Printexc.to_string e))))))
        end);
        (Obj.magic ((Obj.magic 0)))
        end
    

    method getTrackedFiles_j2_String_String : 'return. string * string -> 'return = fun ((path : string), (includeExtension : string)) ->
        begin
        (try
            let includeExtensionBasicArrayList : BasicArrayList.basicArrayList ref = ref (((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList)) in ();
            ignore (!includeExtensionBasicArrayList#add (includeExtension));
            let visitorFileFilter : VisitorFileFilter.visitorFileFilter ref = ref (((new VisitorFileFilter.visitorFileFilter (((new DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.directoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor (!includeExtensionBasicArrayList)) : DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.directoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor :> VisitorInterface.visitorInterface))) :> VisitorFileFilter.visitorFileFilter)) in ();
            let files : BasicArrayList.basicArrayList ref = ref (((subDirectory#search_j2_FileFilter_AbFile (!visitorFileFilter, (Obj.magic (java_call_static "AbFile.createAbFile" (Obj.repr (path)))))) :> BasicArrayList.basicArrayList)) in ();
            (Obj.magic (!files))
        with e -> begin
            ignore (prerr_endline (Printexc.to_string e));
            (print_endline (java_string_of (Obj.repr (((("Error: " ^ java_string_of (Obj.repr (e))) ^ "\nMsg: ") ^ (Printexc.to_string e))))))
        end);
        (Obj.magic ((Obj.magic 0)))
        end
    

    method getDirectories : 'return. string -> 'return = fun ((path : string)) ->
        begin
        (try
            let visitorFileFilter : VisitorFileFilter.visitorFileFilter ref = ref (((new VisitorFileFilter.visitorFileFilter (((new DirectoryBooleanFileVisitor.directoryBooleanFileVisitor ()) : DirectoryBooleanFileVisitor.directoryBooleanFileVisitor :> VisitorInterface.visitorInterface))) :> VisitorFileFilter.visitorFileFilter)) in ();
            let files : BasicArrayList.basicArrayList ref = ref (((subDirectory#search_j2_FileFilter_AbFile (!visitorFileFilter, (Obj.magic (java_call_static "AbFile.createAbFile" (Obj.repr (path)))))) :> BasicArrayList.basicArrayList)) in ();
            (Obj.magic (!files))
        with e -> begin
            ignore (prerr_endline (Printexc.to_string e));
            (print_endline (java_string_of (Obj.repr (((("Error: " ^ java_string_of (Obj.repr (e))) ^ "\nMsg: ") ^ (Printexc.to_string e))))))
        end);
        (Obj.magic ((Obj.magic 0)))
        end

    initializer
      begin
        subDirectory <- ((SubDirectory.getInstance ()) :> SubDirectory.subDirectory);
        ()
      end
  end
let () = java_register_constructor "FileListFetcher" (fun arguments -> Obj.repr (new fileListFetcher (Obj.obj arguments)))

let instance = (new fileListFetcher ())
let get_instance () = instance
let () = java_register_static "FileListFetcher.get_instance" (fun _ -> Obj.repr (get_instance ()))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic (instance))
        end
let () = java_register_static "FileListFetcher.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))


