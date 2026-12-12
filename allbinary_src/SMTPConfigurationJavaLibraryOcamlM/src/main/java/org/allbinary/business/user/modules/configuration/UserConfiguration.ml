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
(* package org.allbinary.business.user.modules.configuration *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.util.HashMap *)
(* import org.allbinary.business.entry.EntryData *)
(* import org.allbinary.business.time.created.TimeCreated *)
(* import org.allbinary.business.time.modified.TimeLastModified *)
(* import org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfiguration *)
(* import org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfigurationInterface *)

class userConfiguration () =
  object
    val mutable userEmailConfigurationInterface : UserEmailConfigurationInterface.userEmailConfigurationInterface = (Obj.magic 0)
    method userEmailConfigurationInterface = userEmailConfigurationInterface
    method set_userEmailConfigurationInterface value' = userEmailConfigurationInterface <- value'
    val mutable timeCreated : TimeCreated.timeCreated = (Obj.magic 0)
    method timeCreated = timeCreated
    method set_timeCreated value' = timeCreated <- value'
    val mutable timeLastModified : TimeLastModified.timeLastModified = (Obj.magic 0)
    method timeLastModified = timeLastModified
    method set_timeLastModified value' = timeLastModified <- value'
    
    
    

    method getUserEmailConfigurationInterface : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic (userEmailConfigurationInterface))
        end
    

    method setUserEmailConfigurationInterface : 'any1. 'any1 -> unit = fun (userEmailConfigurationInterface_arg) ->
        let userEmailConfigurationInterface_arg = Obj.repr userEmailConfigurationInterface_arg in
        begin
        userEmailConfigurationInterface <- (Obj.magic userEmailConfigurationInterface_arg)
        end [@@warning "-20"]
    

    method getTimeCreated : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic (timeCreated))
        end
    

    method getTimeLastModified : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic (timeLastModified))
        end
    

    method setTimeCreated : 'any1. 'any1 -> unit = fun (timeCreated_arg) ->
        let timeCreated_arg = Obj.repr timeCreated_arg in
        begin
        timeCreated <- (Obj.magic timeCreated_arg)
        end [@@warning "-20"]
    

    method setTimeLastModified : 'any1. 'any1 -> unit = fun (timeLastModified_arg) ->
        let timeLastModified_arg = Obj.repr timeLastModified_arg in
        begin
        timeLastModified <- (Obj.magic timeLastModified_arg)
        end [@@warning "-20"]

    initializer
      begin
        ();
        userEmailConfigurationInterface <- (Obj.magic (new UserEmailConfiguration.userEmailConfiguration ()));
        timeCreated <- (TimeCreated.new_timeCreated_1_long (0));
        timeLastModified <- (TimeLastModified.new_timeLastModified_1_long (0))
      end
    method jvmBinaryClassName () = "org.allbinary.business.user.modules.configuration.UserConfiguration"
  end
(* Java overloaded constructors: an OCaml class has one constructor *)
let jinit_userConfiguration_1 (jself : Obj.t) ((hashMap : java_hash_map)) : unit =
  let self : userConfiguration = Obj.magic jself in
        self#set_userEmailConfigurationInterface ((Obj.magic (UserEmailConfiguration.new_userEmailConfiguration_1 (hashMap))));
        self#set_timeCreated ((new TimeCreated.timeCreated ((Obj.magic (hashMap#get ((EntryData.getInstance ())#tIMECREATED))))));
        self#set_timeLastModified ((new TimeLastModified.timeLastModified ((Obj.magic (hashMap#get ((EntryData.getInstance ())#lASTMODIFIED))))));
  ignore self [@@warning "-26-27"]
let () = java_register_constructor "UserConfiguration" (fun arguments -> Obj.repr (new userConfiguration (Obj.obj arguments)))
let rec new_userConfiguration_1 ((hashMap : java_hash_map)) =
  let self = new userConfiguration () in
        self#set_userEmailConfigurationInterface ((Obj.magic (UserEmailConfiguration.new_userEmailConfiguration_1 (hashMap))));
        self#set_timeCreated ((new TimeCreated.timeCreated ((Obj.magic (hashMap#get ((EntryData.getInstance ())#tIMECREATED))))));
        self#set_timeLastModified ((new TimeLastModified.timeLastModified ((Obj.magic (hashMap#get ((EntryData.getInstance ())#lASTMODIFIED))))));
  self
let () = java_register_constructor "UserConfiguration:1" (fun arguments -> Obj.repr (new_userConfiguration_1 (Obj.obj arguments)))


