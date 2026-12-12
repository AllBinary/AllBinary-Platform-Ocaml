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
(* package org.allbinary.input.automation.module *)

open Allbinary_java [@@warning "-33"]

let nAME : string ref = ref ("NEW_INPUT_AUTOMATION_MODULES")
let get_nAME () = !nAME
let set_nAME value' = nAME := value'
let () = java_register_static "NewInputAutomationModulesData.get_nAME" (fun _ -> Obj.repr (get_nAME ()))
let () = java_register_static "NewInputAutomationModulesData.set_nAME" (fun value' -> set_nAME (Obj.obj value'); Obj.repr ())
class newInputAutomationModulesData () =
  object
    

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.input.automation.module.NewInputAutomationModulesData"
  end
let () = java_register_constructor "NewInputAutomationModulesData" (fun arguments -> Obj.repr (new newInputAutomationModulesData (Obj.obj arguments)))


