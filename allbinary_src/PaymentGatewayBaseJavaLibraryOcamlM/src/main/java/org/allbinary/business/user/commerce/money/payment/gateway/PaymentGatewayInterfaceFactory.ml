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
(* package org.allbinary.business.user.commerce.money.payment.gateway *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.util.HashMap *)
(* import javax.servlet.http.HttpServletRequest *)
(* import org.allbinary.business.user.commerce.money.payment.types.BasicPaymentType *)
(* import org.allbinary.business.user.commerce.money.payment.types.BasicPaymentTypeUtil *)
(* import org.allbinary.logic.StdUtil *)
(* import org.allbinary.logic.communication.http.request.RequestParams *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.string.CommonStrings *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

class paymentGatewayInterfaceFactory () =
  object (self)
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    
    

    method getInstance_j1_HttpServletRequest : 'any1 'return. 'any1 -> 'return = fun (httpServletRequest) ->
        let httpServletRequest = Obj.repr httpServletRequest in
        begin
        let commonStrings : CommonStrings.commonStrings ref = ref (((CommonStrings.getInstance ()) :> CommonStrings.commonStrings)) in ();
        (try
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#pAYMENT)) then begin
                ignore ((Obj.magic logUtil)#putF ("Getting", (Obj.magic self), (!commonStrings)#gET_INSTANCE))
            end;
            (Obj.magic ((self#getInstance (((RequestParams.new_requestParams_1_HttpServletRequest ((Obj.magic httpServletRequest)))#toHashMap ())))))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#pAYMENTERROR)) then begin
                ignore ((Obj.magic logUtil)#put ((!commonStrings)#eXCEPTION, (Obj.magic self), "getInstance(HttpServletRequest)", e))
            end;
            raise e
        end)
        end [@@warning "-20"]
    

    method getInstance_j1_BasicPaymentType : 'any1 'return. 'any1 -> 'return = fun (paymentType) ->
        let paymentType = Obj.repr paymentType in
        begin
        let hashMap : java_hash_map ref = ref ((((Obj.magic (Allbinary_java_null.java_non_null "StdUtil.getInstance" (java_call_static "StdUtil.getInstance" (Obj.repr ()))))#createHashMap ()) :> java_hash_map)) in ();
        ignore ((!hashMap)#put ((java_string_of (Obj.repr (PaymentGatewayData.get_nAME ()))), ((Obj.magic paymentType)#getName ())));
        (Obj.magic ((self#getInstance_j1_HashMap (!hashMap))))
        end [@@warning "-20"]
    

    method getInstance : 'return. java_hash_map -> 'return = fun ((hashMap : java_hash_map)) ->
        begin
        let commonStrings : CommonStrings.commonStrings ref = ref (((CommonStrings.getInstance ()) :> CommonStrings.commonStrings)) in ();
        (try
            let gatewayName : string ref = ref ((Obj.magic (hashMap#get ((java_string_of (Obj.repr (PaymentGatewayData.get_nAME ()))))))) in ();
            let paymentType : BasicPaymentType.basicPaymentType ref = ref ((((BasicPaymentTypeUtil.getInstance ())#get (!gatewayName)) :> BasicPaymentType.basicPaymentType)) in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#pAYMENT)) then begin
                ignore ((Obj.magic logUtil)#putF (((("Getting PaymentGatewayInterface for PaymentType: " ^ ((!paymentType)#getName ())) ^ " with: ") ^ java_string_of (Obj.repr (hashMap))), (Obj.magic self), (!commonStrings)#gET_INSTANCE))
            end;
            let paymentGatewayInterfaceFactoryInterface : PaymentGatewayInterfaceFactoryInterface.paymentGatewayInterfaceFactoryInterface ref = ref ((((!paymentType)#getPaymentGatewayInterfaceFactoryInterface ()) :> PaymentGatewayInterfaceFactoryInterface.paymentGatewayInterfaceFactoryInterface)) in ();
            (Obj.magic (((!paymentGatewayInterfaceFactoryInterface)#getInstance (hashMap))))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#pAYMENTERROR)) then begin
                ignore ((Obj.magic logUtil)#put ((!commonStrings)#eXCEPTION, (Obj.magic self), (!commonStrings)#gET_INSTANCE, e))
            end;
            raise e
        end)
        end

    method getInstance_j1_HashMap : 'return. java_hash_map -> 'return = fun ((hashMap : java_hash_map)) ->
        begin
        let commonStrings : CommonStrings.commonStrings ref = ref (((CommonStrings.getInstance ()) :> CommonStrings.commonStrings)) in ();
        (try
            let gatewayName : string ref = ref ((Obj.magic (hashMap#get ((java_string_of (Obj.repr (PaymentGatewayData.get_nAME ()))))))) in ();
            let paymentType : BasicPaymentType.basicPaymentType ref = ref ((((BasicPaymentTypeUtil.getInstance ())#get (!gatewayName)) :> BasicPaymentType.basicPaymentType)) in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#pAYMENT)) then begin
                ignore ((Obj.magic logUtil)#putF (((("Getting PaymentGatewayInterface for PaymentType: " ^ ((!paymentType)#getName ())) ^ " with: ") ^ java_string_of (Obj.repr (hashMap))), (Obj.magic self), (!commonStrings)#gET_INSTANCE))
            end;
            let paymentGatewayInterfaceFactoryInterface : PaymentGatewayInterfaceFactoryInterface.paymentGatewayInterfaceFactoryInterface ref = ref ((((!paymentType)#getPaymentGatewayInterfaceFactoryInterface ()) :> PaymentGatewayInterfaceFactoryInterface.paymentGatewayInterfaceFactoryInterface)) in ();
            (Obj.magic (((!paymentGatewayInterfaceFactoryInterface)#getInstance (hashMap))))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#pAYMENTERROR)) then begin
                ignore ((Obj.magic logUtil)#put ((!commonStrings)#eXCEPTION, (Obj.magic self), (!commonStrings)#gET_INSTANCE, e))
            end;
            raise e
        end)
        end

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterfaceFactory"
  end [@@warning "-20"]
let () = java_register_constructor "PaymentGatewayInterfaceFactory" (fun arguments -> Obj.repr (new paymentGatewayInterfaceFactory (Obj.obj arguments)))


