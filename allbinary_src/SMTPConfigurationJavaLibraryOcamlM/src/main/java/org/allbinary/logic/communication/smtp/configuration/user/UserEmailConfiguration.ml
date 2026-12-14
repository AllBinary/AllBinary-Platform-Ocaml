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
(* package org.allbinary.logic.communication.smtp.configuration.user *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.util.HashMap *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfiguration *)
(* import org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfigurationInterface *)
(* import org.allbinary.string.CommonStrings *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

class userEmailConfiguration () =
  object (self)
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable commonStrings : CommonStrings.commonStrings = (Obj.magic 0)
    method commonStrings = commonStrings
    method set_commonStrings value' = commonStrings <- value'
    val mutable userEmailEventsConfigurationInterface : UserEmailEventsConfigurationInterface.userEmailEventsConfigurationInterface = (Obj.magic 0)
    method userEmailEventsConfigurationInterface = userEmailEventsConfigurationInterface
    method set_userEmailEventsConfigurationInterface value' = userEmailEventsConfigurationInterface <- value'
    
    
    

    method getUserEmailEventsConfigurationInterface : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic (userEmailEventsConfigurationInterface))
        end
    

    method setUserEmailEventsConfigurationInterface : 'any1. 'any1 -> unit = fun (userEmailEventsConfigurationInterface_arg) ->
        let userEmailEventsConfigurationInterface_arg = Obj.repr userEmailEventsConfigurationInterface_arg in
        begin
        userEmailEventsConfigurationInterface <- (Obj.magic userEmailEventsConfigurationInterface_arg)
        end [@@warning "-20"]

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        commonStrings <- ((CommonStrings.getInstance ()) :> CommonStrings.commonStrings);
        ();
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#eMAILLOGGING)) then begin
            ignore ((Obj.magic logUtil)#putF (commonStrings#cONSTRUCTOR, (Obj.magic self), commonStrings#cONSTRUCTOR))
        end;
        (self#setUserEmailEventsConfigurationInterface ((new UserEmailEventsConfiguration.userEmailEventsConfiguration ())))
      end
    method jvmBinaryClassName () = "org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfiguration"
  end [@@warning "-20"]
(* Java overloaded constructors: an OCaml class has one constructor *)
let jinit_userEmailConfiguration_1 (jself : Obj.t) ((hashMap : java_hash_map)) : unit =
  let self : userEmailConfiguration = Obj.magic jself in
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#eMAILLOGGING)) then begin
            ignore ((Obj.magic self#logUtil)#putF (self#commonStrings#cONSTRUCTOR, (Obj.magic self), self#commonStrings#cONSTRUCTOR))
        end;
        (self#setUserEmailEventsConfigurationInterface ((UserEmailEventsConfiguration.new_userEmailEventsConfiguration_1 (hashMap))));
  ignore self [@@warning "-26-27"]
let () = java_register_constructor "UserEmailConfiguration" (fun arguments -> Obj.repr (new userEmailConfiguration (Obj.obj arguments)))
let rec new_userEmailConfiguration_1 ((hashMap : java_hash_map)) =
  let self = new userEmailConfiguration () in
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#eMAILLOGGING)) then begin
            ignore ((Obj.magic self#logUtil)#putF (self#commonStrings#cONSTRUCTOR, (Obj.magic self), self#commonStrings#cONSTRUCTOR))
        end;
        (self#setUserEmailEventsConfigurationInterface ((UserEmailEventsConfiguration.new_userEmailEventsConfiguration_1 (hashMap))));
  self
let () = java_register_constructor "UserEmailConfiguration:1" (fun arguments -> Obj.repr (new_userEmailConfiguration_1 (Obj.obj arguments)))


