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
(* package org.allbinary.business.user.commerce.money.payment.gateway.processor *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionInterface *)
(* import org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionInterfaceRequestFactory *)
(* import org.allbinary.business.user.commerce.money.payment.types.PaymentType *)
(* import org.allbinary.business.user.commerce.money.payment.types.PaymentTypeUtil *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.string.StringValidationUtil *)
(* import org.allbinary.logic.visual.transform.info.TransformInfoInterface *)
(* import org.allbinary.string.CommonStrings *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "PaymentProcessorInterfaceFactory.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "PaymentProcessorInterfaceFactory.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class paymentProcessorInterfaceFactory () =
  object (self)
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    
    

    method getInstance : 'any1 'return. 'any1 -> 'return = fun (transformInfoInterface) ->
        let transformInfoInterface = Obj.repr transformInfoInterface in
        try
        begin
        (try
            let paymentTransactionInterface : PaymentTransactionInterface.paymentTransactionInterface ref = ref ((((PaymentTransactionInterfaceRequestFactory.getInstance ())#getInstance ((Obj.magic transformInfoInterface))) :> PaymentTransactionInterface.paymentTransactionInterface)) in ();
            let gatewayName : string ref = ref ((((!paymentTransactionInterface)#getOrderHistory ())#getPaymentMethod ())) in ();
            if (not ((StringValidationUtil.getInstance ())#isEmpty (!gatewayName))) then begin
                let paymentType : PaymentType.paymentType ref = ref ((((PaymentTypeUtil.getInstance ())#get (!gatewayName)) :> PaymentType.paymentType)) in ();
                let paymentProcessorInterfaceFactoryInterface : PaymentProcessorInterfaceFactoryInterface.paymentProcessorInterfaceFactoryInterface ref = ref ((((!paymentType)#getPaymentProcessorInterfaceFactoryInterface ()) :> PaymentProcessorInterfaceFactoryInterface.paymentProcessorInterfaceFactoryInterface)) in ();
                raise (Java_return (Obj.repr ((Obj.magic ((!paymentProcessorInterfaceFactoryInterface)#getInstance ((Obj.magic transformInfoInterface), !paymentTransactionInterface))))))
            end;
            raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr ("Error Getting PaymentProcessorInterface")))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#pAYMENTERROR)) then begin
                let commonStrings : CommonStrings.commonStrings ref = ref (((CommonStrings.getInstance ()) :> CommonStrings.commonStrings)) in ();
                ignore ((Obj.magic logUtil)#put ((!commonStrings)#eXCEPTION, (Obj.magic self), (!commonStrings)#gET_INSTANCE, e))
            end;
            raise e
        end)
        end
        with Java_return value -> Obj.obj value [@@warning "-20"]

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.business.user.commerce.money.payment.gateway.processor.PaymentProcessorInterfaceFactory"
  end [@@warning "-20"]
let () = java_register_constructor "PaymentProcessorInterfaceFactory" (fun arguments -> Obj.repr (new paymentProcessorInterfaceFactory (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "PaymentProcessorInterfaceFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new paymentProcessorInterfaceFactory ())))


