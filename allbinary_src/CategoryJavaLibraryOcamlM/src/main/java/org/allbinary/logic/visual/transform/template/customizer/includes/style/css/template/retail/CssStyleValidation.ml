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
(* package org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.util.HashMap *)
(* import org.allbinary.util.BasicArrayList *)
(* import org.allbinary.util.BasicArrayListD *)
(* import org.allbinary.data.tree.dom.DomNodeInterface *)
(* import org.allbinary.logic.StdUtil *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.control.validate.Validation *)
(* import org.allbinary.logic.control.validate.ValidationInterface *)
(* import org.allbinary.logic.string.StringMaker *)
(* import org.allbinary.logic.visual.dhtml.style.StyleData *)
(* import org.allbinary.logic.visual.dhtml.style.StylesData *)
(* import org.allbinary.logic.visual.dhtml.style.StylesValidationFactory *)
(* import org.w3c.dom.Document *)
(* import org.w3c.dom.Node *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

let jskip_cssStyleValidation : bool ref = ref false
class cssStyleValidation () =
  object (self)
    inherit Validation.validation ()
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable cssStyleElementVector : BasicArrayList.basicArrayList = (Obj.magic 0)
    method cssStyleElementVector = cssStyleElementVector
    method set_cssStyleElementVector value' = cssStyleElementVector <- value'
    
    
    
    

    method isValid () : bool =
        begin
        (try
            let isValid : bool ref = ref (true) in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
                ignore ((Obj.magic logUtil)#putF ((self#commonStrings)#sTART, (Obj.magic self), (self#commonStrings)#iS_VALID))
            end;
            let size : int ref = ref ((cssStyleElementVector#size ())) in ();
            for i = 0 to !size - 1 do
                let styleValidationInterface : ValidationInterface.validationInterface ref = ref (((Obj.magic (cssStyleElementVector#get (i))) :> ValidationInterface.validationInterface)) in ();
                if (not ((!styleValidationInterface)#isValid ())) then begin
                    isValid := false
                end
            done;
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
                ignore ((Obj.magic logUtil)#putF (("End: " ^ java_string_of (Obj.repr (!isValid))), (Obj.magic self), (self#commonStrings)#iS_VALID))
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
        let node : Obj.t ref = ref ((Obj.repr ((Obj.magic document)#createElement ((StylesData.getInstance ())#nAME)))) in ();
        let styleNode : Obj.t ref = ref ((Obj.repr ((Obj.magic document)#createElement ((StyleData.getInstance ())#nAME)))) in ();
        ignore ((Obj.magic (!node))#appendChild ((Obj.magic !styleNode)));
        let size : int ref = ref ((cssStyleElementVector#size ())) in ();
        for i = 0 to !size - 1 do
            let styleDomNodeInterface : DomNodeInterface.domNodeInterface ref = ref (((Obj.magic (cssStyleElementVector#get (i))) :> DomNodeInterface.domNodeInterface)) in ();
            ignore ((Obj.magic (!styleNode))#appendChild (((!styleDomNodeInterface)#toXmlNode ((Obj.magic document)))))
        done;
        (Obj.magic ((Obj.magic !node)))
        end [@@warning "-7-20"]

    initializer
      begin
        let jskip = !jskip_cssStyleValidation in jskip_cssStyleValidation := false;
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        ();
        if not jskip then begin ();
        cssStyleElementVector <- ((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList)
        end
      end
    method jvmBinaryClassName () = "org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail.CssStyleValidation"
  end [@@warning "-20"]
(* Java overloaded constructors: an OCaml class has one constructor *)
let jinit_cssStyleValidation_1_Document (jself : Obj.t) (document) : unit =
  let self : cssStyleValidation = Obj.magic jself in
        self#set_cssStyleElementVector (((StylesValidationFactory.getInstance_j0 ())#getInstance (document)));
  ignore self [@@warning "-26-27-32"]
let jinit_cssStyleValidation_1_HashMap (jself : Obj.t) ((hashMap : java_hash_map)) : unit =
  let self : cssStyleValidation = Obj.magic jself in
        self#set_cssStyleElementVector ((StylesValidationFactory.getInstance_j1 (hashMap)));
  ignore self [@@warning "-26-27-32"]
let () = java_register_constructor "CssStyleValidation" (fun arguments -> Obj.repr (new cssStyleValidation (Obj.obj arguments)))
let new_cssStyleValidation_1_Document (document) =
  let self = new cssStyleValidation () in
        self#set_cssStyleElementVector (((StylesValidationFactory.getInstance_j0 ())#getInstance (document)));
  self [@@warning "-26-27"]
let new_cssStyleValidation_1_HashMap ((hashMap : java_hash_map)) =
  let self = new cssStyleValidation () in
        self#set_cssStyleElementVector ((StylesValidationFactory.getInstance_j1 (hashMap)));
  self [@@warning "-26-27"]


