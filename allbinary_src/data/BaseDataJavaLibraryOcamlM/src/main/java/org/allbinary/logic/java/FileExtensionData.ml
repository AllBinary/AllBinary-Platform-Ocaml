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
(* package org.allbinary.logic.java *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "FileExtensionData.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "FileExtensionData.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class fileExtensionData () =
  object
    val mutable dOT_JAVA_SOURCE : string = ""
    method dOT_JAVA_SOURCE = dOT_JAVA_SOURCE
    method set_dOT_JAVA_SOURCE value' = dOT_JAVA_SOURCE <- value'
    val mutable jAVA_SOURCE : string = ""
    method jAVA_SOURCE = jAVA_SOURCE
    method set_jAVA_SOURCE value' = jAVA_SOURCE <- value'
    

    initializer
      begin
        dOT_JAVA_SOURCE <- ".java";
        jAVA_SOURCE <- "java";
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.java.FileExtensionData"
  end
let () = java_register_constructor "FileExtensionData" (fun arguments -> Obj.repr (new fileExtensionData (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "FileExtensionData.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new fileExtensionData ())))


