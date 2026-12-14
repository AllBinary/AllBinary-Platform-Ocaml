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
(* package org.allbinary.logic.visual.transform.template.customizer.hedges.heading *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.util.HashMap *)
(* import org.allbinary.data.tree.dom.DomNodeInterface *)
(* import org.allbinary.data.tree.dom.DomSearchHelper *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.control.validate.Validation *)
(* import org.allbinary.logic.string.StringMaker *)
(* import org.allbinary.logic.visual.transform.template.customizer.widgets.logo.LogoData *)
(* import org.allbinary.logic.visual.transform.template.customizer.widgets.logo.LogoValidation *)
(* import org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleData *)
(* import org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleValidation *)
(* import org.w3c.dom.Document *)
(* import org.w3c.dom.Node *)
(* import org.w3c.dom.NodeList *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

let jskip_headingValidation : bool ref = ref false
class headingValidation () =
  object (self)
    inherit Validation.validation ()
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable title : TitleValidation.titleValidation = (Obj.magic 0)
    method title = title
    method set_title value' = title <- value'
    val mutable logo : LogoValidation.logoValidation = (Obj.magic 0)
    method logo = logo
    method set_logo value' = logo <- value'
    
    
    
    

    method getFormData ((hashMap : java_hash_map)) : unit =
        begin
        title <- (TitleValidation.new_titleValidation_1_HashMap (hashMap));
        logo <- (LogoValidation.new_logoValidation_1_HashMap (hashMap))
        end [@@warning "-7"]
    

    method isValid () : bool =
        begin
        (try
            let valid : bool ref = ref (true) in ();
            let titleValid : bool ref = ref (true) in ();
            let logoValid : bool ref = ref (true) in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
                ignore ((Obj.magic logUtil)#putF ((self#commonStrings)#sTART, (Obj.magic self), (self#commonStrings)#iS_VALID))
            end;
            if (not (title#isValid ())) then begin
                titleValid := false
            end;
            if (not (logo#isValid ())) then begin
                logoValid := false
            end else begin
                ignore (logo#processLogoFile ())
            end;
            if ((not (!titleValid)) && (not (!logoValid))) then begin
                valid := false
            end;
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
                ignore ((Obj.magic logUtil)#putF (("HeadingValidation: " ^ java_string_of (Obj.repr (!valid))), (Obj.magic self), (self#commonStrings)#iS_VALID))
            end;
            !valid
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
            let valid : bool ref = ref (true) in ();
            let titleValid : bool ref = ref (true) in ();
            let logoValid : bool ref = ref (true) in ();
            let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
            if (not (title#isValid ())) then begin
                titleValid := false
            end;
            if (not (logo#isValid ())) then begin
                logoValid := false
            end;
            if ((not (!titleValid)) && (not (!logoValid))) then begin
                valid := false
            end;
            if (not (!valid)) then begin
                ignore ((!stringBuffer)#append ("Include a title and/or logo for the header."))
            end;
            (java_string_of (Obj.repr (!stringBuffer)))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLTAGSERROR)) then begin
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
        let node : Obj.t ref = ref ((Obj.repr ((Obj.magic document)#createElement ((HeadingData.get_nAME ()))))) in ();
        ignore ((Obj.magic (!node))#appendChild ((logo#toXmlNode ((Obj.magic document)))));
        ignore ((Obj.magic (!node))#appendChild ((title#toXmlNode ((Obj.magic document)))));
        (Obj.magic ((Obj.magic !node)))
        end [@@warning "-7-20"]

    initializer
      begin
        let jskip = !jskip_headingValidation in jskip_headingValidation := false;
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        ();
        if not jskip then begin ();
        title <- (new TitleValidation.titleValidation ());
        logo <- (new LogoValidation.logoValidation ())
        end
      end
    method jvmBinaryClassName () = "org.allbinary.logic.visual.transform.template.customizer.hedges.heading.HeadingValidation"
  end [@@warning "-20"]
(* Java overloaded constructors: an OCaml class has one constructor *)
let jinit_headingValidation_1_Document (jself : Obj.t) (document) : unit =
  let self : headingValidation = Obj.magic jself in
        let headingNodeList : Obj.t ref = ref ((Obj.repr ((Obj.magic document)#getElementsByTagName ((HeadingData.get_nAME ()))))) in ();
        let titleNode : Obj.t ref = ref ((Obj.repr (DomSearchHelper.getNode ((TitleData.getInstance ())#nAME, (((Obj.magic (!headingNodeList))#item (0))#getChildNodes ()))))) in ();
        let logoNode : Obj.t ref = ref ((Obj.repr (DomSearchHelper.getNode ((LogoData.getInstance ())#nAME, (((Obj.magic (!headingNodeList))#item (0))#getChildNodes ()))))) in ();
        self#set_title ((TitleValidation.new_titleValidation_1_Node ((Obj.magic !titleNode))));
        self#set_logo ((LogoValidation.new_logoValidation_1_Node ((Obj.magic !logoNode))));
  ignore self [@@warning "-26-27-32"]
let jinit_headingValidation_1_HashMap (jself : Obj.t) ((hashMap : java_hash_map)) : unit =
  let self : headingValidation = Obj.magic jself in
        (self#getFormData (hashMap));
  ignore self [@@warning "-26-27-32"]
let () = java_register_constructor "HeadingValidation" (fun arguments -> Obj.repr (new headingValidation (Obj.obj arguments)))
let new_headingValidation_1_Document (document) =
  let self = new headingValidation () in
        let headingNodeList : Obj.t ref = ref ((Obj.repr ((Obj.magic document)#getElementsByTagName ((HeadingData.get_nAME ()))))) in ();
        let titleNode : Obj.t ref = ref ((Obj.repr (DomSearchHelper.getNode ((TitleData.getInstance ())#nAME, (((Obj.magic (!headingNodeList))#item (0))#getChildNodes ()))))) in ();
        let logoNode : Obj.t ref = ref ((Obj.repr (DomSearchHelper.getNode ((LogoData.getInstance ())#nAME, (((Obj.magic (!headingNodeList))#item (0))#getChildNodes ()))))) in ();
        self#set_title ((TitleValidation.new_titleValidation_1_Node ((Obj.magic !titleNode))));
        self#set_logo ((LogoValidation.new_logoValidation_1_Node ((Obj.magic !logoNode))));
  self [@@warning "-26-27"]
let new_headingValidation_1_HashMap ((hashMap : java_hash_map)) =
  let self = new headingValidation () in
        (self#getFormData (hashMap));
  self [@@warning "-26-27"]


