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
(* package org.allbinary.data.tables.user.address.shipping *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.data.tables.user.address.StreetAddressesEntity *)

class shippingAddressesEntity ((userName_arg : string)) =
  object (self)
    inherit StreetAddressesEntity.streetAddressesEntity ()
    val mutable tABLENAME : string = ""
    method tABLENAME = tABLENAME
    method set_tABLENAME value' = tABLENAME <- value'
    

    initializer
      begin
        ignore (StreetAddressesEntity.jinit_streetAddressesEntity_1 (Obj.repr self) (Obj.magic (userName_arg)));
        tABLENAME <- "shipping";
        ();
        (* super(...) is the inherit clause *) ();
        ignore (self#setTableName (tABLENAME))
      end
    method jvmBinaryClassName () = "org.allbinary.data.tables.user.address.shipping.ShippingAddressesEntity"
  end
let () = java_register_constructor "ShippingAddressesEntity" (fun arguments -> Obj.repr (new shippingAddressesEntity (Obj.obj arguments)))


