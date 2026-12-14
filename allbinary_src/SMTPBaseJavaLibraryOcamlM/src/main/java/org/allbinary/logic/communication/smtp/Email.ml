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
(* package org.allbinary.logic.communication.smtp *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.io.ByteArrayOutputStream *)
(* import java.io.PrintStream *)
(* import java.util.HashMap *)
(* import java.util.Properties *)
(* import javax.mail.Address *)
(* import javax.mail.Authenticator *)
(* import javax.mail.Message *)
(* import javax.mail.MessagingException *)
(* import javax.mail.Session *)
(* import javax.mail.internet.InternetAddress *)
(* import javax.mail.internet.InternetHeaders *)
(* import javax.mail.internet.MimeBodyPart *)
(* import javax.mail.internet.MimeMessage *)
(* import javax.mail.internet.MimeMultipart *)
(* import org.allbinary.data.tree.dom.ModDomHelper *)
(* import org.allbinary.logic.StdUtil *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.string.StringUtil *)
(* import org.allbinary.logic.string.StringValidationUtil *)
(* import org.allbinary.string.CommonStrings *)
(* import org.w3c.dom.Document *)
(* import org.w3c.dom.Node *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

let dEBUG : string = "mail.debug"
let get_dEBUG () = dEBUG
let () = java_register_static "Email.get_dEBUG" (fun _ -> Obj.repr (get_dEBUG ()))
let sMTP_HOST : string = "mail.smtp.host"
let get_sMTP_HOST () = sMTP_HOST
let () = java_register_static "Email.get_sMTP_HOST" (fun _ -> Obj.repr (get_sMTP_HOST ()))
let sMTP_PORT : string = "mail.smtp.port"
let get_sMTP_PORT () = sMTP_PORT
let () = java_register_static "Email.get_sMTP_PORT" (fun _ -> Obj.repr (get_sMTP_PORT ()))
let sMTP_USER : string = "mail.smtp.user"
let get_sMTP_USER () = sMTP_USER
let () = java_register_static "Email.get_sMTP_USER" (fun _ -> Obj.repr (get_sMTP_USER ()))
let sMTP_RETURN_ADDRESS : string = "mail.from"
let get_sMTP_RETURN_ADDRESS () = sMTP_RETURN_ADDRESS
let () = java_register_static "Email.get_sMTP_RETURN_ADDRESS" (fun _ -> Obj.repr (get_sMTP_RETURN_ADDRESS ()))
let sMTP_LOCAL_HOST : string = "mail.smtp.localhost"
let get_sMTP_LOCAL_HOST () = sMTP_LOCAL_HOST
let () = java_register_static "Email.get_sMTP_LOCAL_HOST" (fun _ -> Obj.repr (get_sMTP_LOCAL_HOST ()))
let jskip_email : bool ref = ref false
class email ((from : string), (to_ : string), (subject : string), (server : string), (textBody : string), (htmlAttachment : string), (contentBase : string)) =
  object (self)
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable commonStrings : CommonStrings.commonStrings = (Obj.magic 0)
    method commonStrings = commonStrings
    method set_commonStrings value' = commonStrings <- value'
    val mutable msg : Obj.t = Obj.repr 0
    method msg : 'r. 'r = Obj.magic msg
    method set_msg : 'v. 'v -> unit = fun value' -> msg <- Obj.repr value'
    val mutable properties : Allbinary_java_util.java_properties = (Obj.magic 0)
    method properties = properties
    method set_properties value' = properties <- value'
    val mutable bs : java_byte_array_output_stream = (Obj.magic 0)
    method bs = bs
    method set_bs value' = bs <- value'
    val mutable isDebug : bool = false
    method isDebug = isDebug
    method set_isDebug value' = isDebug <- value'
    
    
    

    method init_j7 ((from : string), (to_ : string), (subject : string), (server : string), (textBody : string), (htmlAttachment : string), (contentBase : string)) : unit =
        begin
        (try
            let stringValidationUtil : StringValidationUtil.stringValidationUtil ref = ref (((StringValidationUtil.getInstance ()) :> StringValidationUtil.stringValidationUtil)) in ();
            let mimeBodyParts : Obj.t ref = ref ((Obj.repr (Array.make ((if (not ((!stringValidationUtil)#isEmpty (htmlAttachment))) then 2 else 1)) (Obj.magic 0)))) in ();
            (Obj.magic !mimeBodyParts).(0) <- (new MimeBodyPart.mimeBodyPart ());
            ignore ((Obj.magic !mimeBodyParts).(0)#setText (textBody));
            if (not ((!stringValidationUtil)#isEmpty (htmlAttachment))) then begin
                let internetHeaders : Obj.t ref = ref ((Obj.repr (new InternetHeaders.internetHeaders ()))) in ();
                ignore ((Obj.magic (!internetHeaders))#addHeader ("Content-Type", "text/html"));
                if (not ((!stringValidationUtil)#isEmpty (contentBase))) then begin
                    ignore ((Obj.magic (!internetHeaders))#addHeader ("Content-Base", contentBase))
                end;
                (Obj.magic !mimeBodyParts).(1) <- (new MimeBodyPart.mimeBodyPart ((Obj.magic !internetHeaders), (java_string_get_bytes htmlAttachment)))
            end;
            (self#init_j8 (server, (Obj.magic (Obj.magic 0)), [| (new InternetAddress.internetAddress (from)) |], [| (new InternetAddress.internetAddress (to_)) |], (Obj.magic (Obj.magic 0)), (Obj.magic (Obj.magic 0)), subject, (Obj.magic !mimeBodyParts)))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#eMAILLOGGINGERROR)) then begin
                let commonStrings_arg : CommonStrings.commonStrings ref = ref (((CommonStrings.getInstance ()) :> CommonStrings.commonStrings)) in ();
                ignore ((Obj.magic logUtil)#put ((!commonStrings_arg)#eXCEPTION, (Obj.magic self), "emailConstructor", e))
            end;
            raise e
        end)
        end
    

    method init : 'any2 'any3 'any4 'any5 'any6 'any8. string * 'any2 * 'any3 * 'any4 * 'any5 * 'any6 * string * 'any8 -> unit = fun ((server : string), authenticator, addresses_from, addresses_to, addresses_cc, addresses_bcc, (subject : string), mimeBodyParts) ->
        let authenticator = Obj.repr authenticator in
        let addresses_from = Obj.repr addresses_from in
        let addresses_to = Obj.repr addresses_to in
        let addresses_cc = Obj.repr addresses_cc in
        let addresses_bcc = Obj.repr addresses_bcc in
        let mimeBodyParts = Obj.repr mimeBodyParts in
        begin
        properties <- (new Allbinary_java_util.java_properties ());
        ignore (properties#put (sMTP_HOST, server));
        (try
            let hostName : string ref = ref ((StringUtil.getInstance ())#eMPTY_STRING) in ();
            if ((StringValidationUtil.getInstance ())#isEmpty (!hostName)) then begin
                if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#eMAILLOGGINGERROR)) then begin
                    ignore ((Obj.magic logUtil)#putF ("Unable to get HostName so using fake", (Obj.magic self), "init()"))
                end;
                ignore (properties#put (sMTP_LOCAL_HOST, "FakeHostName"))
            end
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#eMAILLOGGINGERROR)) then begin
                ignore ((Obj.magic logUtil)#put ("Continuing on Exception: Unable to get HostName", (Obj.magic self), "init()", e))
            end;
            ignore (properties#put (sMTP_LOCAL_HOST, "FakeHostName"))
        end);
        if isDebug then begin
            ignore (properties#put (dEBUG, "true"))
        end;
        let session : Obj.t ref = ref ((Obj.repr (Session.getInstance (properties, (Obj.magic authenticator))))) in ();
        if isDebug then begin
            ignore ((Obj.magic (!session))#setDebug (true));
            bs <- (new java_byte_array_output_stream ());
            let printStream : java_print_stream ref = ref (((Obj.obj (java_new "PrintStream" (Obj.repr (bs)))) :> java_print_stream)) in ();
            ignore ((Obj.magic (!session))#setDebugOut (!printStream))
        end;
        msg <- Obj.repr ((new MimeMessage.mimeMessage ((Obj.magic !session))));
        ignore ((Obj.magic msg)#addFrom ((Obj.magic addresses_from)));
        ignore ((Obj.magic msg)#setRecipients ((Obj.magic (java_call_static "Message.get_recipientType" (Obj.repr ())))#tO, (Obj.magic addresses_to)));
        ignore ((Obj.magic msg)#setRecipients ((Obj.magic (java_call_static "Message.get_recipientType" (Obj.repr ())))#cC, (Obj.magic addresses_cc)));
        ignore ((Obj.magic msg)#setRecipients ((Obj.magic (java_call_static "Message.get_recipientType" (Obj.repr ())))#bCC, (Obj.magic addresses_bcc)));
        ignore ((Obj.magic msg)#setSubject (subject));
        let mimeMultipart : Obj.t ref = ref ((Obj.repr (new MimeMultipart.mimeMultipart ()))) in ();
        for i = 0 to (Array.length (Obj.magic mimeBodyParts)) - 1 do
            ignore ((Obj.magic (!mimeMultipart))#addBodyPart ((Obj.magic mimeBodyParts).(i)))
        done;
        ignore ((Obj.magic msg)#setContent ((Obj.magic !mimeMultipart)))
        end [@@warning "-20"]

    method init_j8 : 'any2 'any3 'any4 'any5 'any6 'any8. string * 'any2 * 'any3 * 'any4 * 'any5 * 'any6 * string * 'any8 -> unit = fun ((server : string), authenticator, addresses_from, addresses_to, addresses_cc, addresses_bcc, (subject : string), mimeBodyParts) ->
        let authenticator = Obj.repr authenticator in
        let addresses_from = Obj.repr addresses_from in
        let addresses_to = Obj.repr addresses_to in
        let addresses_cc = Obj.repr addresses_cc in
        let addresses_bcc = Obj.repr addresses_bcc in
        let mimeBodyParts = Obj.repr mimeBodyParts in
        begin
        properties <- (new Allbinary_java_util.java_properties ());
        ignore (properties#put (sMTP_HOST, server));
        (try
            let hostName : string ref = ref ((StringUtil.getInstance ())#eMPTY_STRING) in ();
            if ((StringValidationUtil.getInstance ())#isEmpty (!hostName)) then begin
                if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#eMAILLOGGINGERROR)) then begin
                    ignore ((Obj.magic logUtil)#putF ("Unable to get HostName so using fake", (Obj.magic self), "init()"))
                end;
                ignore (properties#put (sMTP_LOCAL_HOST, "FakeHostName"))
            end
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#eMAILLOGGINGERROR)) then begin
                ignore ((Obj.magic logUtil)#put ("Continuing on Exception: Unable to get HostName", (Obj.magic self), "init()", e))
            end;
            ignore (properties#put (sMTP_LOCAL_HOST, "FakeHostName"))
        end);
        if isDebug then begin
            ignore (properties#put (dEBUG, "true"))
        end;
        let session : Obj.t ref = ref ((Obj.repr (Session.getInstance (properties, (Obj.magic authenticator))))) in ();
        if isDebug then begin
            ignore ((Obj.magic (!session))#setDebug (true));
            bs <- (new java_byte_array_output_stream ());
            let printStream : java_print_stream ref = ref (((Obj.obj (java_new "PrintStream" (Obj.repr (bs)))) :> java_print_stream)) in ();
            ignore ((Obj.magic (!session))#setDebugOut (!printStream))
        end;
        msg <- Obj.repr ((new MimeMessage.mimeMessage ((Obj.magic !session))));
        ignore ((Obj.magic msg)#addFrom ((Obj.magic addresses_from)));
        ignore ((Obj.magic msg)#setRecipients ((Obj.magic (java_call_static "Message.get_recipientType" (Obj.repr ())))#tO, (Obj.magic addresses_to)));
        ignore ((Obj.magic msg)#setRecipients ((Obj.magic (java_call_static "Message.get_recipientType" (Obj.repr ())))#cC, (Obj.magic addresses_cc)));
        ignore ((Obj.magic msg)#setRecipients ((Obj.magic (java_call_static "Message.get_recipientType" (Obj.repr ())))#bCC, (Obj.magic addresses_bcc)));
        ignore ((Obj.magic msg)#setSubject (subject));
        let mimeMultipart : Obj.t ref = ref ((Obj.repr (new MimeMultipart.mimeMultipart ()))) in ();
        for i = 0 to (Array.length (Obj.magic mimeBodyParts)) - 1 do
            ignore ((Obj.magic (!mimeMultipart))#addBodyPart ((Obj.magic mimeBodyParts).(i)))
        done;
        ignore ((Obj.magic msg)#setContent ((Obj.magic !mimeMultipart)))
        end [@@warning "-20"]
    

    method getMimeMessage : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic msg)))
        end
    

    method getDebugInfo () : string =
        try
        begin
        if isDebug then begin
            raise (Java_return (Obj.repr (("More Logging Before This To Standard Out: " ^ (java_string_of (Obj.repr ((java_string_of (Obj.repr bs)))))))))
        end else begin
            raise (Java_return (Obj.repr ("Debugging Is Off")))
        end
        end
        with Java_return value -> Obj.obj value
    

    method log () : string =
        begin
        ("\nHashMap: " ^ (java_string_of (Obj.repr (self#toHashMap ()))))
        end
    

    method toHashMap () : java_hash_map =
        begin
        (try
            let hashMap : java_hash_map ref = ref ((((Obj.magic (Allbinary_java_null.java_non_null "StdUtil.getInstance" (java_call_static "StdUtil.getInstance" (Obj.repr ()))))#createHashMap ()) :> java_hash_map)) in ();
            ignore ((!hashMap)#put ((EmailData.get_sERVER ()), (Obj.magic (properties#get (sMTP_HOST)))));
            let addresses : Obj.t ref = ref ((Obj.repr ((Obj.magic msg)#getFrom ()))) in ();
            if ((Obj.repr ((Obj.magic !addresses))) != (Obj.repr ((Obj.magic 0)))) then begin
                for index = 0 to (Array.length (Obj.magic (!addresses))) - 1 do
                    ignore ((!hashMap)#put ((EmailData.get_fROM ()), (java_string_of (Obj.repr (Obj.magic !addresses).(index)))))
                done
            end;
            addresses := Obj.repr (((Obj.magic msg)#getRecipients ((Obj.magic (java_call_static "Message.get_recipientType" (Obj.repr ())))#tO)));
            if ((Obj.repr ((Obj.magic !addresses))) != (Obj.repr ((Obj.magic 0)))) then begin
                for index = 0 to (Array.length (Obj.magic (!addresses))) - 1 do
                    ignore ((!hashMap)#put ((EmailData.get_tO ()), (java_string_of (Obj.repr (Obj.magic !addresses).(index)))))
                done
            end;
            addresses := Obj.repr (((Obj.magic msg)#getRecipients ((Obj.magic (java_call_static "Message.get_recipientType" (Obj.repr ())))#cC)));
            if ((Obj.repr ((Obj.magic !addresses))) != (Obj.repr ((Obj.magic 0)))) then begin
                for index = 0 to (Array.length (Obj.magic (!addresses))) - 1 do
                    ignore ((!hashMap)#put ((EmailData.get_cC ()), (java_string_of (Obj.repr (Obj.magic !addresses).(index)))))
                done
            end;
            addresses := Obj.repr (((Obj.magic msg)#getRecipients ((Obj.magic (java_call_static "Message.get_recipientType" (Obj.repr ())))#bCC)));
            if ((Obj.repr ((Obj.magic !addresses))) != (Obj.repr ((Obj.magic 0)))) then begin
                for index = 0 to (Array.length (Obj.magic (!addresses))) - 1 do
                    ignore ((!hashMap)#put ((EmailData.get_bCC ()), (java_string_of (Obj.repr (Obj.magic !addresses).(index)))))
                done
            end;
            ignore ((!hashMap)#put ((EmailData.get_sUBJECT ()), ((Obj.magic msg)#getSubject ())));
            let mimeMultipart : Obj.t ref = ref ((Obj.repr (Obj.magic ((Obj.magic msg)#getContent ())))) in ();
            if ((Obj.repr ((Obj.magic !mimeMultipart))) != (Obj.repr ((Obj.magic 0)))) then begin
                for index = 0 to ((Obj.magic (!mimeMultipart))#getCount ()) - 1 do
                    let content : string ref = ref ((Obj.magic (((Obj.magic (!mimeMultipart))#getBodyPart (index))#getContent ()))) in ();
                    ignore ((!hashMap)#put ((EmailData.get_cONTENT ()), !content))
                done
            end;
            (!hashMap :> java_hash_map)
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#eMAILLOGGINGERROR)) then begin
                ignore ((Obj.magic logUtil)#put (commonStrings#eXCEPTION, (Obj.magic self), "toHashMap()", e))
            end;
            raise e
        end)
        end
    

    method toXmlNode : 'any1 'return. 'any1 -> 'return = fun (document) ->
        let document = Obj.repr document in
        begin
        let node : Obj.t ref = ref ((Obj.repr (ModDomHelper.createNameValueNodes_j3 ((Obj.magic document), (EmailData.get_nAME ()), (self#toHashMap ()))))) in ();
        (Obj.magic ((Obj.magic !node)))
        end [@@warning "-20"]
    

    method toXmlDoc : 'return. unit -> 'return = fun () ->
        begin
        raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr ((CommonStrings.getInstance ())#nOT_IMPLEMENTED)))
        end

    initializer
      begin
        let jskip = !jskip_email in jskip_email := false;
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        commonStrings <- ((CommonStrings.getInstance ()) :> CommonStrings.commonStrings);
        ();
        if not jskip then begin ();
        isDebug <- false;
        (self#init_j7 (from, to_, subject, server, textBody, htmlAttachment, contentBase))
        end
      end
    method jvmBinaryClassName () = "org.allbinary.logic.communication.smtp.Email"
  end [@@warning "-20"]
(* Java overloaded constructors: an OCaml class has one constructor *)
let jinit_email_8 (jself : Obj.t) ((from : string), (to_ : string), (subject : string), (server : string), (textBody : string), (htmlAttachment : string), (contentBase : string), (isDebug_arg : bool)) : unit =
  let self : email = Obj.magic jself in
        self#set_isDebug (isDebug_arg);
        (self#init_j7 (from, to_, subject, server, textBody, htmlAttachment, contentBase));
  ignore self [@@warning "-26-27-32"]
let () = java_register_constructor "Email" (fun arguments -> Obj.repr (new email (Obj.obj arguments)))
let new_email_8 ((from : string), (to_ : string), (subject : string), (server : string), (textBody : string), (htmlAttachment : string), (contentBase : string), (isDebug_arg : bool)) =
  jskip_email := true;
  let self = new email ((Obj.magic from), (Obj.magic to_), (Obj.magic subject), (Obj.magic server), (Obj.magic textBody), (Obj.magic htmlAttachment), (Obj.magic contentBase)) in
        self#set_isDebug (isDebug_arg);
        (self#init_j7 (from, to_, subject, server, textBody, htmlAttachment, contentBase));
  self [@@warning "-26-27"]
let () = java_register_constructor "Email:8" (fun arguments -> Obj.repr (new_email_8 (Obj.obj arguments)))


