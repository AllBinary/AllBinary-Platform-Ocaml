(*
 
  AllBinary Open License Version 1 
  Copyright (c) 2026 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
*)
(* Generated Code Do Not Modify *)
(* package org.allbinary.java.runtime.process.git *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.io.File *)
(* import java.io.IOException *)
(* import java.nio.charset.StandardCharsets *)
(* import java.util.ArrayList *)
(* import java.util.List *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.io.file.AbFile *)
(* import org.allbinary.logic.io.file.AbFileNativeUtil *)
(* import org.allbinary.logic.io.file.directory.TrackedStrings *)
(* import org.allbinary.logic.string.StringMaker *)
(* import org.allbinary.string.CommonStrings *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "GitProcessHelper.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "GitProcessHelper.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class gitProcessHelper () =
  object (self)
    val mutable trackedStrings : TrackedStrings.trackedStrings = (Obj.magic 0)
    method trackedStrings = trackedStrings
    method set_trackedStrings value' = trackedStrings <- value'
    
    

    method trackedFiles_j2 : 'return. string * string -> 'return = fun ((rootAsString : string), (pathspec : string)) ->
        begin
        (Obj.magic ((self#trackedFiles_j3 (rootAsString, pathspec, ".java"))))
        end
    

    method trackedFiles : 'return. string * string * string -> 'return = fun ((rootAsString : string), (pathspec : string), (suffix : string)) ->
        begin
        let process : Obj.t ref = ref ((Obj.repr (((new ProcessBuilder.processBuilder (trackedStrings#gIT_COMMAND, trackedStrings#cHANGE_DIRECTORY_OPTION, rootAsString, trackedStrings#lIST_FILES_COMMAND, trackedStrings#sEP_BY_NULL_CHAR_INSTEAD_OF_NEW_LINE, trackedStrings#pATHSPEC_SEPARATOR, pathspec))#redirectError ((ProcessBuilder.get_redirect ())#iNHERIT))#start ()))) in ();
        let output : int array ref = ref ((((Obj.magic (!process))#getInputStream ())#readAllBytes ())) in ();
        let exitCode : int ref = ref (((Obj.magic (!process))#waitFor ())) in ();
        if (!exitCode <> 0) then begin
            raise (Allbinary_java_exception.java_exception "IllegalStateException" (Obj.repr ((java_string_of (Obj.repr (((((new StringMaker.stringMaker ())#append ("git ls-files failed for "))#append (rootAsString))#append (" with exit code "))#appendint (!exitCode)))))))
        end;
        let files : Obj.t ref = ref ((Obj.repr (new java_vector ()))) in ();
        let start : int ref = ref (0) in ();
        let relativePath : string ref = ref ("") in ();
        for index = 0 to (Array.length (!output)) - 1 do
            if (!output.(index) = 0) then begin
                relativePath := (Obj.obj (java_new "String" (Obj.repr (!output, !start, (index - !start), (StandardCharsets.get_uTF_8 ())))));
                if (String.ends_with ~suffix:(suffix) (!relativePath)) then begin
                    ignore ((Obj.magic (!files))#add (!relativePath))
                end;
                start := (index + 1)
            end
        done;
        (Obj.magic ((Obj.magic !files)))
        end

    method trackedFiles_j3 : 'return. string * string * string -> 'return = fun ((rootAsString : string), (pathspec : string), (suffix : string)) ->
        begin
        let process : Obj.t ref = ref ((Obj.repr (((new ProcessBuilder.processBuilder (trackedStrings#gIT_COMMAND, trackedStrings#cHANGE_DIRECTORY_OPTION, rootAsString, trackedStrings#lIST_FILES_COMMAND, trackedStrings#sEP_BY_NULL_CHAR_INSTEAD_OF_NEW_LINE, trackedStrings#pATHSPEC_SEPARATOR, pathspec))#redirectError ((ProcessBuilder.get_redirect ())#iNHERIT))#start ()))) in ();
        let output : int array ref = ref ((((Obj.magic (!process))#getInputStream ())#readAllBytes ())) in ();
        let exitCode : int ref = ref (((Obj.magic (!process))#waitFor ())) in ();
        if (!exitCode <> 0) then begin
            raise (Allbinary_java_exception.java_exception "IllegalStateException" (Obj.repr ((java_string_of (Obj.repr (((((new StringMaker.stringMaker ())#append ("git ls-files failed for "))#append (rootAsString))#append (" with exit code "))#appendint (!exitCode)))))))
        end;
        let files : Obj.t ref = ref ((Obj.repr (new java_vector ()))) in ();
        let start : int ref = ref (0) in ();
        let relativePath : string ref = ref ("") in ();
        for index = 0 to (Array.length (!output)) - 1 do
            if (!output.(index) = 0) then begin
                relativePath := (Obj.obj (java_new "String" (Obj.repr (!output, !start, (index - !start), (StandardCharsets.get_uTF_8 ())))));
                if (String.ends_with ~suffix:(suffix) (!relativePath)) then begin
                    ignore ((Obj.magic (!files))#add (!relativePath))
                end;
                start := (index + 1)
            end
        done;
        (Obj.magic ((Obj.magic !files)))
        end
    

    method isTracked : 'any1. 'any1 -> bool = fun (file) ->
        let file = Obj.repr file in
        begin
        (try
            let nativeFile : java_file ref = ref (((AbFileNativeUtil.get ((Obj.magic file))) :> java_file)) in ();
            let parentFile : java_file ref = ref ((((Obj.magic (((!nativeFile))#getParentFile ())) : java_file) :> java_file)) in ();
            let process : Obj.t ref = ref ((Obj.repr (((new ProcessBuilder.processBuilder (trackedStrings#gIT_COMMAND, trackedStrings#cHANGE_DIRECTORY_OPTION, ((!parentFile)#getPath ()), trackedStrings#lIST_FILES_COMMAND, trackedStrings#eRROR_UNMATCH_OPTION, trackedStrings#pATHSPEC_SEPARATOR, ((!nativeFile)#getName ())))#redirectErrorStream (true))#start ()))) in ();
            ignore (((Obj.magic (!process))#getInputStream ())#readAllBytes ());
            (((Obj.magic (!process))#waitFor ()) == 0)
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            false
        end)
        end [@@warning "-20"]

    initializer
      begin
        trackedStrings <- ((TrackedStrings.getInstance ()) :> TrackedStrings.trackedStrings);
        ();
        let logUtil : Obj.t ref = ref ((Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))))) in ();
        let commonStrings : CommonStrings.commonStrings ref = ref (((CommonStrings.getInstance ()) :> CommonStrings.commonStrings)) in ();
        let tHIS_IS_SLOW : string ref = ref ("This is slow consider path exclusion instead") in ();
        ignore ((Obj.magic (!logUtil))#putF (!tHIS_IS_SLOW, (Obj.magic self), (!commonStrings)#cONSTRUCTOR))
      end
    method jvmBinaryClassName () = "org.allbinary.java.runtime.process.git.GitProcessHelper"
  end
let () = java_register_constructor "GitProcessHelper" (fun arguments -> Obj.repr (new gitProcessHelper (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "GitProcessHelper.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new gitProcessHelper ())))


