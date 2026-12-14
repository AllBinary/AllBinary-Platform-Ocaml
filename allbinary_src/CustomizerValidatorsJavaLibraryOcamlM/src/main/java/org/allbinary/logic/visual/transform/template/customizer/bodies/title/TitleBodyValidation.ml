(*

  AllBinary Open License Version 1
  Copyright (c) 2011 AllBinary
  
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 leIIgal agreement.
  
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
  
  Created By: Travis Berthelot
   
*)
(* Generated Code Do Not Modify *)
(* package org.allbinary.logic.visual.transform.template.customizer.bodies.title *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.util.HashMap *)
(* import org.allbinary.data.tree.dom.DomData *)
(* import org.allbinary.data.tree.dom.DomNodeHelper *)
(* import org.allbinary.data.tree.dom.DomNodeInterface *)
(* import org.allbinary.data.tree.dom.DomSearchHelper *)
(* import org.allbinary.data.tree.dom.ModDomHelper *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.communication.sql.AbSqlData *)
(* import org.allbinary.logic.control.validate.Validation *)
(* import org.allbinary.logic.string.StringMaker *)
(* import org.allbinary.logic.string.StringUtil *)
(* import org.allbinary.logic.string.StringValidationUtil *)
(* import org.allbinary.logic.visual.transform.template.customizer.bodies.BodyData *)
(* import org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleData *)
(* import org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleNotRequiredValidation *)
(* import org.w3c.dom.Document *)
(* import org.w3c.dom.Node *)
(* import org.w3c.dom.NodeList *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

let jskip_titleBodyValidation : bool ref = ref false
class titleBodyValidation () =
  object (self)
    inherit Validation.validation ()
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable body : string = ""
    method body = body
    method set_body value' = body <- value'
    val mutable titleValidation : TitleNotRequiredValidation.titleNotRequiredValidation = (Obj.magic 0)
    method titleValidation = titleValidation
    method set_titleValidation value' = titleValidation <- value'
    
    
    
    

    method getFormData ((hashMap : java_hash_map)) : unit =
        begin
        body <- (Obj.magic (hashMap#get ((BodyData.getInstance ())#nAME)));
        titleValidation <- (TitleNotRequiredValidation.new_titleNotRequiredValidation_1_HashMap (hashMap))
        end [@@warning "-7"]
    

    method isValid () : bool =
        begin
        (try
            let isValid : bool ref = ref (true) in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
                ignore ((Obj.magic logUtil)#putF ("TitleBodyValidation", (Obj.magic self), (self#commonStrings)#iS_VALID))
            end;
            if (not ((StringValidationUtil.getInstance ())#isValidNotRequired (body, (BodyData.getInstance ())#mIN, (AbSqlData.get_mAXBLOB ())))) then begin
                isValid := false
            end;
            if (not (titleValidation#isValid ())) then begin
                isValid := false
            end;
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
                ignore ((Obj.magic logUtil)#putF (("TitleBodyValidation: " ^ java_string_of (Obj.repr (!isValid))), (Obj.magic self), (self#commonStrings)#iS_VALID))
            end;
            !isValid
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLTAGSERROR)) then begin
                ignore ((Obj.magic logUtil)#put ("Failed to validate form", (Obj.magic self), (self#commonStrings)#iS_VALID, e))
            end;
            false
        end)
        end [@@warning "-7"]
    

    method validationInfo () : string =
        begin
        (try
            let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
            begin
                ignore ((!stringBuffer)#append ("Error: Data submitted is < "));
                ignore ((!stringBuffer)#appendint ((BodyData.getInstance ())#mIN));
                ignore ((!stringBuffer)#append (" or > "));
                ignore ((!stringBuffer)#appendint ((AbSqlData.get_mAXBLOB ())))
            end;
            (java_string_of (Obj.repr (!stringBuffer)))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEWERROR)) then begin
                ignore ((Obj.magic logUtil)#put ("Failed to generate validation error info", (Obj.magic self), "validationInfo()", e))
            end;
            "Error Validating Form"
        end)
        end [@@warning "-7"]
    

    method toValidationInfoDoc : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic 0)))
        end [@@warning "-7"]
    

    method toValidationInfoNode : 'any1 'return. 'any1 -> 'return = fun (_document) ->
        begin
        (Obj.magic ((Obj.magic 0)))
        end [@@warning "-7-20"]
    

    method toXmlNode : 'any1 'return. 'any1 -> 'return = fun (document) ->
        let document = Obj.repr document in
        begin
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
            ignore ((Obj.magic logUtil)#putF (("Title Body: " ^ body), (Obj.magic self), "toXmlNode(document)"))
        end;
        let node : Obj.t ref = ref ((Obj.repr (ModDomHelper.createNameValueNodes_j3_Document_String_String ((Obj.magic document), (BodyData.getInstance ())#nAME, body)))) in ();
        ignore ((Obj.magic (!node))#appendChild ((titleValidation#toXmlNode ((Obj.magic document)))));
        (Obj.magic ((Obj.magic !node)))
        end [@@warning "-7-20"]

    initializer
      begin
        let jskip = !jskip_titleBodyValidation in jskip_titleBodyValidation := false;
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        ();
        if not jskip then begin ();
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
            ignore ((Obj.magic logUtil)#putF ((self#commonStrings)#sTART, (Obj.magic self), (self#commonStrings)#cONSTRUCTOR))
        end;
        let stringUtil : StringUtil.stringUtil ref = ref (((StringUtil.getInstance ()) :> StringUtil.stringUtil)) in ();
        body <- (!stringUtil)#eMPTY_STRING;
        titleValidation <- (new TitleNotRequiredValidation.titleNotRequiredValidation ())
        end
      end
    method jvmBinaryClassName () = "org.allbinary.logic.visual.transform.template.customizer.bodies.title.TitleBodyValidation"
  end [@@warning "-20"]
(* Java overloaded constructors: an OCaml class has one constructor *)
let jinit_titleBodyValidation_1_Document (jself : Obj.t) (document) : unit =
  let self : titleBodyValidation = Obj.magic jself in
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
            ignore ((Obj.magic self#logUtil)#putF ((self#commonStrings)#cONSTRUCTOR, (Obj.magic self), "Constructor(document)"))
        end;
        let nodeList : Obj.t ref = ref ((Obj.repr ((Obj.magic document)#getElementsByTagName ((BodyData.getInstance ())#nAME)))) in ();
        for index = 0 to ((Obj.magic (!nodeList))#getLength ()) - 1 do
            let aBodyNode : Obj.t ref = ref ((Obj.repr ((Obj.magic (!nodeList))#item (index)))) in ();
            let aBodyValueNode : Obj.t ref = ref ((Obj.repr (DomSearchHelper.getNode ((DomData.get_vALUE ()), ((Obj.magic (!aBodyNode))#getChildNodes ()))))) in ();
            self#set_body ((DomNodeHelper.getTextNodeValue_j1 ((Obj.magic !aBodyValueNode))));
            let titleNode : Obj.t ref = ref ((Obj.repr (DomSearchHelper.getNode ((TitleData.getInstance ())#nAME, ((Obj.magic (!aBodyNode))#getChildNodes ()))))) in ();
            self#set_titleValidation ((TitleNotRequiredValidation.new_titleNotRequiredValidation_1_Node ((Obj.magic !titleNode))));
            if (index > 1) then begin
                if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
                    ignore ((Obj.magic self#logUtil)#putF ("To Many Body Nodes", (Obj.magic self), (self#commonStrings)#cONSTRUCTOR))
                end
            end
        done;
  ignore self [@@warning "-26-27-32"]
let jinit_titleBodyValidation_1_HashMap (jself : Obj.t) ((hashMap : java_hash_map)) : unit =
  let self : titleBodyValidation = Obj.magic jself in
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
            ignore ((Obj.magic self#logUtil)#putF ((self#commonStrings)#sTART, (Obj.magic self), "Constructor(hashmap)"))
        end;
        (self#getFormData (hashMap));
  ignore self [@@warning "-26-27-32"]
let () = java_register_constructor "TitleBodyValidation" (fun arguments -> Obj.repr (new titleBodyValidation (Obj.obj arguments)))
let new_titleBodyValidation_1_Document (document) =
  let self = new titleBodyValidation () in
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
            ignore ((Obj.magic self#logUtil)#putF ((self#commonStrings)#cONSTRUCTOR, (Obj.magic self), "Constructor(document)"))
        end;
        let nodeList : Obj.t ref = ref ((Obj.repr ((Obj.magic document)#getElementsByTagName ((BodyData.getInstance ())#nAME)))) in ();
        for index = 0 to ((Obj.magic (!nodeList))#getLength ()) - 1 do
            let aBodyNode : Obj.t ref = ref ((Obj.repr ((Obj.magic (!nodeList))#item (index)))) in ();
            let aBodyValueNode : Obj.t ref = ref ((Obj.repr (DomSearchHelper.getNode ((DomData.get_vALUE ()), ((Obj.magic (!aBodyNode))#getChildNodes ()))))) in ();
            self#set_body ((DomNodeHelper.getTextNodeValue_j1 ((Obj.magic !aBodyValueNode))));
            let titleNode : Obj.t ref = ref ((Obj.repr (DomSearchHelper.getNode ((TitleData.getInstance ())#nAME, ((Obj.magic (!aBodyNode))#getChildNodes ()))))) in ();
            self#set_titleValidation ((TitleNotRequiredValidation.new_titleNotRequiredValidation_1_Node ((Obj.magic !titleNode))));
            if (index > 1) then begin
                if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
                    ignore ((Obj.magic self#logUtil)#putF ("To Many Body Nodes", (Obj.magic self), (self#commonStrings)#cONSTRUCTOR))
                end
            end
        done;
  self [@@warning "-26-27"]
let new_titleBodyValidation_1_HashMap ((hashMap : java_hash_map)) =
  let self = new titleBodyValidation () in
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
            ignore ((Obj.magic self#logUtil)#putF ((self#commonStrings)#sTART, (Obj.magic self), "Constructor(hashmap)"))
        end;
        (self#getFormData (hashMap));
  self [@@warning "-26-27"]


