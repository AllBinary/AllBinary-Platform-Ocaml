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
(* package org.allbinary.input.automation.actions.script.condition.processors.input *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.awt *)
(* import java.awt.event.InputEvent *)
(* import java.util.HashMap *)
(* import org.allbinary.data.tree.dom.DomNodeHelper *)
(* import org.allbinary.data.tree.dom.DomSearchHelper *)
(* import org.allbinary.data.tree.dom.ModDomHelper *)
(* import org.allbinary.logic.StdUtil *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.java.bool.BooleanFactory *)
(* import org.allbinary.logic.string.StringMaker *)
(* import org.w3c.dom.Document *)
(* import org.w3c.dom.Node *)
(* import org.w3c.dom.NodeList *)

let nAME : string = "Mouse"
let get_nAME () = nAME
let () = java_register_static "MouseActionScriptInput.get_nAME" (fun _ -> Obj.repr (get_nAME ()))
let jskip_mouseActionScriptInput : bool ref = ref false
class mouseActionScriptInput () =
  object (self)
    inherit BasicProfileActionScriptInput.basicProfileActionScriptInput (nAME) as super
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable point : Obj.t = Obj.repr 0
    method point : 'r. 'r = Obj.magic point
    method set_point : 'v. 'v -> unit = fun value' -> point <- Obj.repr value'
    val mutable buttons : int = 0
    method buttons = buttons
    method set_buttons value' = buttons <- value'
    val mutable mouseActionScriptInputJPanel : Obj.t = Obj.repr 0
    method mouseActionScriptInputJPanel : 'r. 'r = Obj.magic mouseActionScriptInputJPanel
    method set_mouseActionScriptInputJPanel : 'v. 'v -> unit = fun value' -> mouseActionScriptInputJPanel <- Obj.repr value'
    
    
    

    method setPoint : 'any1. 'any1 -> unit = fun (point_arg) ->
        let point_arg = Obj.repr point_arg in
        begin
        point <- Obj.repr ((Obj.magic point_arg))
        end [@@warning "-7-20"]
    

    method getPoint : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic point)))
        end [@@warning "-7"]
    

    method getButtonClicks () : int =
        begin
        buttons
        end [@@warning "-7"]
    

    method setButtonClicks ((buttons_arg : int)) : unit =
        begin
        buttons <- buttons_arg
        end [@@warning "-7"]
    

    method showDialog () : unit =
        begin
        ignore (((Obj.magic mouseActionScriptInputJPanel)#getMouseActionJDialog ())#setVisible (true))
        end [@@warning "-7"]
    

    method toHashMap () : java_hash_map =
        begin
        let hashMap : java_hash_map ref = ref ((((Obj.magic (Allbinary_java_null.java_non_null "StdUtil.getInstance" (java_call_static "StdUtil.getInstance" (Obj.repr ()))))#createHashMap ()) :> java_hash_map)) in ();
        ignore ((!hashMap)#put ((MouseActionScriptInputData.get_bUTTONS ()), (string_of_int ((self#getButtonClicks ())))));
        ignore ((Obj.magic logUtil)#putF (("HashMap: " ^ (java_string_of (Obj.repr (!hashMap)))), (Obj.magic self), "toHashMap()"));
        (!hashMap :> java_hash_map)
        end [@@warning "-7"]
    

    method toXmlNode : 'any1 'return. 'any1 -> 'return = fun (document) ->
        let document = Obj.repr document in
        begin
        let node : Obj.t ref = ref ((Obj.repr (super#toXmlNode ((Obj.magic document))))) in ();
        let mouseNode : Obj.t ref = ref ((Obj.repr (ModDomHelper.createNodeWithValueNodes_j3_Document_String_HashMap ((Obj.magic document), (MouseActionScriptInputData.get_nAME ()), (self#toHashMap ()))))) in ();
        ignore ((Obj.magic (!node))#appendChild ((Obj.magic !mouseNode)));
        let hashMap : java_hash_map ref = ref ((((Obj.magic (Allbinary_java_null.java_non_null "StdUtil.getInstance" (java_call_static "StdUtil.getInstance" (Obj.repr ()))))#createHashMap ()) :> java_hash_map)) in ();
        ignore ((!hashMap)#put ((MouseActionScriptInputData.get_mOVE_X ()), (string_of_int ((self#getPoint ())#x))));
        ignore ((!hashMap)#put ((MouseActionScriptInputData.get_mOVE_Y ()), (string_of_int ((self#getPoint ())#y))));
        ignore ((Obj.magic (!mouseNode))#appendChild ((ModDomHelper.createNodeWithValueNodes_j3_Document_String_HashMap ((Obj.magic document), (MouseActionScriptInputData.get_mOVE ()), !hashMap))));
        (Obj.magic ((Obj.magic !node)))
        end [@@warning "-7-20"]
    

    method process ((_frame : int)) : unit =
        begin
        ignore (MouseInputAutomationProcessor.process ((Obj.magic self)))
        end [@@warning "-7"]
    

    method log () : unit =
        begin
        let buttonStringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
        ignore ((!buttonStringBuffer)#append ("1: "));
        let booleanFactory : BooleanFactory.booleanFactory ref = ref (((BooleanFactory.getInstance ()) :> BooleanFactory.booleanFactory)) in ();
        if ((((self#getButtonClicks ()) land (InputEvent.get_bUTTON1_MASK ()))) <> 0) then begin
            ignore ((!buttonStringBuffer)#append ((!booleanFactory)#tRUE_STRING))
        end else begin
            ignore ((!buttonStringBuffer)#append ((!booleanFactory)#fALSE_STRING))
        end;
        ignore ((!buttonStringBuffer)#append (" 2: "));
        if ((((self#getButtonClicks ()) land (InputEvent.get_bUTTON2_MASK ()))) <> 0) then begin
            ignore ((!buttonStringBuffer)#append ((!booleanFactory)#tRUE_STRING))
        end else begin
            ignore ((!buttonStringBuffer)#append ((!booleanFactory)#fALSE_STRING))
        end;
        ignore ((!buttonStringBuffer)#append (" 3: "));
        if ((((self#getButtonClicks ()) land (InputEvent.get_bUTTON3_MASK ()))) <> 0) then begin
            ignore ((!buttonStringBuffer)#append ((!booleanFactory)#tRUE_STRING))
        end else begin
            ignore ((!buttonStringBuffer)#append ((!booleanFactory)#fALSE_STRING))
        end;
        ignore ((Obj.magic logUtil)#putF (((((("Input Type: " ^ ((self#getInputRobotInterface ())#getName ())) ^ " Point: ") ^ java_string_of (Obj.repr ((self#getPoint ())))) ^ " Buttons Clicked: ") ^ (java_string_of (Obj.repr (!buttonStringBuffer)))), (Obj.magic self), "log"))
        end [@@warning "-7"]

    initializer
      begin
        let jskip = !jskip_mouseActionScriptInput in jskip_mouseActionScriptInput := false;
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        ();
        if not jskip then begin ();
        (* super(...) is the inherit clause *) ();
        point <- Obj.repr ((new Point.point ()));
        ignore (self#setAllowsChildren (false));
        mouseActionScriptInputJPanel <- Obj.repr ((new MouseActionScriptInputJPanel.mouseActionScriptInputJPanel ((Obj.magic self))))
        end
      end
    method jvmBinaryClassName () = "org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInput"
  end [@@warning "-20"]
(* Java overloaded constructors: an OCaml class has one constructor *)
let jinit_mouseActionScriptInput_1 (jself : Obj.t) (node) : unit =
  let self : mouseActionScriptInput = Obj.magic jself in
        (* super(...) is the inherit clause *) ();
        ignore ((Obj.magic self#logUtil)#putF ((self#commonStrings)#sTART, (Obj.magic self), (self#commonStrings)#cONSTRUCTOR));
        self#set_point ((new Point.point ()));
        let actionNode : Obj.t ref = ref ((Obj.repr (DomSearchHelper.getNode ((MouseActionScriptInputData.get_nAME ()), ((Obj.magic node)#getChildNodes ()))))) in ();
        if ((Obj.repr ((Obj.magic !actionNode))) != (Obj.repr ((Obj.magic 0)))) then begin
            let nodeList : Obj.t ref = ref ((Obj.repr ((Obj.magic (!actionNode))#getChildNodes ()))) in ();
            for index = 0 to ((Obj.magic (!nodeList))#getLength ()) - 1 do
                let childNode : Obj.t ref = ref ((Obj.repr ((Obj.magic (!nodeList))#item (index)))) in ();
                if ((((Obj.magic (!childNode))#getNodeName ())#compareTo ((MouseActionScriptInputData.get_bUTTONS ()))) == 0) then begin
                    let buttons_arg : string ref = ref ((DomNodeHelper.getTextNodeValue_j1 ((Obj.magic !childNode)))) in ();
                    (self#setButtonClicks ((java_int_value (Obj.repr (int_of_string (Stdlib.String.trim (!buttons_arg)))))))
                end else if ((((Obj.magic (!childNode))#getNodeName ())#compareTo ((MouseActionScriptInputData.get_mOVE ()))) == 0) then begin
                    let mouseXNode : Obj.t ref = ref ((Obj.repr (DomSearchHelper.getNode ((MouseActionScriptInputData.get_mOVE_X ()), ((Obj.magic (!childNode))#getChildNodes ()))))) in ();
                    let mouseXString : string ref = ref ((DomNodeHelper.getTextNodeValue_j1 ((Obj.magic !mouseXNode)))) in ();
                    let mouseXInteger : int ref = ref ((int_of_string (Stdlib.String.trim (!mouseXString)))) in ();
                    let mouseYNode : Obj.t ref = ref ((Obj.repr (DomSearchHelper.getNode ((MouseActionScriptInputData.get_mOVE_Y ()), ((Obj.magic (!childNode))#getChildNodes ()))))) in ();
                    let mouseYString : string ref = ref ((DomNodeHelper.getTextNodeValue_j1 ((Obj.magic !mouseYNode)))) in ();
                    let mouseYInteger : int ref = ref ((int_of_string (Stdlib.String.trim (!mouseYString)))) in ();
                    let newPoint : Obj.t ref = ref ((Obj.repr (new Point.point ((!mouseXInteger), (!mouseYInteger))))) in ();
                    (self#setPoint ((Obj.magic !newPoint)))
                end else begin
                    raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr ("Action Script Input Unknown Node")))
                end
            done
        end else begin
            raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr ("Action Script Input Node Null")))
        end;
        ignore (self#setAllowsChildren (false));
        self#set_mouseActionScriptInputJPanel ((new MouseActionScriptInputJPanel.mouseActionScriptInputJPanel ((Obj.magic self))));
  ignore self [@@warning "-26-27-32"]
let () = java_register_constructor "MouseActionScriptInput" (fun arguments -> Obj.repr (new mouseActionScriptInput (Obj.obj arguments)))
let new_mouseActionScriptInput_1 jarguments =
  let self = new mouseActionScriptInput () in
  jinit_mouseActionScriptInput_1 (Obj.repr self) jarguments;
  self
let () = java_register_constructor "MouseActionScriptInput:1" (fun arguments -> Obj.repr (new_mouseActionScriptInput_1 (Obj.obj arguments)))


