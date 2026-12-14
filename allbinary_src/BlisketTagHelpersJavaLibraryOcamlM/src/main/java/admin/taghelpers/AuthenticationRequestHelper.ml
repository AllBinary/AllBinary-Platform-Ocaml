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
(* package admin.taghelpers *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.util.HashMap *)
(* import org.allbinary.util.BasicArrayList *)
(* import org.allbinary.util.BasicArrayListD *)
(* import javax.servlet.http.HttpServletRequest *)
(* import javax.servlet.jsp.PageContext *)
(* import org.allbinary.business.user.UserData *)
(* import org.allbinary.business.user.UserInterface *)
(* import org.allbinary.business.user.password.Password *)
(* import org.allbinary.business.user.role.BasicUserRole *)
(* import org.allbinary.data.tables.user.UserEntityFactory *)
(* import org.allbinary.data.tables.user.UserEntityInterface *)
(* import org.allbinary.globals.GLOBALS2 *)
(* import org.allbinary.logic.communication.http.request.session.WeblisketSession *)
(* import org.allbinary.logic.communication.http.request.session.WeblisketSessionData *)
(* import org.allbinary.logic.communication.http.request.session.WeblisketSessionInterface *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.communication.smtp.email.NewPasswordEmail *)
(* import org.allbinary.logic.string.StringMaker *)
(* import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface *)
(* import org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

let jskip_authenticationRequestHelper : bool ref = ref false
class authenticationRequestHelper () =
  object (self)
    inherit TagHelper.tagHelper ()
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable abeClientInformation : AbeClientInformationInterface.abeClientInformationInterface = (Obj.magic 0)
    method abeClientInformation = abeClientInformation
    method set_abeClientInformation value' = abeClientInformation <- value'
    val mutable weblisketSession : WeblisketSession.weblisketSession = (Obj.magic 0)
    method weblisketSession = weblisketSession
    method set_weblisketSession value' = weblisketSession <- value'
    val mutable request : Obj.t = Obj.repr 0
    method request : 'r. 'r = Obj.magic request
    method set_request : 'v. 'v -> unit = fun value' -> request <- Obj.repr value'
    
    
    

    method generateNewPassword () : string =
        try
        begin
        if (((Obj.repr (weblisketSession)) != (Obj.repr ((Obj.magic 0)))) && ((Obj.repr ((weblisketSession#getId ()))) != (Obj.repr ((Obj.magic 0))))) then begin
            let startIndex : int ref = ref ((String.length (weblisketSession#getId ()))) in ();
            if (!startIndex >= 8) then begin
                raise (Java_return (Obj.repr ((String.sub (weblisketSession#getId ()) ((!startIndex - 8)) (String.length (weblisketSession#getId ()) - ((!startIndex - 8)))))))
            end else begin
                raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr ("Error Generating New Password")))
            end
        end else begin
            raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr ("No Session Available For Generating New Password")))
        end
        end
        with Java_return value -> Obj.obj value [@@warning "-7"]
    

    method newPassword () : bool =
        try
        begin
        (try
            let userName : string ref = ref (((Obj.magic request)#getParameter ((WeblisketSessionData.get_rEMOVABLEUSERNAME ())))) in ();
            let email : string ref = ref (((Obj.magic request)#getParameter ((UserData.get_mAINEMAIL ())))) in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#tAGHELPER)) then begin
                ignore ((Obj.magic logUtil)#putF (("Generating New Password For: " ^ !userName), (Obj.magic self), "newPassword()"))
            end;
            let userEntityInterface : UserEntityInterface.userEntityInterface ref = ref (((UserEntityFactory.getInstance ()) :> UserEntityInterface.userEntityInterface)) in ();
            let userInterface : UserInterface.userInterface ref = ref ((((!userEntityInterface)#getUser (!userName)) :> UserInterface.userInterface)) in ();
            if ((String.compare ((!userInterface)#getMainEmail ()) (!email)) != 0) then begin
                if (((Obj.repr (((!userInterface)#getSecondaryEmail ()))) != (Obj.repr ((Obj.magic 0)))) && ((String.compare ((!userInterface)#getSecondaryEmail ()) (!email)) != 0)) then begin
                    if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#tAGHELPER)) then begin
                        ignore ((Obj.magic logUtil)#putF ("Requested Email Is Not In User Profile", (Obj.magic self), "newPassword()"))
                    end;
                    raise (Java_return (Obj.repr (false)))
                end
            end;
            let newPassword : string ref = ref ((self#generateNewPassword ())) in ();
            ignore ((!userInterface)#setPassword (!newPassword));
            let newPasswordHashMap : java_hash_map ref = ref ((((!userInterface)#toPasswordHashMap ()) :> java_hash_map)) in ();
            ignore ((UserEntityFactory.getInstance ())#update (!userName, !newPasswordHashMap));
            ignore ((new NewPasswordEmail.newPasswordEmail (abeClientInformation, !userInterface, !newPassword))#process ());
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#tAGHELPER)) then begin
                ignore ((Obj.magic logUtil)#putF (("Generated New Password For: " ^ !userName), (Obj.magic self), "newPassword()"))
            end;
            true
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#tAGHELPERERROR)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#eXCEPTION, (Obj.magic self), "newPassword()", e))
            end;
            false
        end)
        end
        with Java_return value -> Obj.obj value [@@warning "-7"]
    

    method changePassword () : bool =
        try
        begin
        (try
            let userName : string ref = ref (((Obj.magic request)#getParameter ((WeblisketSessionData.get_rEMOVABLEUSERNAME ())))) in ();
            let passwordString : string ref = ref (((Obj.magic request)#getParameter ((WeblisketSessionData.get_rEMOVABLEPASSWORD ())))) in ();
            let newPassword : string ref = ref (((Obj.magic request)#getParameter ((WeblisketSessionData.get_rEMOVABLENEWPASSWORD ())))) in ();
            let newReenteredPassword : string ref = ref (((Obj.magic request)#getParameter ((WeblisketSessionData.get_rEMOVABLEREENTERNEWPASSWORD ())))) in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#tAGHELPER)) then begin
                ignore ((Obj.magic logUtil)#putF (("Changing Password For User: " ^ !userName), (Obj.magic self), "changePassword()"))
            end;
            let password : Password.password ref = ref (((new Password.password (!newPassword)) :> Password.password)) in ();
            if (not ((!password)#isValid ())) then begin
                if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#tAGHELPER)) then begin
                    ignore ((Obj.magic logUtil)#putF ("New Password Is Not Valid", (Obj.magic self), "changePassword()"))
                end;
                raise (Java_return (Obj.repr (false)))
            end;
            if ((String.compare (!newPassword) (!newReenteredPassword)) != 0) then begin
                if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#tAGHELPER)) then begin
                    ignore ((Obj.magic logUtil)#putF ("New Password Fields Do Not Match", (Obj.magic self), "changePassword()"))
                end;
                raise (Java_return (Obj.repr (false)))
            end;
            let sessionPassword : string ref = ref ((weblisketSession#getPassword ())) in ();
            let userEntityInterface : UserEntityInterface.userEntityInterface ref = ref (((UserEntityFactory.getInstance ()) :> UserEntityInterface.userEntityInterface)) in ();
            let userInterface : UserInterface.userInterface ref = ref ((((!userEntityInterface)#getUser (!userName)) :> UserInterface.userInterface)) in ();
            let login : string ref = ref (((!userEntityInterface)#login (!userName, !passwordString))) in ();
            if ((String.compare (!login) ((GLOBALS2.get_lOGINSUCCESS ()))) == 0) then begin
                if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#tAGHELPER)) then begin
                    ignore ((Obj.magic logUtil)#putF ("Authentication Successful", (Obj.magic self), "changePassword()"))
                end;
                let newPasswordHashMap : java_hash_map ref = ref ((((!password)#toHashMap ((Obj.magic 0))) :> java_hash_map)) in ();
                ignore ((UserEntityFactory.getInstance ())#update (!userName, !newPasswordHashMap));
                ignore ((new NewPasswordEmail.newPasswordEmail (abeClientInformation, !userInterface, !newPassword))#process ());
                raise (Java_return (Obj.repr (true)))
            end;
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#tAGHELPER)) then begin
                ignore ((Obj.magic logUtil)#putF ("Authentication Failed", (Obj.magic self), "changePassword()"))
            end;
            false
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#tAGHELPERERROR)) then begin
                ignore ((Obj.magic logUtil)#put ("Authentication Failed", (Obj.magic self), "changePassword()", e))
            end;
            false
        end)
        end
        with Java_return value -> Obj.obj value [@@warning "-7"]
    

    method isRoleValid : 'any3. string * string * 'any3 -> bool = fun ((userName : string), (_password : string), roles) ->
        let roles = Obj.repr roles in
        try
        begin
        (try
            let userEntityInterface : UserEntityInterface.userEntityInterface ref = ref (((UserEntityFactory.getInstance ()) :> UserEntityInterface.userEntityInterface)) in ();
            let userInterface : UserInterface.userInterface ref = ref ((((!userEntityInterface)#getUser (userName)) :> UserInterface.userInterface)) in ();
            if ((Obj.repr (((!userInterface)#getRole ()))) == (Obj.repr ((Obj.magic 0)))) then begin
                if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#tAGHELPER)) then begin
                    ignore ((Obj.magic logUtil)#putF (((("Role is null: " ^ java_string_of (Obj.repr (((!userInterface)#getRole ())))) ^ " Valid Roles: ") ^ (java_string_of (Obj.repr (Obj.magic roles)))), (Obj.magic self), "isRoleValid()"))
                end;
                raise (Java_return (Obj.repr (false)))
            end;
            let basicUserRoleArray : Obj.t array ref = ref (((Obj.magic roles)#toArray ())) in ();
            let size : int ref = ref ((Array.length (!basicUserRoleArray))) in ();
            for index = 0 to !size - 1 do
                let nextRole : BasicUserRole.basicUserRole ref = ref (((Obj.magic !basicUserRoleArray.(index)) :> BasicUserRole.basicUserRole)) in ();
                if ((((!userInterface)#getRole ())#getBasicUserRole ())#equals (!nextRole)) then begin
                    ignore ((!userInterface)#validateSession ((Obj.magic weblisketSession)));
                    ignore ((Obj.magic request)#removeAttribute ((WeblisketSessionData.get_rEMOVABLEUSERNAME ())));
                    ignore ((Obj.magic request)#removeAttribute ((WeblisketSessionData.get_rEMOVABLEPASSWORD ())));
                    raise (Java_return (Obj.repr (true)))
                end
            done;
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#tAGHELPER)) then begin
                let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
                ignore ((!stringBuffer)#append ("Role is not valid: "));
                ignore ((!stringBuffer)#append ((java_string_of (Obj.repr ((!userInterface)#getRole ())))));
                ignore ((!stringBuffer)#append (" Valid Roles: "));
                ignore ((!stringBuffer)#append ((java_string_of (Obj.repr (Obj.magic roles)))));
                ignore ((Obj.magic logUtil)#putF ((java_string_of (Obj.repr (!stringBuffer))), (Obj.magic self), "isRoleValid()"))
            end;
            false
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#tAGHELPERERROR)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#eXCEPTION, (Obj.magic self), "isRoleValid()", e))
            end;
            false
        end)
        end
        with Java_return value -> Obj.obj value [@@warning "-7-20"]

    initializer
      begin
        let jskip = !jskip_authenticationRequestHelper in jskip_authenticationRequestHelper := false;
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        abeClientInformation <- ((Obj.magic (java_call_static "ServiceClientInformationInterfaceFactory.getInstance" (Obj.repr ()))) :> AbeClientInformationInterface.abeClientInformationInterface);
        ();
        if not jskip then begin ()
        end
      end
    method jvmBinaryClassName () = "admin.taghelpers.AuthenticationRequestHelper"
  end [@@warning "-20"]
(* Java overloaded constructors: an OCaml class has one constructor *)
let jinit_authenticationRequestHelper_2_HashMap_PageContext (jself : Obj.t) ((hashMap : java_hash_map), pageContext) : unit =
  let self : authenticationRequestHelper = Obj.magic jself in
        self#set_weblisketSession ((WeblisketSession.new_weblisketSession_2_HashMap_PageContext (hashMap, pageContext)));
        self#set_request ((Obj.magic ((Obj.magic pageContext)#getRequest ())));
  ignore self [@@warning "-26-27-32"]
let jinit_authenticationRequestHelper_2_HashMap_HttpServletRequest (jself : Obj.t) ((hashMap : java_hash_map), httpServletRequest) : unit =
  let self : authenticationRequestHelper = Obj.magic jself in
        self#set_weblisketSession ((new WeblisketSession.weblisketSession (hashMap, httpServletRequest)));
        self#set_request (httpServletRequest);
  ignore self [@@warning "-26-27-32"]
let () = java_register_constructor "AuthenticationRequestHelper" (fun arguments -> Obj.repr (new authenticationRequestHelper (Obj.obj arguments)))
let new_authenticationRequestHelper_2_HashMap_PageContext ((hashMap : java_hash_map), pageContext) =
  let self = new authenticationRequestHelper () in
        self#set_weblisketSession ((WeblisketSession.new_weblisketSession_2_HashMap_PageContext (hashMap, pageContext)));
        self#set_request ((Obj.magic ((Obj.magic pageContext)#getRequest ())));
  self [@@warning "-26-27"]
let new_authenticationRequestHelper_2_HashMap_HttpServletRequest ((hashMap : java_hash_map), httpServletRequest) =
  let self = new authenticationRequestHelper () in
        self#set_weblisketSession ((new WeblisketSession.weblisketSession (hashMap, httpServletRequest)));
        self#set_request (httpServletRequest);
  self [@@warning "-26-27"]


