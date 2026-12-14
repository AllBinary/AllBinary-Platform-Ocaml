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
(* package org.allbinary.input.automation.actions.script.condition *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.util.HashMap *)
(* import org.allbinary.data.tree.dom.DomNodeHelper *)
(* import org.allbinary.data.tree.dom.DomSearchHelper *)
(* import org.allbinary.data.tree.dom.ModDomHelper *)
(* import org.allbinary.logic.StdUtil *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.w3c.dom.Document *)
(* import org.w3c.dom.Node *)
(* import org.w3c.dom.NodeList *)

let nAME : string = "Always On/Off"
let get_nAME () = nAME
let () = java_register_static "AlwaysActionScriptCondition.get_nAME" (fun _ -> Obj.repr (get_nAME ()))
let jskip_alwaysActionScriptCondition : bool ref = ref false
class alwaysActionScriptCondition () =
  object (self)
    inherit BasicProfileActionScriptCondition.basicProfileActionScriptCondition (nAME) as super
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable alwaysActionScriptConditionJPanel : AlwaysActionScriptConditionJPanel.alwaysActionScriptConditionJPanel = (Obj.magic 0)
    method alwaysActionScriptConditionJPanel = alwaysActionScriptConditionJPanel
    method set_alwaysActionScriptConditionJPanel value' = alwaysActionScriptConditionJPanel <- value'
    val mutable isOn : bool = false
    method isOn = isOn
    method set_isOn value' = isOn <- value'
    
    
    

    method init () : unit =
        begin
        alwaysActionScriptConditionJPanel <- (new AlwaysActionScriptConditionJPanel.alwaysActionScriptConditionJPanel ((Obj.magic self)))
        end [@@warning "-7"]
    

    method isIsOn () : bool =
        begin
        isOn
        end [@@warning "-7"]
    

    method setIsOn ((isOn_arg : bool)) : unit =
        begin
        isOn <- isOn_arg
        end [@@warning "-7"]
    

    method showDialog () : unit =
        begin
        ignore ((alwaysActionScriptConditionJPanel#getAlwaysActionJDialog ())#setVisible (true))
        end [@@warning "-7"]
    

    method toHashMap () : java_hash_map =
        begin
        let hashMap : java_hash_map ref = ref ((((Obj.magic (Allbinary_java_null.java_non_null "StdUtil.getInstance" (java_call_static "StdUtil.getInstance" (Obj.repr ()))))#createHashMap ()) :> java_hash_map)) in ();
        ignore ((!hashMap)#put ((AlwaysActionScriptConditionData.get_iS_ON ()), (string_of_bool ((self#isIsOn ())))));
        ignore ((Obj.magic logUtil)#putF (("HashMap: " ^ (java_string_of (Obj.repr (!hashMap)))), (Obj.magic self), "toHashMap()"));
        (!hashMap :> java_hash_map)
        end [@@warning "-7"]
    

    method toXmlNode : 'any1 'return. 'any1 -> 'return = fun (document) ->
        let document = Obj.repr document in
        begin
        let node : Obj.t ref = ref ((Obj.repr (super#toXmlNode ((Obj.magic document))))) in ();
        ignore ((Obj.magic (!node))#appendChild ((ModDomHelper.createNodeWithValueNodes_j3_Document_String_HashMap ((Obj.magic document), (AlwaysActionScriptConditionData.get_nAME ()), (self#toHashMap ())))));
        (Obj.magic ((Obj.magic !node)))
        end [@@warning "-7-20"]
    

    method shouldProcess ((frame : int)) : bool =
        try
        begin
        if (self#isIsOn ()) then begin
            raise (Java_return (Obj.repr ((super#shouldProcess (frame)))))
        end;
        false
        end
        with Java_return value -> Obj.obj value [@@warning "-7"]
    

    method log () : unit =
        begin
        ignore ((Obj.magic logUtil)#putF (("Is On: " ^ java_string_of (Obj.repr ((self#isIsOn ())))), (Obj.magic self), "log"))
        end [@@warning "-7"]

    initializer
      begin
        let jskip = !jskip_alwaysActionScriptCondition in jskip_alwaysActionScriptCondition := false;
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        ();
        if not jskip then begin ();
        (* super(...) is the inherit clause *) ();
        (self#init ())
        end
      end
    method jvmBinaryClassName () = "org.allbinary.input.automation.actions.script.condition.AlwaysActionScriptCondition"
  end [@@warning "-20"]
(* Java overloaded constructors: an OCaml class has one constructor *)
let jinit_alwaysActionScriptCondition_1 (jself : Obj.t) (node) : unit =
  let self : alwaysActionScriptCondition = Obj.magic jself in
        (* super(...) is the inherit clause *) ();
        let actionNode : Obj.t ref = ref ((Obj.repr (DomSearchHelper.getNode ((AlwaysActionScriptConditionData.get_nAME ()), ((Obj.magic node)#getChildNodes ()))))) in ();
        if ((Obj.repr ((Obj.magic !actionNode))) != (Obj.repr ((Obj.magic 0)))) then begin
            let nodeList : Obj.t ref = ref ((Obj.repr ((Obj.magic (!actionNode))#getChildNodes ()))) in ();
            for index = 0 to ((Obj.magic (!nodeList))#getLength ()) - 1 do
                let childNode : Obj.t ref = ref ((Obj.repr ((Obj.magic (!nodeList))#item (index)))) in ();
                if ((((Obj.magic (!childNode))#getNodeName ())#compareTo ((AlwaysActionScriptConditionData.get_iS_ON ()))) == 0) then begin
                    let booleanString : string ref = ref ((DomNodeHelper.getTextNodeValue_j1 ((Obj.magic !childNode)))) in ();
                    (self#setIsOn ((Obj.obj (java_new "Boolean" (Obj.repr (!booleanString))))))
                end else begin
                    raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr ("Action Script Condition Unknown Node")))
                end
            done
        end else begin
            raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr ("Action Script Condition Node Null")))
        end;
        (self#init ());
  ignore self [@@warning "-26-27-32"]
let () = java_register_constructor "AlwaysActionScriptCondition" (fun arguments -> Obj.repr (new alwaysActionScriptCondition (Obj.obj arguments)))
let new_alwaysActionScriptCondition_1 jarguments =
  let self = new alwaysActionScriptCondition () in
  jinit_alwaysActionScriptCondition_1 (Obj.repr self) jarguments;
  self
let () = java_register_constructor "AlwaysActionScriptCondition:1" (fun arguments -> Obj.repr (new_alwaysActionScriptCondition_1 (Obj.obj arguments)))


