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
(* package org.allbinary.logic.communication.smtp.configuration.server *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.util.HashMap *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.string.StringUtil *)
(* import org.allbinary.string.CommonStrings *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

class emailServerConfiguration () =
  object (self)
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable accountName : string = ""
    method accountName = accountName
    method set_accountName value' = accountName <- value'
    val mutable password : string = ""
    method password = password
    method set_password value' = password <- value'
    val mutable smtpServer : string = ""
    method smtpServer = smtpServer
    method set_smtpServer value' = smtpServer <- value'
    
    
    
    

    method setSmtpServer ((value : string)) : unit =
        begin
        smtpServer <- value
        end
    

    method getSmtpServer () : string =
        begin
        smtpServer
        end
    

    method getAccountName () : string =
        begin
        accountName
        end
    

    method setAccountName ((accountName_arg : string)) : unit =
        begin
        accountName <- accountName_arg
        end
    

    method getPassword () : string =
        begin
        password
        end
    

    method setPassword ((password_arg : string)) : unit =
        begin
        password <- password_arg
        end
    

    method log () : unit =
        begin
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#eMAILLOGGING)) then begin
            ignore ((Obj.magic logUtil)#putF ((java_string_of (Obj.repr self)), (Obj.magic self), "EmailServerConfiguration"))
        end
        end
    

    method toString () : string =
        begin
        (((((("Email Server Configuration:\n" ^ "Smtp Server: \n") ^ java_string_of (Obj.repr ((self#getSmtpServer ())))) ^ "\nAccount Name: ") ^ java_string_of (Obj.repr ((self#getAccountName ())))) ^ "\nPassword: ") ^ java_string_of (Obj.repr ((self#getPassword ()))))
        end

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        ();
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#eMAILLOGGING)) then begin
            let commonStrings : CommonStrings.commonStrings ref = ref (((CommonStrings.getInstance ()) :> CommonStrings.commonStrings)) in ();
            ignore ((Obj.magic logUtil)#putF ((!commonStrings)#sTART, (Obj.magic self), (!commonStrings)#cONSTRUCTOR))
        end;
        (self#setSmtpServer ((StringUtil.getInstance ())#eMPTY_STRING))
      end
    method jvmBinaryClassName () = "org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfiguration"
  end [@@warning "-20"]
(* Java overloaded constructors: an OCaml class has one constructor *)
let jinit_emailServerConfiguration_1 (jself : Obj.t) ((hashMap : java_hash_map)) : unit =
  let self : emailServerConfiguration = Obj.magic jself in
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#eMAILLOGGING)) then begin
            let commonStrings : CommonStrings.commonStrings ref = ref (((CommonStrings.getInstance ()) :> CommonStrings.commonStrings)) in ();
            ignore ((Obj.magic self#logUtil)#putF ((!commonStrings)#sTART, (Obj.magic self), "EmailServerConfiguration(HashMap)"))
        end;
        (self#setAccountName ((Obj.magic (hashMap#get ((EmailServerConfigurationData.get_aCCOUNT ()))))));
        (self#setPassword ((Obj.magic (hashMap#get ((EmailServerConfigurationData.get_pASSWORD ()))))));
        (self#setSmtpServer ((Obj.magic (hashMap#get ((EmailServerConfigurationData.get_sERVER ()))))));
        (self#log ());
  ignore self [@@warning "-26-27"]
let jinit_emailServerConfiguration_3 (jself : Obj.t) ((account : string), (password_arg : string), (server : string)) : unit =
  let self : emailServerConfiguration = Obj.magic jself in
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#eMAILLOGGING)) then begin
            let commonStrings : CommonStrings.commonStrings ref = ref (((CommonStrings.getInstance ()) :> CommonStrings.commonStrings)) in ();
            ignore ((Obj.magic self#logUtil)#putF ((!commonStrings)#sTART, (Obj.magic self), "EmailServerConfiguration(HashMap)"))
        end;
        (self#setAccountName (account));
        (self#setPassword (password_arg));
        (self#setSmtpServer (server));
        (self#log ());
  ignore self [@@warning "-26-27"]
let () = java_register_constructor "EmailServerConfiguration" (fun arguments -> Obj.repr (new emailServerConfiguration (Obj.obj arguments)))
let rec new_emailServerConfiguration_1 ((hashMap : java_hash_map)) =
  let self = new emailServerConfiguration () in
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#eMAILLOGGING)) then begin
            let commonStrings : CommonStrings.commonStrings ref = ref (((CommonStrings.getInstance ()) :> CommonStrings.commonStrings)) in ();
            ignore ((Obj.magic self#logUtil)#putF ((!commonStrings)#sTART, (Obj.magic self), "EmailServerConfiguration(HashMap)"))
        end;
        (self#setAccountName ((Obj.magic (hashMap#get ((EmailServerConfigurationData.get_aCCOUNT ()))))));
        (self#setPassword ((Obj.magic (hashMap#get ((EmailServerConfigurationData.get_pASSWORD ()))))));
        (self#setSmtpServer ((Obj.magic (hashMap#get ((EmailServerConfigurationData.get_sERVER ()))))));
        (self#log ());
  self
and new_emailServerConfiguration_3 ((account : string), (password_arg : string), (server : string)) =
  let self = new emailServerConfiguration () in
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#eMAILLOGGING)) then begin
            let commonStrings : CommonStrings.commonStrings ref = ref (((CommonStrings.getInstance ()) :> CommonStrings.commonStrings)) in ();
            ignore ((Obj.magic self#logUtil)#putF ((!commonStrings)#sTART, (Obj.magic self), "EmailServerConfiguration(HashMap)"))
        end;
        (self#setAccountName (account));
        (self#setPassword (password_arg));
        (self#setSmtpServer (server));
        (self#log ());
  self
let () = java_register_constructor "EmailServerConfiguration:1" (fun arguments -> Obj.repr (new_emailServerConfiguration_1 (Obj.obj arguments)))
let () = java_register_constructor "EmailServerConfiguration:3" (fun arguments -> Obj.repr (new_emailServerConfiguration_3 (Obj.obj arguments)))


