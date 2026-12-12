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
(* package org.allbinary.input.automation *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.logic.io.file.FilePathData *)
(* import org.allbinary.logic.string.StringMaker *)

let sAVE_PATH_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_sAVE_PATH : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !sAVE_PATH_cell with Lazy.Undefined -> java_null)
let set_sAVE_PATH value' = sAVE_PATH_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "ImageOutputData.get_sAVE_PATH" (fun _ -> Obj.repr (get_sAVE_PATH ()))
let () = java_register_static "ImageOutputData.set_sAVE_PATH" (fun value' -> set_sAVE_PATH value'; Obj.repr ())
class imageOutputData () =
  object
    

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.input.automation.ImageOutputData"
  end
let () = java_register_constructor "ImageOutputData" (fun arguments -> Obj.repr (new imageOutputData (Obj.obj arguments)))

let () = sAVE_PATH_cell := lazy (Obj.repr ((java_string_of (Obj.repr (((((new StringMaker.stringMaker ())#append ((java_system_get_property ("user.dir"))))#appendchar ((Obj.magic (java_call_static "FilePathData.getInstance" (Obj.repr ())))#sEPARATORCHAR))#append ("saves"))#appendchar ((Obj.magic (java_call_static "FilePathData.getInstance" (Obj.repr ())))#sEPARATORCHAR))))))


