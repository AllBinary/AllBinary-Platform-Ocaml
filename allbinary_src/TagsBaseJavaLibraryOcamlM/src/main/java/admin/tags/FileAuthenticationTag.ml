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
(* import java.util.Calendar *)
(* import org.allbinary.util.BasicArrayList *)
(* import org.allbinary.util.BasicArrayListD *)
(* import javax.servlet.http.HttpServletRequest *)
(* import javax.servlet.jsp.JspTagException *)
(* import javax.servlet.jsp.tagext.TagSupport *)
(* import org.allbinary.business.init.InstallerInfo *)
(* import org.allbinary.business.user.role.BasicUserRole *)
(* import org.allbinary.business.user.role.BasicUserRoleFactory *)
(* import org.allbinary.logic.communication.http.request.AbResponseHandler *)
(* import org.allbinary.logic.communication.http.request.session.BasicWeblisketSession *)
(* import org.allbinary.logic.communication.http.request.session.WeblisketSessionData *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.java.bool.BooleanFactory *)
(* import org.allbinary.logic.java.bool.BooleanUtil *)
(* import org.allbinary.logic.string.StringMaker *)
(* import org.allbinary.logic.string.StringUtil *)
(* import org.allbinary.logic.system.security.licensing.LicensingException *)
(* import tags.CustomTagSupport *)
(* import org.allbinary.globals.GLOBALS2 *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

class fileAuthenticationTag () =
  object (self)
    inherit CustomTagSupport.customTagSupport ()
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable attemptsInteger : int = (Obj.magic 0)
    method attemptsInteger = attemptsInteger
    method set_attemptsInteger value' = attemptsInteger <- value'
    val mutable weblisketSession : BasicWeblisketSession.basicWeblisketSession = (Obj.magic 0)
    method weblisketSession = weblisketSession
    method set_weblisketSession value' = weblisketSession <- value'
    val mutable request : Obj.t = Obj.repr 0
    method request : 'r. 'r = Obj.magic request
    method set_request : 'v. 'v -> unit = fun value' -> request <- Obj.repr value'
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
    method newPassword = newPassword
    method set_newPassword value' = newPassword <- value'
    val mutable authenticated : string = ""
    method authenticated = authenticated
    method set_authenticated value' = authenticated <- value'
    val mutable sessionUserName : string = ""
    method sessionUserName = sessionUserName
    method set_sessionUserName value' = sessionUserName <- value'
    val mutable role : BasicUserRole.basicUserRole = (Obj.magic 0)
    method role = role
    method set_role value' = role <- value'
    val mutable timeout : string = ""
    method timeout = timeout
    method set_timeout value' = timeout <- value'
    val mutable roles : BasicArrayList.basicArrayList = (Obj.magic 0)
    method roles = roles
    method set_roles value' = roles <- value'
    
    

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
    

    method makeSessionValid : 'any1. 'any1 * string -> unit = fun (storedRole, (userName_arg : string)) ->
        let storedRole = Obj.repr storedRole in
        begin
        ignore (weblisketSession#setAuthenticated_j0 ());
        ignore (weblisketSession#setRole ((Obj.magic storedRole)));
        ignore (weblisketSession#setUserName (userName_arg));
        ignore ((Obj.magic request)#removeAttribute ((WeblisketSessionData.get_rEMOVABLEUSERNAME ())));
        ignore ((Obj.magic request)#removeAttribute ((WeblisketSessionData.get_rEMOVABLEPASSWORD ())))
        end [@@warning "-7-20"]
    

    method getFormData () : unit =
        begin
        authenticated <- (weblisketSession#getAuthentication ());
        sessionUserName <- (weblisketSession#getUserName ());
        role <- (weblisketSession#getRole ());
        attemptsInteger <- (weblisketSession#getAttempts ());
        timeout <- (weblisketSession#getTimeout ())
        end [@@warning "-7"]
    

    method nextAttempt () : unit =
        begin
        if (((Obj.repr (attemptsInteger)) != (Obj.repr ((Obj.magic 0)))) && (attemptsInteger > 0)) then begin
            ignore (weblisketSession#setAttempts ((attemptsInteger + 1)))
        end else begin
            ignore (weblisketSession#setAttempts (1))
        end
        end [@@warning "-7"]
    

    method changePassword () : bool =
        try
        begin
        (try
            let userName_arg : string ref = ref (((Obj.magic request)#getParameter ((WeblisketSessionData.get_rEMOVABLEUSERNAME ())))) in ();
            let password_arg : string ref = ref (((Obj.magic request)#getParameter ((WeblisketSessionData.get_rEMOVABLEPASSWORD ())))) in ();
            let newPassword_arg : string ref = ref (((Obj.magic request)#getParameter ((WeblisketSessionData.get_rEMOVABLENEWPASSWORD ())))) in ();
            let newReenteredPassword : string ref = ref (((Obj.magic request)#getParameter ((WeblisketSessionData.get_rEMOVABLEREENTERNEWPASSWORD ())))) in ();
            if ((String.compare (!newPassword_arg) (!newReenteredPassword)) != 0) then begin
                raise (Java_return (Obj.repr (false)))
            end;
            let installerInfo : InstallerInfo.installerInfo ref = ref (((new InstallerInfo.installerInfo ()) :> InstallerInfo.installerInfo)) in ();
            if ((!installerInfo)#isValid (!userName_arg, !password_arg)) then begin
                ignore ((!installerInfo)#setPassword (!newPassword_arg));
                ignore ((!installerInfo)#write ());
                ignore (weblisketSession#setUserName (!userName_arg));
                ignore (weblisketSession#setPassword (!newPassword_arg));
                raise (Java_return (Obj.repr (true)))
            end;
            false
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            raise e
        end)
        end
        with Java_return value -> Obj.obj value [@@warning "-7"]
    

    method invalidateSession () : int =
        begin
        (try
            ignore (weblisketSession#clear ());
            (TagSupport.get_eVAL_BODY_INCLUDE ())
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#jSPTAGERROR)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#eXCEPTION, (Obj.magic self), "invalidateSession()", e))
            end;
            (TagSupport.get_sKIP_BODY ())
        end)
        end [@@warning "-7"]
    

    method isSessionOld () : bool =
        try
        begin
        (try
            if ((Obj.repr (role)) != (Obj.repr ((Obj.magic 0)))) then begin
                let timeCreated : int ref = ref ((weblisketSession#getCreationTime ())) in ();
                let sessionTimout : int ref = ref ((role#getSessionTimeout ())) in ();
                let calendar : java_calendar ref = ref (((java_calendar_get_instance ()) :> java_calendar)) in ();
                let timeFirst : int ref = ref ((((!calendar)#getTimeInMillis ()) - !sessionTimout)) in ();
                if (!timeFirst > !timeCreated) then begin
                    if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#aUTHENTICATION)) then begin
                        let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
                        ignore ((!stringBuffer)#append ("Session Is Old - Timeout: "));
                        ignore ((!stringBuffer)#appendlong (!sessionTimout));
                        ignore ((!stringBuffer)#append (" Eval: "));
                        ignore ((!stringBuffer)#appendlong (!timeFirst));
                        ignore ((!stringBuffer)#append (" > "));
                        ignore ((!stringBuffer)#appendlong (!timeCreated));
                        ignore ((Obj.magic logUtil)#putF ((java_string_of (Obj.repr (!stringBuffer))), (Obj.magic self), "isSessionOld()"))
                    end;
                    raise (Java_return (Obj.repr ((java_boolean_value (Obj.repr true)))))
                end
            end else begin
                if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#aUTHENTICATION)) then begin
                    ignore ((Obj.magic logUtil)#putF ("Role Is Not In Session", (Obj.magic self), "isSessionOld()"))
                end
            end;
            (self#isRarelyUsedSession ())
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#jSPTAGERROR)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#eXCEPTION, (Obj.magic self), "isSessionOld()", e))
            end;
            false
        end)
        end
        with Java_return value -> Obj.obj value [@@warning "-7"]
    

    method isRarelyUsedSession () : bool =
        begin
        if ((Obj.repr (role)) != (Obj.repr ((Obj.magic 0)))) then begin
            let timeCreated : int ref = ref ((weblisketSession#getCreationTime ())) in ();
            let lastAccess : int ref = ref ((weblisketSession#getLastAccessedTime ())) in ();
            let timePassed : int ref = ref ((role#getSessionInactivityTimeout ())) in ();
            let calendar : java_calendar ref = ref (((java_calendar_get_instance ()) :> java_calendar)) in ();
            let timeFirst : int ref = ref ((((!calendar)#getTimeInMillis ()) - !lastAccess)) in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#aUTHENTICATION)) then begin
                let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
                ignore ((!stringBuffer)#append ("Session Is Rarely Used - Timeout: "));
                ignore ((!stringBuffer)#appendlong (!lastAccess));
                ignore ((!stringBuffer)#append (" Eval: "));
                ignore ((!stringBuffer)#appendlong (!timeFirst));
                ignore ((!stringBuffer)#append (" > "));
                ignore ((!stringBuffer)#appendlong (!timePassed));
                ignore ((Obj.magic logUtil)#putF ((java_string_of (Obj.repr (!stringBuffer))), (Obj.magic self), "isRarelyUsedSession()"))
            end
        end else begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#aUTHENTICATION)) then begin
                ignore ((Obj.magic logUtil)#putF ("Role Is Not In Session", (Obj.magic self), "isRarelyUsedSession()"))
            end
        end;
        false
        end [@@warning "-7"]
    

    method isRoleValid () : bool =
        begin
        (try
            (self#makeSessionValid ((BasicUserRoleFactory.getInstance ())#iNSTALLER, userName));
            (java_boolean_value (Obj.repr true))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#jSPTAGERROR)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#eXCEPTION, (Obj.magic self), "isRoleValid()", e))
            end;
            false
        end)
        end [@@warning "-7"]
    

    method validRole () : string =
        begin
        (try
            let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
            ignore ((!stringBuffer)#append ("Trying New login<p>"));
            (java_string_of (Obj.repr (!stringBuffer)))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            let error : string ref = ref ("Failed to set valid role") in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#jSPTAGERROR)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#eXCEPTION, (Obj.magic self), "validRole()", e))
            end;
            !error
        end)
        end [@@warning "-7"]
    

    method invalidRole () : string =
        begin
        (try
            ignore (weblisketSession#setAuthenticated_j1 (false));
            let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
            ignore ((!stringBuffer)#append ("Sorry your username and password is invalid on this page."));
            ignore ((!stringBuffer)#append ("Trying New login<p>"));
            (java_string_of (Obj.repr (!stringBuffer)))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            let error : string ref = ref ("Failed to set role invalid") in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#jSPTAGERROR)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#eXCEPTION, (Obj.magic self), "invalidRole()", e))
            end;
            !error
        end)
        end [@@warning "-7"]
    

    method isAuthenticationSessionValid () : bool =
        try
        begin
        (try
            if ((BooleanUtil.getInstance ())#getFromString (authenticated)) then begin
                let size : int ref = ref ((roles#size ())) in ();
                for index = 0 to !size - 1 do
                    let mustBeOfRole : BasicUserRole.basicUserRole ref = ref (((Obj.magic (roles#get (index))) :> BasicUserRole.basicUserRole)) in ();
                    if (((Obj.repr (sessionUserName)) != (Obj.repr ((Obj.magic 0)))) && (role#equals (!mustBeOfRole))) then begin
                        raise (Java_return (Obj.repr ((java_boolean_value (Obj.repr true)))))
                    end
                done;
                raise (Java_return (Obj.repr ((java_boolean_value (Obj.repr false)))))
            end;
            (java_boolean_value (Obj.repr false))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#jSPTAGERROR)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#eXCEPTION, (Obj.magic self), "isAuthenticationSessionValid()", e))
            end;
            false
        end)
        end
        with Java_return value -> Obj.obj value [@@warning "-7"]
    

    method processIfNewLogin () : bool =
        try
        begin
        (try
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#tAGHELPERERROR)) then begin
                ignore ((Obj.magic logUtil)#putF (((("Starting for User: " ^ userName) ^ " Attempt: ") ^ java_string_of (Obj.repr ((weblisketSession#getAttempts ())))), (Obj.magic self), "processIfNewLogin()"))
            end;
            if (((((Obj.repr (userName)) != (Obj.repr ((Obj.magic 0)))) && ((String.compare userName ((StringUtil.getInstance ())#eMPTY_STRING)) != 0)) && ((Obj.repr (password)) != (Obj.repr ((Obj.magic 0))))) && ((String.compare password ((StringUtil.getInstance ())#eMPTY_STRING)) != 0)) then begin
                let login : string ref = ref ("") in ();
                let installerInfo : InstallerInfo.installerInfo ref = ref (((new InstallerInfo.installerInfo ()) :> InstallerInfo.installerInfo)) in ();
                if ((!installerInfo)#isValid (userName, password)) then begin
                    login := (GLOBALS2.get_lOGINSUCCESS ())
                end else begin
                    login := (GLOBALS2.get_lOGINFAILED ())
                end;
                if ((String.compare (!login) ((GLOBALS2.get_lOGINSUCCESS ()))) == 0) then begin
                    ignore (weblisketSession#setAttempts (0));
                    raise (Java_return (Obj.repr ((java_boolean_value (Obj.repr true)))))
                end;
                (self#nextAttempt ());
                raise (Java_return (Obj.repr ((java_boolean_value (Obj.repr false)))))
            end;
            (self#nextAttempt ());
            (java_boolean_value (Obj.repr false))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#jSPTAGERROR)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#eXCEPTION, (Obj.magic self), "processIfNewLogin()", e))
            end;
            false
        end)
        end
        with Java_return value -> Obj.obj value [@@warning "-7"]
    

    method processInvalidation () : bool =
        try
        begin
        (try
            if ((BooleanUtil.getInstance ())#getFromString (timeout)) then begin
                ignore (self#invalidateSession ());
                raise (Java_return (Obj.repr ((java_boolean_value (Obj.repr true)))))
            end;
            begin
                ignore (weblisketSession#setTimeout ((BooleanFactory.getInstance ())#tRUE_STRING));
                (java_boolean_value (Obj.repr false))
            end
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#jSPTAGERROR)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#eXCEPTION, (Obj.magic self), "isSetToInvalidate()", e))
            end;
            false
        end)
        end
        with Java_return value -> Obj.obj value [@@warning "-7"]
    

    method doStartTag () : int =
        try
        begin
        (try
            let stringUtil : StringUtil.stringUtil ref = ref (((StringUtil.getInstance ()) :> StringUtil.stringUtil)) in ();
            request <- Obj.repr ((Obj.magic ((Obj.magic pageContext)#getRequest ())));
            weblisketSession <- (new BasicWeblisketSession.basicWeblisketSession (pageContext));
            (self#getFormData ());
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#jSPTAG)) then begin
                ignore ((Obj.magic logUtil)#putF ("Started", (Obj.magic self), (self#tagStrings)#dO_START_TAG))
            end;
            if ((Obj.repr (command)) != (Obj.repr ((Obj.magic 0)))) then begin
                if ((String.compare command ((GLOBALS2.get_cHANGEPASSWORD ()))) == 0) then begin
                    if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#jSPTAG)) then begin
                        ignore ((Obj.magic logUtil)#putF ("Change Password", (Obj.magic self), (self#tagStrings)#dO_START_TAG))
                    end;
                    if (not (self#changePassword ())) then begin
                        ignore (((Obj.magic pageContext)#getOut ())#print ("Password Change Attempt Failed.<p>"));
                        raise (Java_return (Obj.repr (eVAL_BODY_INCLUDE)))
                    end else begin
                        ignore (((Obj.magic pageContext)#getOut ())#print ("Password Changed Successfully.<p>"));
                        raise (Java_return (Obj.repr (sKIP_BODY)))
                    end
                end else if ((String.compare command ((WeblisketSessionData.get_iNVALIDATESESSION ()))) == 0) then begin
                    if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#jSPTAG)) then begin
                        ignore ((Obj.magic logUtil)#putF ("INVALIDATESESSION", (Obj.magic self), (self#tagStrings)#dO_START_TAG))
                    end;
                    raise (Java_return (Obj.repr ((self#invalidateSession ()))))
                end else begin
                    if (self#isSessionOld ()) then begin
                        if (self#processInvalidation ()) then begin
                            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#jSPTAG)) then begin
                                ignore ((Obj.magic logUtil)#putF ("Processing Invalidation", (Obj.magic self), (self#tagStrings)#dO_START_TAG))
                            end;
                            ignore (((Obj.magic pageContext)#getOut ())#print ("Please login again.<p>"));
                            if ((String.compare command ((GLOBALS2.get_pROCESSBODYIFAUTHENTICATED ()))) == 0) then begin
                                raise (Java_return (Obj.repr ((TagSupport.get_sKIP_BODY ()))))
                            end else begin
                                raise (Java_return (Obj.repr ((TagSupport.get_eVAL_BODY_INCLUDE ()))))
                            end
                        end else begin
                            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#jSPTAG)) then begin
                                ignore ((Obj.magic logUtil)#putF ("Preparing session for invalidation", (Obj.magic self), (self#tagStrings)#dO_START_TAG))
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
                            ignore ((Obj.magic logUtil)#putF ("Authenticated session is valid", (Obj.magic self), (self#tagStrings)#dO_START_TAG))
                        end;
                        if ((String.compare command ((GLOBALS2.get_pROCESSBODYIFAUTHENTICATED ()))) == 0) then begin
                            raise (Java_return (Obj.repr ((TagSupport.get_eVAL_BODY_INCLUDE ()))))
                        end else begin
                            raise (Java_return (Obj.repr ((TagSupport.get_sKIP_BODY ()))))
                        end
                    end;
                    if ((((Obj.repr (userName)) != (Obj.repr ((Obj.magic 0)))) && ((Obj.repr (password)) != (Obj.repr ((Obj.magic 0))))) && (self#processIfNewLogin ())) then begin
                        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#jSPTAG)) then begin
                            ignore ((Obj.magic logUtil)#putF ("Processing new login.", (Obj.magic self), (self#tagStrings)#dO_START_TAG))
                        end;
                        if (self#isRoleValid ()) then begin
                            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#jSPTAG)) then begin
                                ignore ((Obj.magic logUtil)#putF ("Role is valid - Processing new login", (Obj.magic self), (self#tagStrings)#dO_START_TAG))
                            end;
                            ignore (((Obj.magic pageContext)#getOut ())#print ((self#validRole ())));
                            if ((String.compare command ((GLOBALS2.get_pROCESSBODYIFAUTHENTICATED ()))) == 0) then begin
                                raise (Java_return (Obj.repr (eVAL_BODY_INCLUDE)))
                            end else begin
                                raise (Java_return (Obj.repr (sKIP_BODY)))
                            end
                        end else begin
                            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#jSPTAG)) then begin
                                ignore ((Obj.magic logUtil)#putF ("Role is not valid - Processing new login", (Obj.magic self), (self#tagStrings)#dO_START_TAG))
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
                            ignore ((Obj.magic logUtil)#putF ("Invalid Login", (Obj.magic self), (self#tagStrings)#dO_START_TAG))
                        end;
                        if (((((Obj.repr (userName)) != (Obj.repr ((Obj.magic 0)))) && ((String.compare userName ((StringUtil.getInstance ())#eMPTY_STRING)) != 0)) && ((Obj.repr (password)) != (Obj.repr ((Obj.magic 0))))) && ((String.compare password ((StringUtil.getInstance ())#eMPTY_STRING)) != 0)) then begin
                            ignore (((Obj.magic pageContext)#getOut ())#print ("Sorry your username and/or password is invalid.<p>"))
                        end
                    end;
                    if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#jSPTAG)) then begin
                        let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
                        ignore ((!stringBuffer)#append ("Major authentication error - userName: "));
                        ignore ((!stringBuffer)#append (userName));
                        ignore ((!stringBuffer)#append (" Password: "));
                        ignore ((!stringBuffer)#append (password));
                        ignore ((!stringBuffer)#append (" Command: "));
                        ignore ((!stringBuffer)#append (command));
                        ignore ((Obj.magic logUtil)#putF ((java_string_of (Obj.repr (!stringBuffer))), (Obj.magic self), (self#tagStrings)#dO_START_TAG))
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
        ()
      end
    method jvmBinaryClassName () = "admin.tags.FileAuthenticationTag"
  end [@@warning "-20"]
let () = java_register_constructor "FileAuthenticationTag" (fun arguments -> Obj.repr (new fileAuthenticationTag (Obj.obj arguments)))


