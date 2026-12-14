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
(* import java.util.Set *)
(* import org.allbinary.util.BasicArrayList *)
(* import org.allbinary.util.BasicArrayListD *)
(* import org.allbinary.data.tree.dom.DomNodeInterface *)
(* import org.allbinary.data.tree.dom.DomSearchHelper *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.string.CommonStrings *)
(* import org.w3c.dom.Document *)
(* import org.w3c.dom.Node *)
(* import org.w3c.dom.NodeList *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

let jskip_userEmailEventsConfigurationView : bool ref = ref false
class userEmailEventsConfigurationView () =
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
    

    method toXmlNode : 'any1 'return. 'any1 -> 'return = fun (document) ->
        let document = Obj.repr document in
        begin
        let userEmailConfigurationMapping : UserEmailEventsConfigurationMapping.userEmailEventsConfigurationMapping ref = ref (((new UserEmailEventsConfigurationMapping.userEmailEventsConfigurationMapping (userEmailEventsConfigurationInterface)) :> UserEmailEventsConfigurationMapping.userEmailEventsConfigurationMapping)) in ();
        let node : Obj.t ref = ref ((Obj.repr ((Obj.magic document)#createElement ((UserEmailEventsConfigurationData.get_nAME ()))))) in ();
        let emailEventHashMap : java_hash_map ref = ref ((((self#getUserEmailEventsConfigurationInterface ())#getEventConfigurationHashMap ()) :> java_hash_map)) in ();
        let set : Obj.t ref = ref ((Obj.repr ((!emailEventHashMap)#keySet ()))) in ();
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#eMAILLOGGING)) then begin
            ignore ((Obj.magic logUtil)#putF (("Number Of Email Events Specified in file: " ^ java_string_of (Obj.repr (((Obj.magic (!set))#size ())))), (Obj.magic self), commonStrings#cONSTRUCTOR))
        end;
        let eventNameArray : Obj.t array ref = ref (((Obj.magic (!set))#toArray ())) in ();
        let size : int ref = ref ((Array.length (!eventNameArray))) in ();
        for index = 0 to !size - 1 do
            let eventName : string ref = ref ((Obj.magic !eventNameArray.(index))) in ();
            let userEmailEventsConfigurationInterface_arg : UserEmailEventConfigurationInterface.userEmailEventConfigurationInterface ref = ref (((Obj.magic ((!emailEventHashMap)#get (!eventName))) :> UserEmailEventConfigurationInterface.userEmailEventConfigurationInterface)) in ();
            let userEmailEventConfigurationView : UserEmailEventConfigurationView.userEmailEventConfigurationView ref = ref (((UserEmailEventConfigurationView.new_userEmailEventConfigurationView_1_UserEmailEventConfigurationInterface (!userEmailEventsConfigurationInterface_arg)) :> UserEmailEventConfigurationView.userEmailEventConfigurationView)) in ();
            ignore ((Obj.magic (!node))#appendChild (((!userEmailEventConfigurationView)#toXmlNode ((Obj.magic document)))))
        done;
        (Obj.magic ((Obj.magic !node)))
        end [@@warning "-20"]

    initializer
      begin
        let jskip = !jskip_userEmailEventsConfigurationView in jskip_userEmailEventsConfigurationView := false;
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        commonStrings <- ((CommonStrings.getInstance ()) :> CommonStrings.commonStrings);
        ();
        if not jskip then begin ()
        end
      end
    method jvmBinaryClassName () = "org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfigurationView"
  end [@@warning "-20"]
(* Java overloaded constructors: an OCaml class has one constructor *)
let jinit_userEmailEventsConfigurationView_1_Node (jself : Obj.t) (node) : unit =
  let self : userEmailEventsConfigurationView = Obj.magic jself in
        self#set_userEmailEventsConfigurationInterface ((Obj.magic (new UserEmailEventsConfiguration.userEmailEventsConfiguration ())));
        let childNodeList : Obj.t ref = ref ((Obj.repr ((Obj.magic node)#getChildNodes ()))) in ();
        let emailEventConfigurationNodeVector : BasicArrayList.basicArrayList ref = ref (((DomSearchHelper.getAllNodesNoThrow ((UserEmailEventConfigurationData.get_nAME ()), (Obj.magic !childNodeList))) :> BasicArrayList.basicArrayList)) in ();
        let size : int ref = ref (((!emailEventConfigurationNodeVector)#size ())) in ();
        for index = 0 to !size - 1 do
            let userEmailConfigurationNode : Obj.t ref = ref ((Obj.repr (Obj.magic ((!emailEventConfigurationNodeVector)#get (index))))) in ();
            let userEmailEventConfigurationView : UserEmailEventConfigurationView.userEmailEventConfigurationView ref = ref (((UserEmailEventConfigurationView.new_userEmailEventConfigurationView_1_Node ((Obj.magic !userEmailConfigurationNode))) :> UserEmailEventConfigurationView.userEmailEventConfigurationView)) in ();
            ignore (self#userEmailEventsConfigurationInterface#addUserEmailEventConfiguration (((!userEmailEventConfigurationView)#getUserEmailEventConfigurationInterface ())))
        done;
  ignore self [@@warning "-26-27-32"]
let jinit_userEmailEventsConfigurationView_1_UserEmailEventsConfigurationInterface (jself : Obj.t) ((userEmailEventsConfigurationInterface_arg : UserEmailEventsConfigurationInterface.userEmailEventsConfigurationInterface)) : unit =
  let self : userEmailEventsConfigurationView = Obj.magic jself in
        self#set_userEmailEventsConfigurationInterface (userEmailEventsConfigurationInterface_arg);
  ignore self [@@warning "-26-27-32"]
let () = java_register_constructor "UserEmailEventsConfigurationView" (fun arguments -> Obj.repr (new userEmailEventsConfigurationView (Obj.obj arguments)))
let new_userEmailEventsConfigurationView_1_Node (node) =
  let self = new userEmailEventsConfigurationView () in
        self#set_userEmailEventsConfigurationInterface ((Obj.magic (new UserEmailEventsConfiguration.userEmailEventsConfiguration ())));
        let childNodeList : Obj.t ref = ref ((Obj.repr ((Obj.magic node)#getChildNodes ()))) in ();
        let emailEventConfigurationNodeVector : BasicArrayList.basicArrayList ref = ref (((DomSearchHelper.getAllNodesNoThrow ((UserEmailEventConfigurationData.get_nAME ()), (Obj.magic !childNodeList))) :> BasicArrayList.basicArrayList)) in ();
        let size : int ref = ref (((!emailEventConfigurationNodeVector)#size ())) in ();
        for index = 0 to !size - 1 do
            let userEmailConfigurationNode : Obj.t ref = ref ((Obj.repr (Obj.magic ((!emailEventConfigurationNodeVector)#get (index))))) in ();
            let userEmailEventConfigurationView : UserEmailEventConfigurationView.userEmailEventConfigurationView ref = ref (((UserEmailEventConfigurationView.new_userEmailEventConfigurationView_1_Node ((Obj.magic !userEmailConfigurationNode))) :> UserEmailEventConfigurationView.userEmailEventConfigurationView)) in ();
            ignore (self#userEmailEventsConfigurationInterface#addUserEmailEventConfiguration (((!userEmailEventConfigurationView)#getUserEmailEventConfigurationInterface ())))
        done;
  self [@@warning "-26-27"]
let new_userEmailEventsConfigurationView_1_UserEmailEventsConfigurationInterface ((userEmailEventsConfigurationInterface_arg : UserEmailEventsConfigurationInterface.userEmailEventsConfigurationInterface)) =
  let self = new userEmailEventsConfigurationView () in
        self#set_userEmailEventsConfigurationInterface (userEmailEventsConfigurationInterface_arg);
  self [@@warning "-26-27"]


