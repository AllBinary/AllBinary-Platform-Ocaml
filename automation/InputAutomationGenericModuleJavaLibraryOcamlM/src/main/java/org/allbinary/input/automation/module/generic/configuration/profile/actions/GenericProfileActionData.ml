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
(* package org.allbinary.input.automation.module.generic.configuration.profile.actions *)

open Allbinary_java [@@warning "-33"]

let nAME : string ref = ref ("GENERIC_CONFIGURATION_PROFILE_ACTION_NAME")
let get_nAME () = !nAME
let set_nAME value' = nAME := value'
let () = java_register_static "GenericProfileActionData.get_nAME" (fun _ -> Obj.repr (get_nAME ()))
let () = java_register_static "GenericProfileActionData.set_nAME" (fun value' -> set_nAME (Obj.obj value'); Obj.repr ())
let sCRIPT : string ref = ref ("GENERIC_CONFIGURATION_PROFILE_ACTION_SCRIPT")
let get_sCRIPT () = !sCRIPT
let set_sCRIPT value' = sCRIPT := value'
let () = java_register_static "GenericProfileActionData.get_sCRIPT" (fun _ -> Obj.repr (get_sCRIPT ()))
let () = java_register_static "GenericProfileActionData.set_sCRIPT" (fun value' -> set_sCRIPT (Obj.obj value'); Obj.repr ())
class genericProfileActionData () =
  object
    

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionData"
  end
let () = java_register_constructor "GenericProfileActionData" (fun arguments -> Obj.repr (new genericProfileActionData (Obj.obj arguments)))


