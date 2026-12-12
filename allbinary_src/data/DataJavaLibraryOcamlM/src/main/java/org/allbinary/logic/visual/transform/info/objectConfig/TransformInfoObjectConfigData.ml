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
(* package org.allbinary.logic.visual.transform.info.objectConfig *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.logic.io.file.CommonDataFileStrings *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "TransformInfoObjectConfigData.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "TransformInfoObjectConfigData.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class transformInfoObjectConfigData () =
  object
    val mutable nAME : string = ""
    method nAME = nAME
    method set_nAME value' = nAME <- value'
    val mutable vARKEY : string = ""
    method vARKEY = vARKEY
    method set_vARKEY value' = vARKEY <- value'
    val mutable uNCRYPTED_EXTENSION : string = ""
    method uNCRYPTED_EXTENSION = uNCRYPTED_EXTENSION
    method set_uNCRYPTED_EXTENSION value' = uNCRYPTED_EXTENSION <- value'
    val mutable eNCRYPTED_EXTENSION : string = ""
    method eNCRYPTED_EXTENSION = eNCRYPTED_EXTENSION
    method set_eNCRYPTED_EXTENSION value' = eNCRYPTED_EXTENSION <- value'
    

    initializer
      begin
        nAME <- "OBJECTCONFIG_NAME";
        vARKEY <- "$";
        uNCRYPTED_EXTENSION <- (CommonDataFileStrings.getInstance ())#uNCRYPTED_EXTENSION;
        eNCRYPTED_EXTENSION <- (CommonDataFileStrings.getInstance ())#eNCRYPTED_EXTENSION;
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigData"
  end
let () = java_register_constructor "TransformInfoObjectConfigData" (fun arguments -> Obj.repr (new transformInfoObjectConfigData (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "TransformInfoObjectConfigData.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new transformInfoObjectConfigData ())))


