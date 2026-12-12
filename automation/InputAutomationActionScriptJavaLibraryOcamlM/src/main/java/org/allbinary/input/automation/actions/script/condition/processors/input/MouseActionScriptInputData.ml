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
(* package org.allbinary.input.automation.actions.script.condition.processors.input *)

open Allbinary_java [@@warning "-33"]

let nAME : string ref = ref ("MOUSE_ACTION_INPUT_NAME")
let get_nAME () = !nAME
let set_nAME value' = nAME := value'
let () = java_register_static "MouseActionScriptInputData.get_nAME" (fun _ -> Obj.repr (get_nAME ()))
let () = java_register_static "MouseActionScriptInputData.set_nAME" (fun value' -> set_nAME (Obj.obj value'); Obj.repr ())
let bUTTONS : string ref = ref ("MOUSE_ACTION_INPUT_BUTTONS")
let get_bUTTONS () = !bUTTONS
let set_bUTTONS value' = bUTTONS := value'
let () = java_register_static "MouseActionScriptInputData.get_bUTTONS" (fun _ -> Obj.repr (get_bUTTONS ()))
let () = java_register_static "MouseActionScriptInputData.set_bUTTONS" (fun value' -> set_bUTTONS (Obj.obj value'); Obj.repr ())
let mOVE : string ref = ref ("MOUSE_ACTION_INPUT_MOVE")
let get_mOVE () = !mOVE
let set_mOVE value' = mOVE := value'
let () = java_register_static "MouseActionScriptInputData.get_mOVE" (fun _ -> Obj.repr (get_mOVE ()))
let () = java_register_static "MouseActionScriptInputData.set_mOVE" (fun value' -> set_mOVE (Obj.obj value'); Obj.repr ())
let mOVE_X : string ref = ref ("MOUSE_ACTION_INPUT_MOVE_X")
let get_mOVE_X () = !mOVE_X
let set_mOVE_X value' = mOVE_X := value'
let () = java_register_static "MouseActionScriptInputData.get_mOVE_X" (fun _ -> Obj.repr (get_mOVE_X ()))
let () = java_register_static "MouseActionScriptInputData.set_mOVE_X" (fun value' -> set_mOVE_X (Obj.obj value'); Obj.repr ())
let mOVE_Y : string ref = ref ("MOUSE_ACTION_INPUT_MOVE_Y")
let get_mOVE_Y () = !mOVE_Y
let set_mOVE_Y value' = mOVE_Y := value'
let () = java_register_static "MouseActionScriptInputData.get_mOVE_Y" (fun _ -> Obj.repr (get_mOVE_Y ()))
let () = java_register_static "MouseActionScriptInputData.set_mOVE_Y" (fun value' -> set_mOVE_Y (Obj.obj value'); Obj.repr ())
class mouseActionScriptInputData () =
  object
    

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInputData"
  end
let () = java_register_constructor "MouseActionScriptInputData" (fun arguments -> Obj.repr (new mouseActionScriptInputData (Obj.obj arguments)))


