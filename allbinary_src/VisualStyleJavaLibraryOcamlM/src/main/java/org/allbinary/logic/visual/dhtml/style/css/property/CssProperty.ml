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
(* package org.allbinary.logic.visual.dhtml.style.css.property *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.util.HashMap *)
(* import org.allbinary.data.tree.dom.DomData *)
(* import org.allbinary.data.tree.dom.DomNodeHelper *)
(* import org.allbinary.data.tree.dom.DomNodeInterface *)
(* import org.allbinary.data.tree.dom.DomSearchHelper *)
(* import org.allbinary.data.tree.dom.ModDomHelper *)
(* import org.allbinary.logic.StdUtil *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.w3c.dom.Document *)
(* import org.w3c.dom.Node *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

let jskip_cssProperty : bool ref = ref false
class cssProperty () =
  object (self)
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable propertyName : string = ""
    method propertyName = propertyName
    method set_propertyName value' = propertyName <- value'
    val mutable cssPropertyValues : CssPropertyValues.cssPropertyValues = (Obj.magic 0)
    method cssPropertyValues = cssPropertyValues
    method set_cssPropertyValues value' = cssPropertyValues <- value'
    
    
    

    method getName () : string =
        begin
        propertyName
        end
    

    method toHashMap () : java_hash_map =
        begin
        let hashMap : java_hash_map ref = ref ((((Obj.magic (Allbinary_java_null.java_non_null "StdUtil.getInstance" (java_call_static "StdUtil.getInstance" (Obj.repr ()))))#createHashMap ()) :> java_hash_map)) in ();
        ignore ((!hashMap)#put ((CssPropertyData.getInstance ())#nAME, propertyName));
        (!hashMap :> java_hash_map)
        end
    

    method toXmlNode : 'any1 'return. 'any1 -> 'return = fun (document) ->
        let document = Obj.repr document in
        begin
        let hashMap : java_hash_map ref = ref (((self#toHashMap ()) :> java_hash_map)) in ();
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
            ignore ((Obj.magic logUtil)#putF (("CssView HashMap: " ^ (java_string_of (Obj.repr (!hashMap)))), (Obj.magic self), "toXmlNode()"))
        end;
        let node : Obj.t ref = ref ((Obj.repr (ModDomHelper.createNameValueNodes_j3_Document_String_String ((Obj.magic document), (CssPropertyData.getInstance ())#nAME, propertyName)))) in ();
        ignore ((Obj.magic (!node))#appendChild ((cssPropertyValues#toXmlNode ((Obj.magic document)))));
        (Obj.magic ((Obj.magic !node)))
        end [@@warning "-20"]

    initializer
      begin
        let jskip = !jskip_cssProperty in jskip_cssProperty := false;
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        ();
        if not jskip then begin ()
        end
      end
    method jvmBinaryClassName () = "org.allbinary.logic.visual.dhtml.style.css.property.CssProperty"
  end [@@warning "-20"]
(* Java overloaded constructors: an OCaml class has one constructor *)
let jinit_cssProperty_1_String (jself : Obj.t) ((name : string)) : unit =
  let self : cssProperty = Obj.magic jself in
        self#set_propertyName (name);
        self#set_cssPropertyValues ((new CssPropertyValues.cssPropertyValues ()));
  ignore self [@@warning "-26-27-32"]
let jinit_cssProperty_1_Node (jself : Obj.t) (node) : unit =
  let self : cssProperty = Obj.magic jself in
        let propertyNode : Obj.t ref = ref ((Obj.repr (DomSearchHelper.getNode ((DomData.get_vALUE ()), ((Obj.magic node)#getChildNodes ()))))) in ();
        self#set_propertyName ((DomNodeHelper.getTextNodeValue_j1 ((Obj.magic !propertyNode))));
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sTYLE)) then begin
            ignore ((Obj.magic self#logUtil)#putF (("Name: " ^ (self#getName ())), (Obj.magic self), "CssProperty()"))
        end;
        let propertyValuesNode : Obj.t ref = ref ((Obj.repr (DomSearchHelper.getNode ((CssPropertyData.getInstance ())#vALUES, ((Obj.magic node)#getChildNodes ()))))) in ();
        self#set_cssPropertyValues ((CssPropertyValues.new_cssPropertyValues_1 ((Obj.magic !propertyValuesNode))));
  ignore self [@@warning "-26-27-32"]
let () = java_register_constructor "CssProperty" (fun arguments -> Obj.repr (new cssProperty (Obj.obj arguments)))
let new_cssProperty_1_String ((name : string)) =
  let self = new cssProperty () in
        self#set_propertyName (name);
        self#set_cssPropertyValues ((new CssPropertyValues.cssPropertyValues ()));
  self [@@warning "-26-27"]
let new_cssProperty_1_Node (node) =
  let self = new cssProperty () in
        let propertyNode : Obj.t ref = ref ((Obj.repr (DomSearchHelper.getNode ((DomData.get_vALUE ()), ((Obj.magic node)#getChildNodes ()))))) in ();
        self#set_propertyName ((DomNodeHelper.getTextNodeValue_j1 ((Obj.magic !propertyNode))));
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sTYLE)) then begin
            ignore ((Obj.magic self#logUtil)#putF (("Name: " ^ (self#getName ())), (Obj.magic self), "CssProperty()"))
        end;
        let propertyValuesNode : Obj.t ref = ref ((Obj.repr (DomSearchHelper.getNode ((CssPropertyData.getInstance ())#vALUES, ((Obj.magic node)#getChildNodes ()))))) in ();
        self#set_cssPropertyValues ((CssPropertyValues.new_cssPropertyValues_1 ((Obj.magic !propertyValuesNode))));
  self [@@warning "-26-27"]


