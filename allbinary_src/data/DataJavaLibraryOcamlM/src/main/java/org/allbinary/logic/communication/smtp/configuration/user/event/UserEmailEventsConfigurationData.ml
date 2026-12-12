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
(* package org.allbinary.logic.communication.smtp.configuration.user.event *)

open Allbinary_java [@@warning "-33"]

let nAME : string = "EMAIL_EVENTS_CONFIGURATION_NAME"
let get_nAME () = nAME
let () = java_register_static "UserEmailEventsConfigurationData.get_nAME" (fun _ -> Obj.repr (get_nAME ()))
class userEmailEventsConfigurationData () =
  object
    

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfigurationData"
  end
let () = java_register_constructor "UserEmailEventsConfigurationData" (fun arguments -> Obj.repr (new userEmailEventsConfigurationData (Obj.obj arguments)))


