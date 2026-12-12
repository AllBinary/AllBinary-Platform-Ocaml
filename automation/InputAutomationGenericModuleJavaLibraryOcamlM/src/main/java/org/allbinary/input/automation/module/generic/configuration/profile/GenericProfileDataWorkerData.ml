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
(* package org.allbinary.input.automation.module.generic.configuration.profile *)

open Allbinary_java [@@warning "-33"]

let nAME : string ref = ref ("GENERIC_PROFILE_DATA_WORKER_NAME")
let get_nAME () = !nAME
let set_nAME value' = nAME := value'
let () = java_register_static "GenericProfileDataWorkerData.get_nAME" (fun _ -> Obj.repr (get_nAME ()))
let () = java_register_static "GenericProfileDataWorkerData.set_nAME" (fun value' -> set_nAME (Obj.obj value'); Obj.repr ())
class genericProfileDataWorkerData () =
  object
    

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.input.automation.module.generic.configuration.profile.GenericProfileDataWorkerData"
  end
let () = java_register_constructor "GenericProfileDataWorkerData" (fun arguments -> Obj.repr (new genericProfileDataWorkerData (Obj.obj arguments)))


