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
(* package org.allbinary.logic.io.file.directory *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.java.runtime.process.git.GitProcessHelper *)
(* import org.allbinary.logic.io.file.AbFile *)
(* import org.allbinary.logic.io.file.CommonDataFileStrings *)
(* import org.allbinary.logic.io.file.visitor.IncludeFileExtensionsBooleanFileVisitor *)
(* import org.allbinary.util.BasicArrayList *)
(* import org.allbinary.util.BasicArrayListD *)

let jskip_directoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor : bool ref = ref false
class directoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor ((filterStringBasicArrayList_arg : BasicArrayList.basicArrayList)) =
  object
    inherit IncludeFileExtensionsBooleanFileVisitor.includeFileExtensionsBooleanFileVisitor (filterStringBasicArrayList_arg) as super
    val mutable trackedStrings : TrackedStrings.trackedStrings = (Obj.magic 0)
    method trackedStrings = trackedStrings
    method set_trackedStrings value' = trackedStrings <- value'
    val mutable gitProcessHelper : GitProcessHelper.gitProcessHelper = (Obj.magic 0)
    method gitProcessHelper = gitProcessHelper
    method set_gitProcessHelper value' = gitProcessHelper <- value'
    val mutable includesString : string = ""
    method includesString = includesString
    method set_includesString value' = includesString <- value'
    
    
    

    method visit_j1 : 'any1. 'any1 -> bool = fun (file) ->
        let file = Obj.repr file in
        try
        begin
        if ((Obj.magic file)#isDirectory ()) then begin
            raise (Java_return (Obj.repr (true)))
        end;
        if (((Obj.repr (includesString)) == (Obj.repr ((Obj.magic 0)))) || ((java_string_index_of ((Obj.magic file)#getAbsolutePath ()) (Obj.repr (includesString))) >= 0)) then begin
            raise (Java_return (Obj.repr ((super#visit_j1_AbFile ((Obj.magic file))))))
        end else begin
            raise (Java_return (Obj.repr (false)))
        end
        end
        with Java_return value -> Obj.obj value [@@warning "-7-20"]

    method visit_j1_AbFile : 'any1. 'any1 -> bool = fun (file) ->
        let file = Obj.repr file in
        try
        begin
        if ((Obj.magic file)#isDirectory ()) then begin
            raise (Java_return (Obj.repr (true)))
        end;
        if (((Obj.repr (includesString)) == (Obj.repr ((Obj.magic 0)))) || ((java_string_index_of ((Obj.magic file)#getAbsolutePath ()) (Obj.repr (includesString))) >= 0)) then begin
            raise (Java_return (Obj.repr ((super#visit_j1_AbFile ((Obj.magic file))))))
        end else begin
            raise (Java_return (Obj.repr (false)))
        end
        end
        with Java_return value -> Obj.obj value [@@warning "-7-20"]
    

    method visit : 'any1. 'any1 * string -> bool = fun (file, (fileNameString : string)) ->
        let file = Obj.repr file in
        try
        begin
        let filePath : string ref = ref (((Obj.magic file)#getPath ())) in ();
        if (super#visit_j2 ((Obj.magic file), fileNameString)) then begin
            if (not ((((java_string_contains (!filePath) (trackedStrings#aPPLICATION)) || (java_string_contains (!filePath) (trackedStrings#aPP))) || (java_string_contains (!filePath) (trackedStrings#hTML_TEMP))))) then begin
                if (not (((java_string_contains (!filePath) (trackedStrings#tARGET_PATH_WINDOWS)) || (java_string_contains (!filePath) (trackedStrings#tARGET_PATH_UNIX))))) then begin
                    if (gitProcessHelper#isTracked ((Obj.magic file))) then begin
                        raise (Java_return (Obj.repr (true)))
                    end else begin
                        ()
                    end
                end else begin
                    ()
                end
            end else begin
                ()
            end
        end;
        false
        end
        with Java_return value -> Obj.obj value [@@warning "-7-20"]

    method visit_j2 : 'any1. 'any1 * string -> bool = fun (file, (fileNameString : string)) ->
        let file = Obj.repr file in
        try
        begin
        let filePath : string ref = ref (((Obj.magic file)#getPath ())) in ();
        if (super#visit_j2 ((Obj.magic file), fileNameString)) then begin
            if (not ((((java_string_contains (!filePath) (trackedStrings#aPPLICATION)) || (java_string_contains (!filePath) (trackedStrings#aPP))) || (java_string_contains (!filePath) (trackedStrings#hTML_TEMP))))) then begin
                if (not (((java_string_contains (!filePath) (trackedStrings#tARGET_PATH_WINDOWS)) || (java_string_contains (!filePath) (trackedStrings#tARGET_PATH_UNIX))))) then begin
                    if (gitProcessHelper#isTracked ((Obj.magic file))) then begin
                        raise (Java_return (Obj.repr (true)))
                    end else begin
                        ()
                    end
                end else begin
                    ()
                end
            end else begin
                ()
            end
        end;
        false
        end
        with Java_return value -> Obj.obj value [@@warning "-7-20"]

    initializer
      begin
        let jskip = !jskip_directoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor in jskip_directoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor := false;
        trackedStrings <- ((TrackedStrings.getInstance ()) :> TrackedStrings.trackedStrings);
        gitProcessHelper <- ((GitProcessHelper.getInstance ()) :> GitProcessHelper.gitProcessHelper);
        ();
        if not jskip then begin ();
        (* super(...) is the inherit clause *) ();
        includesString <- (Obj.magic 0)
        end
      end
    method jvmBinaryClassName () = "org.allbinary.logic.io.file.directory.DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor"
  end
(* Java overloaded constructors: an OCaml class has one constructor *)
let jinit_directoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor_2 (jself : Obj.t) ((filterStringBasicArrayList_arg : BasicArrayList.basicArrayList), (includesString_arg : string)) : unit =
  let self : directoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor = Obj.magic jself in
        (* super(...) is the inherit clause *) ();
        self#set_includesString (includesString_arg);
  ignore self [@@warning "-26-27-32"]
let () = java_register_constructor "DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor" (fun arguments -> Obj.repr (new directoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor (Obj.obj arguments)))
let new_directoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor_2 ((filterStringBasicArrayList_arg : BasicArrayList.basicArrayList), (includesString_arg : string)) =
  jskip_directoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor := true;
  let self = new directoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor ((Obj.magic filterStringBasicArrayList_arg)) in
        (* super(...) is the inherit clause *) ();
        self#set_includesString (includesString_arg);
  self [@@warning "-26-27"]
let () = java_register_constructor "DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor:2" (fun arguments -> Obj.repr (new_directoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor_2 (Obj.obj arguments)))

let main ((_args : string array)) : unit =
        begin
        let commonFileStrings : CommonDataFileStrings.commonDataFileStrings ref = ref (((CommonDataFileStrings.getInstance ()) :> CommonDataFileStrings.commonDataFileStrings)) in ();
        let list : BasicArrayList.basicArrayList ref = ref (((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList)) in ();
        ignore ((!list)#add ((!commonFileStrings)#jAVA));
        let filePath : string ref = ref ("G:\\mnt\\bc\\mydev\\games\\ZeptoRacer\\platform\\j2se\\ZeptoRacerStaticPathsJ2SEM\\target\\dependency\\org\\allbinary\\logic\\system\\security\\licensing\\ZeptoRacerPCClientInformation.java") in ();
        let result : bool ref = ref (((new directoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor (!list))#visit_j1_AbFile ((Obj.magic (java_call_static "AbFile.createAbFileFromRawPath" (Obj.repr (!filePath))))))) in ();
        (print_endline (java_string_of (Obj.repr (((!filePath ^ " is Tracked: ") ^ java_string_of (Obj.repr (!result)))))))
        end
let () = java_register_static "DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.main" (fun arguments -> Obj.repr (main (Obj.obj arguments)))


