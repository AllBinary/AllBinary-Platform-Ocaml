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
(* package org.allbinary.logic.communication.http.request.session *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.util.HashMap *)
(* import javax.servlet.http.HttpServletRequest *)
(* import javax.servlet.http.HttpSession *)
(* import javax.servlet.jsp.PageContext *)
(* import org.allbinary.business.context.modules.storefront.StoreFrontData *)
(* import org.allbinary.business.context.modules.storefront.StoreFrontFactory *)
(* import org.allbinary.business.context.modules.storefront.StoreFrontInterface *)
(* import org.allbinary.business.user.UserData *)
(* import org.allbinary.business.user.commerce.inventory.basket.Basket *)
(* import org.allbinary.business.user.commerce.inventory.order.Order *)
(* import org.allbinary.business.user.commerce.inventory.order.OrderInterface *)
(* import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData *)
(* import org.allbinary.business.user.role.UserRole *)
(* import org.allbinary.business.user.role.UserRoleB *)
(* import org.allbinary.business.user.role.UserRoleData *)
(* import org.allbinary.logic.java.bool.BooleanFactory *)
(* import org.allbinary.logic.string.StringValidationUtil *)
(* import org.allbinary.globals.GLOBALS2 *)

class weblisketSession ((hashMap : java_hash_map), httpServletRequest) =
  object (self)
    val mutable session : Obj.t = Obj.repr 0
    method session : 'r. 'r = Obj.magic session
    method set_session : 'v. 'v -> unit = fun value' -> session <- Obj.repr value'
    
    
    

    method getId () : string =
        begin
        ((Obj.magic session)#getId ())
        end
    

    method setPassword ((password : string)) : unit =
        begin
        ignore ((Obj.magic session)#setAttribute ((UserData.get_pASSWORD ()), password))
        end
    

    method setUserName ((userName : string)) : unit =
        begin
        ignore ((Obj.magic session)#setAttribute ((UserData.get_uSERNAME ()), userName))
        end
    

    method setPaymentMethod ((value : string)) : unit =
        begin
        ignore ((Obj.magic session)#setAttribute ((java_string_of (Obj.repr (PaymentGatewayData.get_nAME ()))), value))
        end
    

    method setAuthenticated () : unit =
        begin
        ignore ((Obj.magic session)#setAttribute ((WeblisketSessionData.get_aUTHENTICATED ()), (BooleanFactory.getInstance ())#tRUE_STRING))
        end

    method setAuthenticated_j0 () : unit =
        begin
        ignore ((Obj.magic session)#setAttribute ((WeblisketSessionData.get_aUTHENTICATED ()), (BooleanFactory.getInstance ())#tRUE_STRING))
        end
    

    method setRole : 'any1. 'any1 -> unit = fun (aRole) ->
        let aRole = Obj.repr aRole in
        begin
        ignore ((Obj.magic session)#setAttribute ((UserRoleData.get_nAME ()), (Obj.magic aRole)))
        end [@@warning "-20"]
    

    method setAttempts ((value : int)) : unit =
        begin
        ignore ((Obj.magic session)#setAttribute ((WeblisketSessionData.get_aTTEMPTS ()), value))
        end
    

    method setTimeout ((value : string)) : unit =
        begin
        ignore ((Obj.magic session)#setAttribute ((WeblisketSessionData.get_tIMEOUT ()), value))
        end
    

    method setStoreName ((value : string)) : unit =
        begin
        ignore ((Obj.magic session)#setAttribute ((StoreFrontData.getInstance ())#nAME, value))
        end
    

    method getWebAppPath () : string =
        begin
        (Obj.magic ((Obj.magic session)#getAttribute ((GLOBALS2.get_wEBAPPPATH ()))))
        end
    

    method getUserName () : string =
        begin
        (Obj.magic ((Obj.magic session)#getAttribute ((UserData.get_uSERNAME ()))))
        end
    

    method getPassword () : string =
        begin
        (Obj.magic ((Obj.magic session)#getAttribute ((UserData.get_pASSWORD ()))))
        end
    

    method getPaymentMethod () : string =
        begin
        (Obj.magic ((Obj.magic session)#getAttribute ((java_string_of (Obj.repr (PaymentGatewayData.get_nAME ()))))))
        end
    

    method getAuthentication () : string =
        begin
        (Obj.magic ((Obj.magic session)#getAttribute ((WeblisketSessionData.get_aUTHENTICATED ()))))
        end
    

    method getAttempts () : int =
        begin
        (Obj.magic ((Obj.magic session)#getAttribute ((WeblisketSessionData.get_aTTEMPTS ()))))
        end
    

    method getTimeout () : string =
        begin
        (Obj.magic ((Obj.magic session)#getAttribute ((WeblisketSessionData.get_tIMEOUT ()))))
        end
    

    method getStoreName () : string =
        begin
        (Obj.magic ((Obj.magic session)#getAttribute ((StoreFrontData.getInstance ())#nAME)))
        end
    

    method getRole : 'return. unit -> 'return = fun () ->
        try
        begin
        let userRole : UserRole.userRole ref = ref (((Obj.magic ((Obj.magic session)#getAttribute ((UserRoleData.get_nAME ())))) :> UserRole.userRole)) in ();
        if ((Obj.repr (!userRole)) != (Obj.repr ((Obj.magic 0)))) then begin
            raise (Java_return (Obj.repr ((UserRoleB.getRole ((((!userRole)#getBasicUserRole ())#getRole ()))))))
        end else begin
            raise (Java_return (Obj.repr ((Obj.magic 0))))
        end
        end
        with Java_return value -> Obj.obj value
    

    method getOrder : 'return. unit -> 'return = fun () ->
        try
        begin
        let storeFrontInterface : StoreFrontInterface.storeFrontInterface ref = ref (((StoreFrontFactory.getInstance ((self#getStoreName ()))) :> StoreFrontInterface.storeFrontInterface)) in ();
        let basketName : string ref = ref (((!storeFrontInterface)#getBasketName ())) in ();
        if (not ((StringValidationUtil.getInstance ())#isEmpty (!basketName))) then begin
            let orderInterface : OrderInterface.orderInterface ref = ref (((Obj.magic ((Obj.magic session)#getAttribute (!basketName))) :> OrderInterface.orderInterface)) in ();
            if ((Obj.repr (!orderInterface)) == (Obj.repr ((Obj.magic 0)))) then begin
                orderInterface := (Obj.magic (new Order.order (((new Basket.basket ()) : Basket.basket :> BasketInterface.basketInterface))))
            end;
            ignore ((Obj.magic session)#setAttribute (!basketName, !orderInterface));
            raise (Java_return (Obj.repr (!orderInterface)))
        end else begin
            raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr ("Basket Name Not Found")))
        end
        end
        with Java_return value -> Obj.obj value
    

    method setAuthenticated_j1 ((_value : bool)) : unit =
        begin
        ignore ((Obj.magic session)#setAttribute ((WeblisketSessionData.get_aUTHENTICATED ()), (BooleanFactory.getInstance ())#fALSE_STRING))
        end
    

    method clear () : unit =
        begin
        ignore ((Obj.magic session)#removeAttribute ((WeblisketSessionData.get_aUTHENTICATED ())));
        ignore ((Obj.magic session)#removeAttribute ((WeblisketSessionData.get_tIMEOUT ())));
        ignore ((Obj.magic session)#removeAttribute ((UserRoleData.get_nAME ())));
        ignore ((Obj.magic session)#removeAttribute ((UserData.get_uSERNAME ())))
        end
    

    method getCreationTime () : int =
        begin
        ((Obj.magic session)#getCreationTime ())
        end
    

    method getLastAccessedTime () : int =
        begin
        ((Obj.magic session)#getLastAccessedTime ())
        end
    

    method removeBasket () : unit =
        begin
        let storeFrontInterface : StoreFrontInterface.storeFrontInterface ref = ref (((StoreFrontFactory.getInstance ((self#getStoreName ()))) :> StoreFrontInterface.storeFrontInterface)) in ();
        let basketName : string ref = ref (((!storeFrontInterface)#getBasketName ())) in ();
        if (not ((StringValidationUtil.getInstance ())#isEmpty (!basketName))) then begin
            ignore ((Obj.magic session)#removeAttribute (!basketName))
        end
        end

    initializer
      begin
        ();
        let propertiesHashMap : java_hash_map ref = ref ((hashMap :> java_hash_map)) in ();
        let request : Obj.t ref = ref ((Obj.repr httpServletRequest)) in ();
        session <- Obj.repr (((Obj.magic (!request))#getSession (true)));
        if ((Obj.repr ((self#getStoreName ()))) == (Obj.repr ((Obj.magic 0)))) then begin
            (self#setStoreName ((Obj.magic ((!propertiesHashMap)#get ((StoreFrontData.getInstance ())#nAME)))))
        end
      end
    method jvmBinaryClassName () = "org.allbinary.logic.communication.http.request.session.WeblisketSession"
  end [@@warning "-20"]
(* Java overloaded constructors: an OCaml class has one constructor *)
let () = java_register_constructor "WeblisketSession" (fun arguments -> Obj.repr (new weblisketSession (Obj.obj arguments)))
let new_weblisketSession_2_HashMap_PageContext ((hashMap : java_hash_map), pageContext) =
  let self = new weblisketSession (Obj.magic (hashMap, (Obj.magic ((Obj.magic pageContext)#getRequest ())))) in
  self [@@warning "-26-27"]
let () = java_register_constructor "WeblisketSession:2_HashMap_PageContext" (fun arguments -> Obj.repr (new_weblisketSession_2_HashMap_PageContext (Obj.obj arguments)))
let jsuper_2_HashMap_PageContext ((hashMap : java_hash_map), pageContext) = (hashMap, (Obj.magic ((Obj.magic pageContext)#getRequest ()))) [@@warning "-27-32"]
let jinit_weblisketSession_2_HashMap_PageContext (jself : Obj.t) ((hashMap : java_hash_map), pageContext) : unit =
  let self : weblisketSession = Obj.magic jself in
  ignore self [@@warning "-26-27-32"]


