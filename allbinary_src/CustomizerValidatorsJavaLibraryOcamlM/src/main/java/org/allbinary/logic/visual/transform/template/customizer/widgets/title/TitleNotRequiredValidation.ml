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
(* package org.allbinary.logic.visual.transform.template.customizer.widgets.title *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.util.HashMap *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.control.validate.ValidationInterface *)
(* import org.allbinary.logic.string.StringMaker *)
(* import org.allbinary.logic.string.StringValidationUtil *)
(* import org.w3c.dom.Document *)
(* import org.w3c.dom.Node *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

let jskip_titleNotRequiredValidation : bool ref = ref false
class titleNotRequiredValidation () =
  object (self)
    inherit TitleView.titleView ()
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    
    
    
    

    method isValid () : bool =
        begin
        (try
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
                ignore ((Obj.magic logUtil)#putF ((self#commonStrings)#sTART, (Obj.magic self), (self#commonStrings)#iS_VALID))
            end;
            let valid : bool ref = ref (true) in ();
            if (not ((StringValidationUtil.getInstance ())#isValidNotRequired ((self#getTitle ()), 0, (TitleData.getInstance ())#mAXLEN))) then begin
                valid := false
            end;
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
                let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
                ignore ((!stringBuffer)#append ("Title: "));
                ignore ((!stringBuffer)#append ((self#getTitle ())));
                ignore ((!stringBuffer)#append ("End: "));
                ignore ((!stringBuffer)#appendboolean (!valid));
                ignore ((Obj.magic logUtil)#putF ((java_string_of (Obj.repr (!stringBuffer))), (Obj.magic self), (self#commonStrings)#iS_VALID))
            end;
            !valid
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEWERROR)) then begin
                ignore ((Obj.magic logUtil)#put ("Failed to validate form", (Obj.magic self), (self#commonStrings)#iS_VALID, e))
            end;
            false
        end)
        end [@@warning "-7"]
    

    method validationInfo () : string =
        begin
        (try
            let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
            ignore ((!stringBuffer)#append ("Title is not valid."));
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

    initializer
      begin
        let jskip = !jskip_titleNotRequiredValidation in jskip_titleNotRequiredValidation := false;
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        ();
        if not jskip then begin ();
        (* super(...) is the inherit clause *) ()
        end
      end
    method jvmBinaryClassName () = "org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleNotRequiredValidation"
  end [@@warning "-20"]
(* Java overloaded constructors: an OCaml class has one constructor *)
let jinit_titleNotRequiredValidation_1_Node (jself : Obj.t) (node) : unit =
  let self : titleNotRequiredValidation = Obj.magic jself in
  ignore self [@@warning "-26-27-32"]
let jinit_titleNotRequiredValidation_1_HashMap (jself : Obj.t) ((hashMap : java_hash_map)) : unit =
  let self : titleNotRequiredValidation = Obj.magic jself in
  ignore self [@@warning "-26-27-32"]
let () = java_register_constructor "TitleNotRequiredValidation" (fun arguments -> Obj.repr (new titleNotRequiredValidation (Obj.obj arguments)))


