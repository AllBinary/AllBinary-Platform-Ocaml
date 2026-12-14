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
(* import org.allbinary.data.tree.dom.DomNodeHelper *)
(* import org.allbinary.data.tree.dom.DomNodeInterface *)
(* import org.allbinary.data.tree.dom.ModDomHelper *)
(* import org.allbinary.logic.StdUtil *)
(* import org.w3c.dom.Document *)
(* import org.w3c.dom.Node *)
(* import org.w3c.dom.NodeList *)

let jskip_userEmailEventConfigurationView : bool ref = ref false
class userEmailEventConfigurationView () =
  object (self)
    val mutable userEmailEventConfigurationInterface : UserEmailEventConfigurationInterface.userEmailEventConfigurationInterface = (Obj.magic 0)
    method userEmailEventConfigurationInterface = userEmailEventConfigurationInterface
    method set_userEmailEventConfigurationInterface value' = userEmailEventConfigurationInterface <- value'
    
    
    

    method toXmlNode : 'any1 'return. 'any1 -> 'return = fun (document) ->
        let document = Obj.repr document in
        begin
        let userEmailEventConfigurationMapping : UserEmailEventConfigurationMapping.userEmailEventConfigurationMapping ref = ref (((new UserEmailEventConfigurationMapping.userEmailEventConfigurationMapping ((self#getUserEmailEventConfigurationInterface ()))) :> UserEmailEventConfigurationMapping.userEmailEventConfigurationMapping)) in ();
        let hashMap : java_hash_map ref = ref ((((!userEmailEventConfigurationMapping)#toHashMap ()) :> java_hash_map)) in ();
        let node : Obj.t ref = ref ((Obj.repr (ModDomHelper.createNameValueNodes_j3_Document_String_HashMap ((Obj.magic document), (UserEmailEventConfigurationData.get_nAME ()), !hashMap)))) in ();
        (Obj.magic ((Obj.magic !node)))
        end [@@warning "-20"]
    

    method getUserEmailEventConfigurationInterface : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic (userEmailEventConfigurationInterface))
        end
    

    method setUserEmailEventConfigurationInterface : 'any1. 'any1 -> unit = fun (userEmailEventConfigurationInterface_arg) ->
        let userEmailEventConfigurationInterface_arg = Obj.repr userEmailEventConfigurationInterface_arg in
        begin
        userEmailEventConfigurationInterface <- (Obj.magic userEmailEventConfigurationInterface_arg)
        end [@@warning "-20"]

    initializer
      begin
        let jskip = !jskip_userEmailEventConfigurationView in jskip_userEmailEventConfigurationView := false;
        ();
        if not jskip then begin ()
        end
      end
    method jvmBinaryClassName () = "org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventConfigurationView"
  end
(* Java overloaded constructors: an OCaml class has one constructor *)
let jinit_userEmailEventConfigurationView_1_Node (jself : Obj.t) (node) : unit =
  let self : userEmailEventConfigurationView = Obj.magic jself in
        let childNodeList : Obj.t ref = ref ((Obj.repr ((Obj.magic node)#getChildNodes ()))) in ();
        let hashMap : java_hash_map ref = ref ((((Obj.magic (Allbinary_java_null.java_non_null "StdUtil.getInstance" (java_call_static "StdUtil.getInstance" (Obj.repr ()))))#createHashMap ()) :> java_hash_map)) in ();
        let name : string ref = ref ((DomNodeHelper.getTextNodeValue_j2 ((UserEmailEventConfigurationData.get_nAME ()), (Obj.magic !childNodeList)))) in ();
        ignore ((!hashMap)#put ((UserEmailEventConfigurationData.get_nAME ()), !name));
        let eventListenerClassPath : string ref = ref ((DomNodeHelper.getTextNodeValue_j2 ((UserEmailEventConfigurationData.get_lISTENER_CLASSPATH ()), (Obj.magic !childNodeList)))) in ();
        ignore ((!hashMap)#put ((UserEmailEventConfigurationData.get_lISTENER_CLASSPATH ()), !eventListenerClassPath));
        (self#setUserEmailEventConfigurationInterface ((Obj.magic (UserEmailEventConfiguration.new_userEmailEventConfiguration_1 (!hashMap)))));
  ignore self [@@warning "-26-27-32"]
let jinit_userEmailEventConfigurationView_1_UserEmailEventConfigurationInterface (jself : Obj.t) ((userEmailEventConfigurationInterface_arg : UserEmailEventConfigurationInterface.userEmailEventConfigurationInterface)) : unit =
  let self : userEmailEventConfigurationView = Obj.magic jself in
        (self#setUserEmailEventConfigurationInterface (userEmailEventConfigurationInterface_arg));
  ignore self [@@warning "-26-27-32"]
let () = java_register_constructor "UserEmailEventConfigurationView" (fun arguments -> Obj.repr (new userEmailEventConfigurationView (Obj.obj arguments)))
let new_userEmailEventConfigurationView_1_Node (node) =
  let self = new userEmailEventConfigurationView () in
        let childNodeList : Obj.t ref = ref ((Obj.repr ((Obj.magic node)#getChildNodes ()))) in ();
        let hashMap : java_hash_map ref = ref ((((Obj.magic (Allbinary_java_null.java_non_null "StdUtil.getInstance" (java_call_static "StdUtil.getInstance" (Obj.repr ()))))#createHashMap ()) :> java_hash_map)) in ();
        let name : string ref = ref ((DomNodeHelper.getTextNodeValue_j2 ((UserEmailEventConfigurationData.get_nAME ()), (Obj.magic !childNodeList)))) in ();
        ignore ((!hashMap)#put ((UserEmailEventConfigurationData.get_nAME ()), !name));
        let eventListenerClassPath : string ref = ref ((DomNodeHelper.getTextNodeValue_j2 ((UserEmailEventConfigurationData.get_lISTENER_CLASSPATH ()), (Obj.magic !childNodeList)))) in ();
        ignore ((!hashMap)#put ((UserEmailEventConfigurationData.get_lISTENER_CLASSPATH ()), !eventListenerClassPath));
        (self#setUserEmailEventConfigurationInterface ((Obj.magic (UserEmailEventConfiguration.new_userEmailEventConfiguration_1 (!hashMap)))));
  self [@@warning "-26-27"]
let new_userEmailEventConfigurationView_1_UserEmailEventConfigurationInterface ((userEmailEventConfigurationInterface_arg : UserEmailEventConfigurationInterface.userEmailEventConfigurationInterface)) =
  let self = new userEmailEventConfigurationView () in
        (self#setUserEmailEventConfigurationInterface (userEmailEventConfigurationInterface_arg));
  self [@@warning "-26-27"]


