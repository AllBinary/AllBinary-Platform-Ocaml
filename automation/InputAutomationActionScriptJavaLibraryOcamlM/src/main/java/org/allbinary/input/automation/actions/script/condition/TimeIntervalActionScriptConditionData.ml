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
(* package org.allbinary.input.automation.actions.script.condition *)

open Allbinary_java [@@warning "-33"]

let nAME : string ref = ref ("TIME_INTERVAL_ACTION_CONDITION_NAME")
let get_nAME () = !nAME
let set_nAME value' = nAME := value'
let () = java_register_static "TimeIntervalActionScriptConditionData.get_nAME" (fun _ -> Obj.repr (get_nAME ()))
let () = java_register_static "TimeIntervalActionScriptConditionData.set_nAME" (fun value' -> set_nAME (Obj.obj value'); Obj.repr ())
let tIME : string ref = ref ("TIME_INTERVAL_ACTION_CONDITION_TIME")
let get_tIME () = !tIME
let set_tIME value' = tIME := value'
let () = java_register_static "TimeIntervalActionScriptConditionData.get_tIME" (fun _ -> Obj.repr (get_tIME ()))
let () = java_register_static "TimeIntervalActionScriptConditionData.set_tIME" (fun value' -> set_tIME (Obj.obj value'); Obj.repr ())
class timeIntervalActionScriptConditionData () =
  object
    

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.input.automation.actions.script.condition.TimeIntervalActionScriptConditionData"
  end
let () = java_register_constructor "TimeIntervalActionScriptConditionData" (fun arguments -> Obj.repr (new timeIntervalActionScriptConditionData (Obj.obj arguments)))


