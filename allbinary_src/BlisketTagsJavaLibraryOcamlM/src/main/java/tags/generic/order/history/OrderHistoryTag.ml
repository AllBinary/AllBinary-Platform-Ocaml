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
(* package tags.generic.order.history *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.lang.reflect.Method *)
(* import javax.servlet.jsp.JspTagException *)
(* import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData *)
(* import org.allbinary.logic.communication.http.request.AbResponseHandler *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.system.security.licensing.LicensingException *)
(* import taghelpers.OrderHistoryHelperFactory *)
(* import tags.StoreValidationTransformTag *)
(* import org.allbinary.globals.GLOBALS2 *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

class orderHistoryTag () =
  object (self)
    inherit StoreValidationTransformTag.storeValidationTransformTag () as super
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable status : string = ""
    method status = status
    method set_status value' = status <- value'
    
    

    method setStatus ((value : string)) : unit =
        begin
        status <- value
        end [@@warning "-7"]
    

    method setOrderStatus () : string =
        begin
        (try
            let anyType : Obj.t ref = ref ((Obj.repr ((new OrderHistoryHelperFactory.orderHistoryHelperFactory ())#getInstance ((self#getPropertiesHashMap ()), pageContext)))) in ();
            let helperClass : string ref = ref ((java_get_class (Obj.repr (!anyType)))) in ();
            let method_ : Obj.t ref = ref ((Obj.repr (raise (Allbinary_java_exception.java_exception "NoSuchMethodException" (Obj.repr ()))))) in ();
            let result : string ref = ref ((Obj.magic ((Obj.magic (!method_))#invoke (!anyType, (Obj.magic 0))))) in ();
            !result
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            raise e
        end)
        end [@@warning "-7"]
    

    method doStartTag () : int =
        try
        begin
        (try
            ignore (self#setName ("Basic Order History View"));
            ignore (self#setObjectFile ("views.generic.order.history.ValidationView"));
            if ((Obj.repr ((self#getCommand ()))) != (Obj.repr ((Obj.magic 0)))) then begin
                if (((self#getCommand ())#compareTo ((OrderHistoryData.get_sETSTATUS ()))) == 0) then begin
                    ignore ((self#getPropertiesHashMap ())#put ((OrderHistoryData.get_sTATUS ()), status));
                    ignore (((Obj.magic pageContext)#getOut ())#print ((self#setOrderStatus ())))
                end else if (((self#getCommand ())#compareTo ((GLOBALS2.get_vIEW ()))) == 0) then begin
                    ()
                end else begin
                    raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr (("No Such View Command: " ^ java_string_of (Obj.repr ((self#getCommand ())))))))
                end;
                raise (Java_return (Obj.repr ((super#doStartTag ()))))
            end;
            raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr ("Command Null")))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            ignore (AbResponseHandler.sendJspTagLicensingRedirect ((self#pageContext), e));
            sKIP_BODY
        end)
        end
        with Java_return value -> Obj.obj value [@@warning "-7"]

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        ();
        ()
      end
    method jvmBinaryClassName () = "tags.generic.order.history.OrderHistoryTag"
  end [@@warning "-20"]
let () = java_register_constructor "OrderHistoryTag" (fun arguments -> Obj.repr (new orderHistoryTag (Obj.obj arguments)))


