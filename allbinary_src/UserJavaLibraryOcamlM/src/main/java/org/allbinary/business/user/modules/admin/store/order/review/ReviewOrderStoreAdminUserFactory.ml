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
(* package org.allbinary.business.user.modules.admin.store.order.review *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.util.HashMap *)
(* import org.allbinary.business.user.UserFactoryInterface *)
(* import org.allbinary.business.user.UserInterface *)

class reviewOrderStoreAdminUserFactory () =
  object
    
    

    method getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.obj (java_new "ReviewOrderStoreAdminUser" (Obj.repr ())))))
        end

    method getInstance_j0 : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.obj (java_new "ReviewOrderStoreAdminUser" (Obj.repr ())))))
        end
    

    method getInstance_j1 : 'return. java_hash_map -> 'return = fun ((hashMap : java_hash_map)) ->
        begin
        (Obj.magic ((Obj.obj (java_new "ReviewOrderStoreAdminUser:1" (Obj.repr (hashMap))))))
        end

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.business.user.modules.admin.store.order.review.ReviewOrderStoreAdminUserFactory"
  end
let () = java_register_constructor "ReviewOrderStoreAdminUserFactory" (fun arguments -> Obj.repr (new reviewOrderStoreAdminUserFactory (Obj.obj arguments)))


