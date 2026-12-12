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
(* package org.allbinary.business.user.role *)

open Allbinary_java [@@warning "-33"]

let nAME : string = "ROLE"
let get_nAME () = nAME
let () = java_register_static "UserRoleData.get_nAME" (fun _ -> Obj.repr (get_nAME ()))
class userRoleData () =
  object
    

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.business.user.role.UserRoleData"
  end
let () = java_register_constructor "UserRoleData" (fun arguments -> Obj.repr (new userRoleData (Obj.obj arguments)))


