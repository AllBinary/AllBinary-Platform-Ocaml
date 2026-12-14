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
(* package org.allbinary.business.user.commerce.money.payment.types *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.util.HashMap *)
(* import org.allbinary.util.BasicArrayList *)
(* import org.allbinary.util.BasicArrayListD *)
(* import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData *)
(* import org.allbinary.business.user.commerce.money.payment.gateway.processor.PaymentProcessorInterfaceFactoryInterface *)
(* import org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionInterfaceFactoryInterface *)
(* import org.allbinary.logic.StdUtil *)

let jskip_paymentType : bool ref = ref false
class paymentType ((basicPaymentType_arg : BasicPaymentType.basicPaymentType)) =
  object (self)
    val mutable basicPaymentType : BasicPaymentType.basicPaymentType = (Obj.magic 0)
    method basicPaymentType = basicPaymentType
    method set_basicPaymentType value' = basicPaymentType <- value'
    val mutable paymentTransactionInterfaceFactoryInterface : PaymentTransactionInterfaceFactoryInterface.paymentTransactionInterfaceFactoryInterface = (Obj.magic 0)
    method paymentTransactionInterfaceFactoryInterface = paymentTransactionInterfaceFactoryInterface
    method set_paymentTransactionInterfaceFactoryInterface value' = paymentTransactionInterfaceFactoryInterface <- value'
    val mutable paymentProcessorInterfaceFactoryInterface : PaymentProcessorInterfaceFactoryInterface.paymentProcessorInterfaceFactoryInterface = (Obj.magic 0)
    method paymentProcessorInterfaceFactoryInterface = paymentProcessorInterfaceFactoryInterface
    method set_paymentProcessorInterfaceFactoryInterface value' = paymentProcessorInterfaceFactoryInterface <- value'
    
    
    

    method getPaymentTransactionInterfaceFactoryInterface : 'return. unit -> 'return = fun () ->
        begin
        if ((Obj.repr (paymentTransactionInterfaceFactoryInterface)) == (Obj.repr ((Obj.magic 0)))) then begin
            raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr ("PaymentTransactionInterfaceFactoryInterface is Null")))
        end;
        (Obj.magic (paymentTransactionInterfaceFactoryInterface))
        end
    

    method getPaymentProcessorInterfaceFactoryInterface : 'return. unit -> 'return = fun () ->
        begin
        if ((Obj.repr (paymentProcessorInterfaceFactoryInterface)) == (Obj.repr ((Obj.magic 0)))) then begin
            raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr ("PaymentProcessorInterfaceFactoryInterface is Null")))
        end;
        (Obj.magic (paymentProcessorInterfaceFactoryInterface))
        end
    

    method toVector : 'return. unit -> 'return = fun () ->
        begin
        let vector : BasicArrayList.basicArrayList ref = ref (((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList)) in ();
        ignore ((!vector)#addAllList (((self#getBasicPaymentType ())#toVector ())));
        if ((Obj.repr (paymentTransactionInterfaceFactoryInterface)) != (Obj.repr ((Obj.magic 0)))) then begin
            ignore ((!vector)#add ((java_get_class (Obj.repr paymentTransactionInterfaceFactoryInterface))))
        end;
        if ((Obj.repr (paymentProcessorInterfaceFactoryInterface)) != (Obj.repr ((Obj.magic 0)))) then begin
            ignore ((!vector)#add ((java_get_class (Obj.repr paymentProcessorInterfaceFactoryInterface))))
        end;
        (Obj.magic (!vector))
        end
    

    method toHashMap () : java_hash_map =
        begin
        let hashMap : java_hash_map ref = ref ((((Obj.magic (Allbinary_java_null.java_non_null "StdUtil.getInstance" (java_call_static "StdUtil.getInstance" (Obj.repr ()))))#createHashMap ()) :> java_hash_map)) in ();
        ignore (let target : java_hashtable = Obj.magic ((!hashMap)) in let source : java_hashtable = Obj.magic (((self#getBasicPaymentType ())#toHashMap ())) in let keys = source#keys () in while keys#hasMoreElements () do let key = keys#nextElement () in ignore (target#put (key, source#get key)) done);
        if ((Obj.repr (paymentTransactionInterfaceFactoryInterface)) != (Obj.repr ((Obj.magic 0)))) then begin
            ignore ((!hashMap)#put ((java_string_of (Obj.repr (PaymentGatewayData.get_pAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE ()))), (java_get_class (Obj.repr paymentTransactionInterfaceFactoryInterface))))
        end;
        if ((Obj.repr (paymentProcessorInterfaceFactoryInterface)) != (Obj.repr ((Obj.magic 0)))) then begin
            ignore ((!hashMap)#put ((java_string_of (Obj.repr (PaymentGatewayData.get_pAYMENTPROCESSORINTERFACEFACTORYINTERFACE ()))), (java_get_class (Obj.repr paymentProcessorInterfaceFactoryInterface))))
        end;
        (!hashMap :> java_hash_map)
        end
    

    method getBasicPaymentType : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic (basicPaymentType))
        end

    initializer
      begin
        let jskip = !jskip_paymentType in jskip_paymentType := false;
        ();
        if not jskip then begin ();
        basicPaymentType <- basicPaymentType_arg;
        paymentTransactionInterfaceFactoryInterface <- (Obj.magic 0);
        paymentProcessorInterfaceFactoryInterface <- (Obj.magic 0);
        ignore ((Obj.magic (Allbinary_java_null.java_non_null "PaymentTypeUtil.getInstance" (java_call_static "PaymentTypeUtil.getInstance" (Obj.repr ()))))#add ((Obj.magic self)))
        end
      end
    method jvmBinaryClassName () = "org.allbinary.business.user.commerce.money.payment.types.PaymentType"
  end
(* Java overloaded constructors: an OCaml class has one constructor *)
let jinit_paymentType_3 (jself : Obj.t) ((basicPaymentType_arg : BasicPaymentType.basicPaymentType), (paymentTransactionInterfaceFactoryInterface_arg : PaymentTransactionInterfaceFactoryInterface.paymentTransactionInterfaceFactoryInterface), (paymentProcessorInterfaceFactoryInterface_arg : PaymentProcessorInterfaceFactoryInterface.paymentProcessorInterfaceFactoryInterface)) : unit =
  let self : paymentType = Obj.magic jself in
        self#set_basicPaymentType (basicPaymentType_arg);
        self#set_paymentTransactionInterfaceFactoryInterface (paymentTransactionInterfaceFactoryInterface_arg);
        self#set_paymentProcessorInterfaceFactoryInterface (paymentProcessorInterfaceFactoryInterface_arg);
        ignore ((Obj.magic (Allbinary_java_null.java_non_null "PaymentTypeUtil.getInstance" (java_call_static "PaymentTypeUtil.getInstance" (Obj.repr ()))))#add ((Obj.magic self)));
  ignore self [@@warning "-26-27-32"]
let () = java_register_constructor "PaymentType" (fun arguments -> Obj.repr (new paymentType (Obj.obj arguments)))
let new_paymentType_3 ((basicPaymentType_arg : BasicPaymentType.basicPaymentType), (paymentTransactionInterfaceFactoryInterface_arg : PaymentTransactionInterfaceFactoryInterface.paymentTransactionInterfaceFactoryInterface), (paymentProcessorInterfaceFactoryInterface_arg : PaymentProcessorInterfaceFactoryInterface.paymentProcessorInterfaceFactoryInterface)) =
  jskip_paymentType := true;
  let self = new paymentType ((Obj.magic basicPaymentType_arg)) in
        self#set_basicPaymentType (basicPaymentType_arg);
        self#set_paymentTransactionInterfaceFactoryInterface (paymentTransactionInterfaceFactoryInterface_arg);
        self#set_paymentProcessorInterfaceFactoryInterface (paymentProcessorInterfaceFactoryInterface_arg);
        ignore ((Obj.magic (Allbinary_java_null.java_non_null "PaymentTypeUtil.getInstance" (java_call_static "PaymentTypeUtil.getInstance" (Obj.repr ()))))#add ((Obj.magic self)));
  self [@@warning "-26-27"]
let () = java_register_constructor "PaymentType:3" (fun arguments -> Obj.repr (new_paymentType_3 (Obj.obj arguments)))


