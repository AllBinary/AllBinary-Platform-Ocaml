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
[@@@warning "-20"]
(* import java.lang.reflect.Method *)
(* import java.util.HashMap *)
(* import org.allbinary.util.BasicArrayList *)
(* import org.allbinary.util.BasicArrayListD *)
(* import javax.servlet.http.HttpServletRequest *)
(* import javax.servlet.jsp.JspTagException *)
(* import javax.servlet.jsp.tagext.TagSupport *)
(* import admin.taghelpers.AuthenticationHelperFactory *)
(* import admin.taghelpers.AuthenticationRequestHelperFactory *)
(* import org.allbinary.logic.StdUtil *)
(* import org.allbinary.logic.communication.http.request.AbResponseHandler *)
(* import org.allbinary.logic.communication.http.request.session.WeblisketSessionData *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.string.StringMaker *)
(* import org.allbinary.logic.string.StringUtil *)
(* import org.allbinary.logic.system.security.licensing.LicensingException *)
(* import tags.CustomTagSupport *)
(* import org.allbinary.globals.GLOBALS2 *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

class authenticationTag () =
  object (self)
    inherit CustomTagSupport.customTagSupport ()
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable command : string = ""
    method command = command
    method set_command value' = command <- value'
    val mutable userName : string = ""
    method userName = userName
    method set_userName value' = userName <- value'
    val mutable password : string = ""
    method password = password
    method set_password value' = password <- value'
    val mutable newPassword : string = ""
    method jfield_newPassword = newPassword
    method set_newPassword value' = newPassword <- value'
    val mutable roles : BasicArrayList.basicArrayList = (Obj.magic 0)
    method roles = roles
    method set_roles value' = roles <- value'
    val mutable propertiesHashMap : java_hash_map = (Obj.magic 0)
    method propertiesHashMap = propertiesHashMap
    method set_propertiesHashMap value' = propertiesHashMap <- value'
    
    

    method setCommand ((command_arg : string)) : unit =
        begin
        command <- command_arg
        end [@@warning "-7"]
    

    method setUserName ((userName_arg : string)) : unit =
        begin
        userName <- userName_arg
        end [@@warning "-7"]
    

    method setPassword ((value : string)) : unit =
        begin
        password <- value
        end [@@warning "-7"]
    

    method setNewPassword ((value : string)) : unit =
        begin
        newPassword <- value
        end [@@warning "-7"]
    

    method setRoles : 'any1. 'any1 -> unit = fun (values) ->
        let values = Obj.repr values in
        begin
        roles <- (Obj.magic values)
        end [@@warning "-7-20"]
    

    method changePassword () : bool =
        begin
        (try
            let anyType : Obj.t ref = ref ((Obj.repr ((new AuthenticationRequestHelperFactory.authenticationRequestHelperFactory ())#getInstance (propertiesHashMap, (self#pageContext))))) in ();
            let addressHelperClass : string ref = ref ((java_get_class (Obj.repr (!anyType)))) in ();
            let method_ : Obj.t ref = ref ((Obj.repr (raise (Allbinary_java_exception.java_exception "NoSuchMethodException" (Obj.repr ()))))) in ();
            let result : bool ref = ref ((Obj.magic ((Obj.magic (!method_))#invoke (!anyType, (Obj.magic 0))))) in ();
            (!result)
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            raise e
        end)
        end [@@warning "-7"]
    

    method newPassword () : bool =
        begin
        (try
            let anyType : Obj.t ref = ref ((Obj.repr ((new AuthenticationRequestHelperFactory.authenticationRequestHelperFactory ())#getInstance (propertiesHashMap, (self#pageContext))))) in ();
            let addressHelperClass : string ref = ref ((java_get_class (Obj.repr (!anyType)))) in ();
            let method_ : Obj.t ref = ref ((Obj.repr (raise (Allbinary_java_exception.java_exception "NoSuchMethodException" (Obj.repr ()))))) in ();
            let result : bool ref = ref ((Obj.magic ((Obj.magic (!method_))#invoke (!anyType, (Obj.magic 0))))) in ();
            (!result)
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            raise e
        end)
        end [@@warning "-7"]
    

    method invalidateSession () : int =
        begin
        (try
            let anyType : Obj.t ref = ref ((Obj.repr ((new AuthenticationHelperFactory.authenticationHelperFactory ())#getInstance (propertiesHashMap, (self#pageContext))))) in ();
            let addressHelperClass : string ref = ref ((java_get_class (Obj.repr (!anyType)))) in ();
            let method_ : Obj.t ref = ref ((Obj.repr (raise (Allbinary_java_exception.java_exception "NoSuchMethodException" (Obj.repr ()))))) in ();
            let resultInteger : int ref = ref ((Obj.magic ((Obj.magic (!method_))#invoke (!anyType, (Obj.magic 0))))) in ();
            (!resultInteger)
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            raise e
        end)
        end [@@warning "-7"]
    

    method isSessionOld () : bool =
        begin
        (try
            let anyType : Obj.t ref = ref ((Obj.repr ((new AuthenticationHelperFactory.authenticationHelperFactory ())#getInstance (propertiesHashMap, (self#pageContext))))) in ();
            let helperClass : string ref = ref ((java_get_class (Obj.repr (!anyType)))) in ();
            let method_ : Obj.t ref = ref ((Obj.repr (raise (Allbinary_java_exception.java_exception "NoSuchMethodException" (Obj.repr ()))))) in ();
            let resultBoolean : bool ref = ref ((Obj.magic ((Obj.magic (!method_))#invoke (!anyType, (Obj.magic 0))))) in ();
            (!resultBoolean)
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            raise e
        end)
        end [@@warning "-7"]
    

    method isRoleValid () : bool =
        begin
        (try
            let anyType : Obj.t ref = ref ((Obj.repr ((new AuthenticationRequestHelperFactory.authenticationRequestHelperFactory ())#getInstance (propertiesHashMap, (self#pageContext))))) in ();
            let addressHelperClass : string ref = ref ((java_get_class (Obj.repr (!anyType)))) in ();
            let methodParams : string array ref = ref ([| (java_get_class (Obj.repr userName)); (java_get_class (Obj.repr password)); (java_get_class (Obj.repr roles)) |]) in ();
            let method_ : Obj.t ref = ref ((Obj.repr (raise (Allbinary_java_exception.java_exception "NoSuchMethodException" (Obj.repr ()))))) in ();
            let methodArgs : Obj.t array ref = ref ([| userName; password; roles |]) in ();
            let resultBoolean : bool ref = ref ((Obj.magic ((Obj.magic (!method_))#invoke (!anyType, !methodArgs)))) in ();
            (!resultBoolean)
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            raise e
        end)
        end [@@warning "-7"]
    

    method validRole () : string =
        begin
        (try
            let anyType : Obj.t ref = ref ((Obj.repr ((new AuthenticationHelperFactory.authenticationHelperFactory ())#getInstance (propertiesHashMap, (self#pageContext))))) in ();
            let addressHelperClass : string ref = ref ((java_get_class (Obj.repr (!anyType)))) in ();
            let method_ : Obj.t ref = ref ((Obj.repr (raise (Allbinary_java_exception.java_exception "NoSuchMethodException" (Obj.repr ()))))) in ();
            let result : string ref = ref ((Obj.magic ((Obj.magic (!method_))#invoke (!anyType, (Obj.magic 0))))) in ();
            !result
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            raise e
        end)
        end [@@warning "-7"]
    

    method invalidRole () : string =
        begin
        (try
            let anyType : Obj.t ref = ref ((Obj.repr ((new AuthenticationHelperFactory.authenticationHelperFactory ())#getInstance (propertiesHashMap, (self#pageContext))))) in ();
            let addressHelperClass : string ref = ref ((java_get_class (Obj.repr (!anyType)))) in ();
            let method_ : Obj.t ref = ref ((Obj.repr (raise (Allbinary_java_exception.java_exception "NoSuchMethodException" (Obj.repr ()))))) in ();
            let result : string ref = ref ((Obj.magic ((Obj.magic (!method_))#invoke (!anyType, (Obj.magic 0))))) in ();
            !result
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            raise e
        end)
        end [@@warning "-7"]
    

    method isAuthenticationSessionValid () : bool =
        begin
        (try
            let anyType : Obj.t ref = ref ((Obj.repr ((new AuthenticationHelperFactory.authenticationHelperFactory ())#getInstance (propertiesHashMap, (self#pageContext))))) in ();
            let addressHelperClass : string ref = ref ((java_get_class (Obj.repr (!anyType)))) in ();
            let methodParams : string array ref = ref ([| (java_get_class (Obj.repr roles)) |]) in ();
            let method_ : Obj.t ref = ref ((Obj.repr (raise (Allbinary_java_exception.java_exception "NoSuchMethodException" (Obj.repr ()))))) in ();
            let methodArgs : Obj.t array ref = ref ([| roles |]) in ();
            let resultBoolean : bool ref = ref ((Obj.magic ((Obj.magic (!method_))#invoke (!anyType, !methodArgs)))) in ();
            (!resultBoolean)
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            raise e
        end)
        end [@@warning "-7"]
    

    method processIfNewLogin () : bool =
        begin
        (try
            let anyType : Obj.t ref = ref ((Obj.repr ((new AuthenticationHelperFactory.authenticationHelperFactory ())#getInstance (propertiesHashMap, (self#pageContext))))) in ();
            let helperClass : string ref = ref ((java_get_class (Obj.repr (!anyType)))) in ();
            let methodParams : string array ref = ref ([| (java_get_class (Obj.repr userName)); (java_get_class (Obj.repr password)) |]) in ();
            let method_ : Obj.t ref = ref ((Obj.repr (raise (Allbinary_java_exception.java_exception "NoSuchMethodException" (Obj.repr ()))))) in ();
            let methodArgs : Obj.t array ref = ref ([| userName; password |]) in ();
            let resultBoolean : bool ref = ref ((Obj.magic ((Obj.magic (!method_))#invoke (!anyType, !methodArgs)))) in ();
            (!resultBoolean)
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            raise e
        end)
        end [@@warning "-7"]
    

    method processInvalidation () : bool =
        begin
        (try
            let anyType : Obj.t ref = ref ((Obj.repr ((new AuthenticationHelperFactory.authenticationHelperFactory ())#getInstance (propertiesHashMap, (self#pageContext))))) in ();
            let addressHelperClass : string ref = ref ((java_get_class (Obj.repr (!anyType)))) in ();
            let method_ : Obj.t ref = ref ((Obj.repr (raise (Allbinary_java_exception.java_exception "NoSuchMethodException" (Obj.repr ()))))) in ();
            let resultBoolean : bool ref = ref ((Obj.magic ((Obj.magic (!method_))#invoke (!anyType, (Obj.magic 0))))) in ();
            (!resultBoolean)
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            raise e
        end)
        end [@@warning "-7"]
    

    method doStartTag () : int =
        try
        begin
        (try
            let stringUtil : StringUtil.stringUtil ref = ref (((StringUtil.getInstance ()) :> StringUtil.stringUtil)) in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#jSPTAG)) then begin
                let request : Obj.t ref = ref ((Obj.repr (Obj.magic ((self#pageContext)#getRequest ())))) in ();
                let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
                ignore ((!stringBuffer)#append (" Request URI: "));
                ignore ((!stringBuffer)#append (((Obj.magic (!request))#getRequestURI ())));
                ignore ((Obj.magic logUtil)#putF ((java_string_of (Obj.repr (!stringBuffer))), (Obj.magic self), (Obj.magic tagStrings)#dO_START_TAG))
            end;
            if ((Obj.repr (command)) != (Obj.repr ((Obj.magic 0)))) then begin
                propertiesHashMap <- ((Obj.magic (Allbinary_java_null.java_non_null "StdUtil.getInstance" (java_call_static "StdUtil.getInstance" (Obj.repr ()))))#createHashMap ());
                if ((String.compare command ((GLOBALS2.get_nEWPASSWORD ()))) == 0) then begin
                    if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#jSPTAG)) then begin
                        ignore ((Obj.magic logUtil)#putF ("New Password", (Obj.magic self), (Obj.magic tagStrings)#dO_START_TAG))
                    end;
                    if (not (self#newPassword ())) then begin
                        ignore (((Obj.magic pageContext)#getOut ())#print ("New Password Request Failed.<p/>"));
                        raise (Java_return (Obj.repr (eVAL_BODY_INCLUDE)))
                    end else begin
                        ignore (((Obj.magic pageContext)#getOut ())#print ("New Password Was Sent.<p/>"));
                        raise (Java_return (Obj.repr (sKIP_BODY)))
                    end
                end else if ((String.compare command ((GLOBALS2.get_cHANGEPASSWORD ()))) == 0) then begin
                    if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#jSPTAG)) then begin
                        ignore ((Obj.magic logUtil)#putF ("Change Password", (Obj.magic self), (Obj.magic tagStrings)#dO_START_TAG))
                    end;
                    if (not (self#changePassword ())) then begin
                        ignore (((Obj.magic pageContext)#getOut ())#print ("Password Change Attempt Failed.<p/>"));
                        raise (Java_return (Obj.repr (eVAL_BODY_INCLUDE)))
                    end else begin
                        ignore (((Obj.magic pageContext)#getOut ())#print ("Password Changed Successfully.<p/>"));
                        raise (Java_return (Obj.repr (sKIP_BODY)))
                    end
                end else if ((String.compare command ((WeblisketSessionData.get_iNVALIDATESESSION ()))) == 0) then begin
                    if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#jSPTAG)) then begin
                        ignore ((Obj.magic logUtil)#putF ("INVALIDATESESSION", (Obj.magic self), (Obj.magic tagStrings)#dO_START_TAG))
                    end;
                    raise (Java_return (Obj.repr ((self#invalidateSession ()))))
                end else begin
                    if (self#isSessionOld ()) then begin
                        if (self#processInvalidation ()) then begin
                            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#jSPTAG)) then begin
                                ignore ((Obj.magic logUtil)#putF ("Processing Invalidation", (Obj.magic self), (Obj.magic tagStrings)#dO_START_TAG))
                            end;
                            ignore (((Obj.magic pageContext)#getOut ())#print ("Please login again.<p>"));
                            if ((String.compare command ((GLOBALS2.get_pROCESSBODYIFAUTHENTICATED ()))) == 0) then begin
                                raise (Java_return (Obj.repr ((TagSupport.get_sKIP_BODY ()))))
                            end else begin
                                raise (Java_return (Obj.repr ((TagSupport.get_eVAL_BODY_INCLUDE ()))))
                            end
                        end else begin
                            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#jSPTAG)) then begin
                                ignore ((Obj.magic logUtil)#putF ("Preparing session for invalidation", (Obj.magic self), (Obj.magic tagStrings)#dO_START_TAG))
                            end;
                            if ((String.compare command ((GLOBALS2.get_pROCESSBODYIFAUTHENTICATED ()))) == 0) then begin
                                raise (Java_return (Obj.repr ((TagSupport.get_sKIP_BODY ()))))
                            end else begin
                                raise (Java_return (Obj.repr ((TagSupport.get_eVAL_BODY_INCLUDE ()))))
                            end
                        end
                    end;
                    if (((((((Obj.repr (userName)) == (Obj.repr ((Obj.magic 0)))) || ((String.compare userName ((!stringUtil)#eMPTY_STRING)) == 0))) && ((((Obj.repr (password)) == (Obj.repr ((Obj.magic 0)))) || ((String.compare password ((!stringUtil)#eMPTY_STRING)) == 0)))) && ((Obj.repr (roles)) != (Obj.repr ((Obj.magic 0))))) && (self#isAuthenticationSessionValid ())) then begin
                        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#jSPTAG)) then begin
                            ignore ((Obj.magic logUtil)#putF ("Authenticated session is valid", (Obj.magic self), (Obj.magic tagStrings)#dO_START_TAG))
                        end;
                        if ((String.compare command ((GLOBALS2.get_pROCESSBODYIFAUTHENTICATED ()))) == 0) then begin
                            raise (Java_return (Obj.repr ((TagSupport.get_eVAL_BODY_INCLUDE ()))))
                        end else begin
                            raise (Java_return (Obj.repr ((TagSupport.get_sKIP_BODY ()))))
                        end
                    end;
                    if ((((Obj.repr (userName)) != (Obj.repr ((Obj.magic 0)))) && ((Obj.repr (password)) != (Obj.repr ((Obj.magic 0))))) && (self#processIfNewLogin ())) then begin
                        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#jSPTAG)) then begin
                            ignore ((Obj.magic logUtil)#putF ("Processing new login.", (Obj.magic self), (Obj.magic tagStrings)#dO_START_TAG))
                        end;
                        if (self#isRoleValid ()) then begin
                            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#jSPTAG)) then begin
                                ignore ((Obj.magic logUtil)#putF ("Role is valid - Processing new login", (Obj.magic self), (Obj.magic tagStrings)#dO_START_TAG))
                            end;
                            ignore (((Obj.magic pageContext)#getOut ())#print ((self#validRole ())));
                            if ((String.compare command ((GLOBALS2.get_pROCESSBODYIFAUTHENTICATED ()))) == 0) then begin
                                raise (Java_return (Obj.repr (eVAL_BODY_INCLUDE)))
                            end else begin
                                raise (Java_return (Obj.repr (sKIP_BODY)))
                            end
                        end else begin
                            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#jSPTAG)) then begin
                                ignore ((Obj.magic logUtil)#putF ("Role is not valid - Processing new login", (Obj.magic self), (Obj.magic tagStrings)#dO_START_TAG))
                            end;
                            ignore (((Obj.magic pageContext)#getOut ())#print ((self#invalidRole ())));
                            if ((String.compare command ((GLOBALS2.get_pROCESSBODYIFAUTHENTICATED ()))) == 0) then begin
                                raise (Java_return (Obj.repr (sKIP_BODY)))
                            end else begin
                                raise (Java_return (Obj.repr (eVAL_BODY_INCLUDE)))
                            end
                        end
                    end else begin
                        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#jSPTAG)) then begin
                            ignore ((Obj.magic logUtil)#putF ("Invalid Login", (Obj.magic self), (Obj.magic tagStrings)#dO_START_TAG))
                        end;
                        if (((((Obj.repr (userName)) != (Obj.repr ((Obj.magic 0)))) && ((String.compare userName ((!stringUtil)#eMPTY_STRING)) != 0)) && ((Obj.repr (password)) != (Obj.repr ((Obj.magic 0))))) && ((String.compare password ((!stringUtil)#eMPTY_STRING)) != 0)) then begin
                            ignore (((Obj.magic pageContext)#getOut ())#print ("Sorry your username and/or password is invalid.<p/>"))
                        end
                    end;
                    if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#jSPTAG)) then begin
                        ignore ((Obj.magic logUtil)#putF ((java_string_of (Obj.repr (((((((new StringMaker.stringMaker ())#append ("Major authentication error - userName: "))#append (userName))#append (" Password: "))#append (password))#append (" Command: "))#append (command)))), (Obj.magic self), (Obj.magic tagStrings)#dO_START_TAG))
                    end;
                    if ((String.compare command ((GLOBALS2.get_pROCESSBODYIFAUTHENTICATED ()))) == 0) then begin
                        raise (Java_return (Obj.repr ((TagSupport.get_sKIP_BODY ()))))
                    end else begin
                        raise (Java_return (Obj.repr ((TagSupport.get_eVAL_BODY_INCLUDE ()))))
                    end
                end
            end;
            sKIP_BODY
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
        let stringUtil : StringUtil.stringUtil ref = ref (((StringUtil.getInstance ()) :> StringUtil.stringUtil)) in ();
        userName <- (!stringUtil)#eMPTY_STRING;
        password <- (!stringUtil)#eMPTY_STRING
      end
    method jvmBinaryClassName () = "admin.tags.AuthenticationTag"
  end [@@warning "-20"]
let () = java_register_constructor "AuthenticationTag" (fun arguments -> Obj.repr (new authenticationTag (Obj.obj arguments)))


