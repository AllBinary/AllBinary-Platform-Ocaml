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
(* package org.allbinary.business.user.commerce.money.payment.transaction *)

open Allbinary_java [@@warning "-33"]

let nAME : string ref = ref ("PAYMENTTRANSACTION_NAME")
let get_nAME () = !nAME
let set_nAME value' = nAME := value'
let () = java_register_static "PaymentTransactionData.get_nAME" (fun _ -> Obj.repr (get_nAME ()))
let () = java_register_static "PaymentTransactionData.set_nAME" (fun value' -> set_nAME (Obj.obj value'); Obj.repr ())
class paymentTransactionData () =
  object
    

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.business.user.commerce.money.payment.transaction.PaymentTransactionData"
  end
let () = java_register_constructor "PaymentTransactionData" (fun arguments -> Obj.repr (new paymentTransactionData (Obj.obj arguments)))


