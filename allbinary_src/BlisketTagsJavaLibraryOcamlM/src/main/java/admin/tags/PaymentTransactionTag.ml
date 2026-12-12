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
(* package admin.tags *)

open Allbinary_java [@@warning "-33"]
(* import admin.taghelpers.PaymentTransactionHelperFactory *)

class paymentTransactionTag () =
  object (self)
    inherit TableTag.tableTag ()
    

    initializer
      begin
        ();
        ignore (self#setTagHelperFactory ((new PaymentTransactionHelperFactory.paymentTransactionHelperFactory ())));
        ignore (self#setTagRequestHelperFactory ((new PaymentTransactionHelperFactory.paymentTransactionHelperFactory ())))
      end
    method jvmBinaryClassName () = "admin.tags.PaymentTransactionTag"
  end
let () = java_register_constructor "PaymentTransactionTag" (fun arguments -> Obj.repr (new paymentTransactionTag (Obj.obj arguments)))


