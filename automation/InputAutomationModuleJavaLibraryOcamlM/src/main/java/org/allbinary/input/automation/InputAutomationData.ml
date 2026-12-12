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

let nAME : string ref = ref ("INPUT_AUTOMATION")
let get_nAME () = !nAME
let set_nAME value' = nAME := value'
let () = java_register_static "InputAutomationData.get_nAME" (fun _ -> Obj.repr (get_nAME ()))
let () = java_register_static "InputAutomationData.set_nAME" (fun value' -> set_nAME (Obj.obj value'); Obj.repr ())
let iNSTALLATION : string ref = ref ("INPUT_AUTOMATION_INSTALLATION")
let get_iNSTALLATION () = !iNSTALLATION
let set_iNSTALLATION value' = iNSTALLATION := value'
let () = java_register_static "InputAutomationData.get_iNSTALLATION" (fun _ -> Obj.repr (get_iNSTALLATION ()))
let () = java_register_static "InputAutomationData.set_iNSTALLATION" (fun value' -> set_iNSTALLATION (Obj.obj value'); Obj.repr ())
class inputAutomationData () =
  object
    

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.input.automation.InputAutomationData"
  end
let () = java_register_constructor "InputAutomationData" (fun arguments -> Obj.repr (new inputAutomationData (Obj.obj arguments)))


