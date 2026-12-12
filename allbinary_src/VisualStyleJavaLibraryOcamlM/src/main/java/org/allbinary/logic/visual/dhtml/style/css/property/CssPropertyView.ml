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
(* import org.allbinary.data.tree.dom.DomNodeInterface *)
(* import org.allbinary.string.CommonStrings *)
(* import org.w3c.dom.Document *)
(* import org.w3c.dom.Node *)

let jskip_cssPropertyView : bool ref = ref false
class cssPropertyView () =
  object
    val mutable commonStrings : CommonStrings.commonStrings = (Obj.magic 0)
    method commonStrings = commonStrings
    method set_commonStrings value' = commonStrings <- value'
    val mutable cssProperty : CssProperty.cssProperty = (Obj.magic 0)
    method cssProperty = cssProperty
    method set_cssProperty value' = cssProperty <- value'
    
    
    
    

    method getProperty : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic (cssProperty))
        end
    

    method toXmlNode : 'any1 'return. 'any1 -> 'return = fun (document) ->
        let document = Obj.repr document in
        begin
        (Obj.magic ((cssProperty#toXmlNode ((Obj.magic document)))))
        end [@@warning "-20"]

    initializer
      begin
        let jskip = !jskip_cssPropertyView in jskip_cssPropertyView := false;
        commonStrings <- ((CommonStrings.getInstance ()) :> CommonStrings.commonStrings);
        ();
        if not jskip then begin ()
        end
      end
    method jvmBinaryClassName () = "org.allbinary.logic.visual.dhtml.style.css.property.CssPropertyView"
  end
(* Java overloaded constructors: an OCaml class has one constructor *)
let jinit_cssPropertyView_1_String (jself : Obj.t) ((name : string)) : unit =
  let self : cssPropertyView = Obj.magic jself in
        self#set_cssProperty ((CssProperty.new_cssProperty_1_String (name)));
  ignore self [@@warning "-26-27-32"]
let jinit_cssPropertyView_1_Node (jself : Obj.t) (node) : unit =
  let self : cssPropertyView = Obj.magic jself in
        self#set_cssProperty ((CssProperty.new_cssProperty_1_Node (node)));
  ignore self [@@warning "-26-27-32"]
let jinit_cssPropertyView_1_CssProperty (jself : Obj.t) ((cssProperty_arg : CssProperty.cssProperty)) : unit =
  let self : cssPropertyView = Obj.magic jself in
        self#set_cssProperty (cssProperty_arg);
  ignore self [@@warning "-26-27-32"]
let () = java_register_constructor "CssPropertyView" (fun arguments -> Obj.repr (new cssPropertyView (Obj.obj arguments)))
let new_cssPropertyView_1_String ((name : string)) =
  let self = new cssPropertyView () in
        self#set_cssProperty ((CssProperty.new_cssProperty_1_String (name)));
  self [@@warning "-26-27"]
let new_cssPropertyView_1_Node (node) =
  let self = new cssPropertyView () in
        self#set_cssProperty ((CssProperty.new_cssProperty_1_Node (node)));
  self [@@warning "-26-27"]
let new_cssPropertyView_1_CssProperty ((cssProperty_arg : CssProperty.cssProperty)) =
  let self = new cssPropertyView () in
        self#set_cssProperty (cssProperty_arg);
  self [@@warning "-26-27"]


