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
(* package org.allbinary.logic.communication.smtp.configuration.user.event *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.util.HashMap *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.string.StringUtil *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

class userEmailEventConfiguration () =
  object (self)
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable name : string = ""
    method name = name
    method set_name value' = name <- value'
    val mutable eventListenerClassPath : string = ""
    method eventListenerClassPath = eventListenerClassPath
    method set_eventListenerClassPath value' = eventListenerClassPath <- value'
    
    
    

    method getName () : string =
        begin
        name
        end
    

    method setName ((name_arg : string)) : unit =
        begin
        name <- name_arg
        end
    

    method getEventListenerClassPath () : string =
        begin
        eventListenerClassPath
        end
    

    method setEventListenerClassPath ((eventListenerClassPath_arg : string)) : unit =
        begin
        eventListenerClassPath <- eventListenerClassPath_arg
        end
    

    method log () : string =
        begin
        (((("\nUser Email Event Log Info:" ^ "\nName: ") ^ (self#getName ())) ^ "\nEventListenerClassPath: ") ^ java_string_of (Obj.repr ((self#getEventListenerClassPath ()))))
        end

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        ();
        (self#setName ((StringUtil.getInstance ())#eMPTY_STRING));
        (self#setEventListenerClassPath ((StringUtil.getInstance ())#eMPTY_STRING));
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#eMAILLOGGING)) then begin
            ignore ((Obj.magic logUtil)#putF ("New", (Obj.magic self), " Constructor"))
        end
      end
    method jvmBinaryClassName () = "org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventConfiguration"
  end [@@warning "-20"]
(* Java overloaded constructors: an OCaml class has one constructor *)
let jinit_userEmailEventConfiguration_1 (jself : Obj.t) ((hashMap : java_hash_map)) : unit =
  let self : userEmailEventConfiguration = Obj.magic jself in
        (self#setName ((Obj.magic (hashMap#get ((UserEmailEventConfigurationData.get_nAME ()))))));
        (self#setEventListenerClassPath ((Obj.magic (hashMap#get ((UserEmailEventConfigurationData.get_lISTENER_CLASSPATH ()))))));
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#eMAILLOGGING)) then begin
            ignore ((Obj.magic self#logUtil)#putF (("Log: " ^ java_string_of (Obj.repr ((self#log ())))), (Obj.magic self), " Constructor"))
        end;
  ignore self [@@warning "-26-27"]
let () = java_register_constructor "UserEmailEventConfiguration" (fun arguments -> Obj.repr (new userEmailEventConfiguration (Obj.obj arguments)))
let rec new_userEmailEventConfiguration_1 ((hashMap : java_hash_map)) =
  let self = new userEmailEventConfiguration () in
        (self#setName ((Obj.magic (hashMap#get ((UserEmailEventConfigurationData.get_nAME ()))))));
        (self#setEventListenerClassPath ((Obj.magic (hashMap#get ((UserEmailEventConfigurationData.get_lISTENER_CLASSPATH ()))))));
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#eMAILLOGGING)) then begin
            ignore ((Obj.magic self#logUtil)#putF (("Log: " ^ java_string_of (Obj.repr ((self#log ())))), (Obj.magic self), " Constructor"))
        end;
  self
let () = java_register_constructor "UserEmailEventConfiguration:1" (fun arguments -> Obj.repr (new_userEmailEventConfiguration_1 (Obj.obj arguments)))


