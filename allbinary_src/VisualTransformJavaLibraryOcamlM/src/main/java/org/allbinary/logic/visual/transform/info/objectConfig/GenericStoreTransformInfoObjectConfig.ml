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
(* package org.allbinary.logic.visual.transform.info.objectConfig *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.util.HashMap *)
(* import org.allbinary.business.context.modules.storefront.StoreFrontData *)
(* import org.allbinary.data.tree.dom.document.DomDocumentHelper *)
(* import org.allbinary.data.tree.dom.document.XmlDocumentHelper *)
(* import org.allbinary.logic.StdUtil *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.string.StringMaker *)
(* import org.allbinary.logic.string.StringUtil *)
(* import org.allbinary.logic.string.regex.replace.Replace *)
(* import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface *)
(* import org.allbinary.logic.visual.transform.info.RootTransformInfoData *)
(* import org.allbinary.logic.visual.transform.info.TransformInfoData *)
(* import org.allbinary.logic.visual.transform.info.TransformInfoHttp *)
(* import org.allbinary.logic.visual.transform.info.TransformInfoInterface *)
(* import org.allbinary.logic.visual.transform.template.TransformTemplateFactory *)
(* import org.allbinary.logic.visual.transform.template.TransformTemplateInterface *)
(* import org.allbinary.logic.visual.transform.template.util.TransformTemplateCustomizerUtil *)
(* import org.allbinary.string.CommonSeps *)
(* import org.w3c.dom.Document *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

let jskip_genericStoreTransformInfoObjectConfig : bool ref = ref false
class genericStoreTransformInfoObjectConfig ((abeClientInformation_arg : AbeClientInformationInterface.abeClientInformationInterface), (transformInfoInterface : TransformInfoInterface.transformInfoInterface)) =
  object (self)
    inherit TransformInfoObjectConfig.transformInfoObjectConfig (transformInfoInterface)
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable abeClientInformation : AbeClientInformationInterface.abeClientInformationInterface = (Obj.magic 0)
    method abeClientInformation = abeClientInformation
    method set_abeClientInformation value' = abeClientInformation <- value'
    
    
    
    

    method generate_j1 : 'any1 'return. 'any1 -> 'return = fun (objectConfigDocument) ->
        let objectConfigDocument = Obj.repr objectConfigDocument in
        begin
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
            let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
            ignore ((!stringBuffer)#append ("TransformInfo: "));
            if ((Obj.repr ((self#getTransformInfoInterface ()))) != (Obj.repr ((Obj.magic 0)))) then begin
                ignore ((!stringBuffer)#append (((self#getTransformInfoInterface ())#getName ())))
            end else begin
                ignore ((!stringBuffer)#append ("No Owner!?#@"))
            end;
            ignore ((Obj.magic logUtil)#putF ((java_string_of (Obj.repr (!stringBuffer))), (Obj.magic self), "generate()"))
        end;
        let transformInfoHttpStoreInterface : Obj.t ref = ref ((Obj.repr (Obj.magic (self#getTransformInfoInterface ())))) in ();
        let objectConfigDocumentString : string ref = ref ((XmlDocumentHelper.toString ((Obj.magic objectConfigDocument)))) in ();
        let replaceHashMap : java_hash_map ref = ref (((self#createReplaceHashMap ((Obj.magic !transformInfoHttpStoreInterface), !objectConfigDocumentString)) :> java_hash_map)) in ();
        (Obj.magic ((self#generate_j2 (!objectConfigDocumentString, !replaceHashMap))))
        end [@@warning "-7-20"]
    

    method createReplaceHashMap : 'any1. 'any1 * string -> java_hash_map = fun (transformInfoHttpStoreInterface, (objectConfigDocumentString : string)) ->
        let transformInfoHttpStoreInterface = Obj.repr transformInfoHttpStoreInterface in
        begin
        let storeName : string ref = ref (((Obj.magic transformInfoHttpStoreInterface)#getStoreName ())) in ();
        let hashMap : java_hash_map ref = ref (((self#createHashMap ((Obj.magic transformInfoHttpStoreInterface), objectConfigDocumentString)) :> java_hash_map)) in ();
        let transformInfoObjectConfigData : TransformInfoObjectConfigData.transformInfoObjectConfigData ref = ref (((TransformInfoObjectConfigData.getInstance ()) :> TransformInfoObjectConfigData.transformInfoObjectConfigData)) in ();
        ignore ((!hashMap)#put (((!transformInfoObjectConfigData)#vARKEY ^ (StoreFrontData.getInstance ())#nAME), !storeName));
        let pageName : string ref = ref (((TransformTemplateCustomizerUtil.getInstance ())#getPageNameHack (((self#getTransformInfoInterface ())#getName ()), !storeName))) in ();
        ignore ((!hashMap)#put (((!transformInfoObjectConfigData)#vARKEY ^ (TransformInfoData.getInstance ())#pARTIAL), !pageName));
        (!hashMap :> java_hash_map)
        end [@@warning "-7-20"]
    

    method createHashMap : 'any1. 'any1 * string -> java_hash_map = fun (transformInfoHttpStoreInterface, (objectConfigDocumentString : string)) ->
        let transformInfoHttpStoreInterface = Obj.repr transformInfoHttpStoreInterface in
        begin
        let hashMap : java_hash_map ref = ref ((((Obj.magic (Allbinary_java_null.java_non_null "StdUtil.getInstance" (java_call_static "StdUtil.getInstance" (Obj.repr ()))))#createHashMap ()) :> java_hash_map)) in ();
        let storeName : string ref = ref (((Obj.magic transformInfoHttpStoreInterface)#getStoreName ())) in ();
        let propertiesHashMap : java_hash_map ref = ref ((((Obj.magic transformInfoHttpStoreInterface)#getPropertiesHashMap ()) :> java_hash_map)) in ();
        let templateNameOverride : string ref = ref (((StringUtil.getInstance ())#getNonNull ((Obj.magic ((!propertiesHashMap)#get ((TransformInfoData.getInstance ())#pARTIAL)))))) in ();
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
            ignore ((Obj.magic logUtil)#putF (("TemplateNameOverride: " ^ !templateNameOverride), (Obj.magic self), "generate()"))
        end;
        let templateNameStringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
        ignore ((!templateNameStringBuffer)#append (!storeName));
        ignore ((!templateNameStringBuffer)#append (!templateNameOverride));
        ignore ((!templateNameStringBuffer)#append ((CommonSeps.getInstance ())#sPACE));
        ignore ((!templateNameStringBuffer)#append ((RootTransformInfoData.get_nAME ())));
        let templateNameKey : string ref = ref (((TransformInfoObjectConfigData.getInstance ())#vARKEY ^ (TransformInfoData.getInstance ())#oWNER)) in ();
        if ((java_string_index_of objectConfigDocumentString (Obj.repr (!templateNameKey))) != (- 1)) then begin
            let templateInterface : TransformTemplateInterface.transformTemplateInterface ref = ref ((((Obj.magic (Allbinary_java_null.java_non_null "TransformTemplateFactory.getInstance" (java_call_static "TransformTemplateFactory.getInstance" (Obj.repr ()))))#getInstance (abeClientInformation, (java_string_of (Obj.repr (!templateNameStringBuffer))), ((Obj.magic transformInfoHttpStoreInterface)#getPropertiesHashMap ()), ((Obj.magic transformInfoHttpStoreInterface)#getPageContext ()))) :> TransformTemplateInterface.transformTemplateInterface)) in ();
            let selectedTemplate : string ref = ref (((!templateInterface)#getName ())) in ();
            ignore ((!hashMap)#put (!templateNameKey, !selectedTemplate))
        end;
        (!hashMap :> java_hash_map)
        end [@@warning "-7-20"]
    

    method generate : 'return. string * java_hash_map -> 'return = fun ((objectConfigDocumentString : string), (hashMap : java_hash_map)) ->
        begin
        let replace : Replace.replace ref = ref (((new Replace.replace (hashMap)) :> Replace.replace)) in ();
        let newObjectConfigDocument : Obj.t ref = ref ((Obj.repr (DomDocumentHelper.create_j1_String (((!replace)#all (objectConfigDocumentString)))))) in ();
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
            ignore ((Obj.magic logUtil)#putF (("Final ObjectConfig: " ^ (XmlDocumentHelper.toString ((Obj.magic !newObjectConfigDocument)))), (Obj.magic self), "generate()"))
        end;
        (Obj.magic ((Obj.magic !newObjectConfigDocument)))
        end [@@warning "-7"]

    method generate_j2 : 'return. string * java_hash_map -> 'return = fun ((objectConfigDocumentString : string), (hashMap : java_hash_map)) ->
        begin
        let replace : Replace.replace ref = ref (((new Replace.replace (hashMap)) :> Replace.replace)) in ();
        let newObjectConfigDocument : Obj.t ref = ref ((Obj.repr (DomDocumentHelper.create_j1_String (((!replace)#all (objectConfigDocumentString)))))) in ();
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
            ignore ((Obj.magic logUtil)#putF (("Final ObjectConfig: " ^ (XmlDocumentHelper.toString ((Obj.magic !newObjectConfigDocument)))), (Obj.magic self), "generate()"))
        end;
        (Obj.magic ((Obj.magic !newObjectConfigDocument)))
        end [@@warning "-7"]

    initializer
      begin
        let jskip = !jskip_genericStoreTransformInfoObjectConfig in jskip_genericStoreTransformInfoObjectConfig := false;
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        ();
        if not jskip then begin ();
        (* super(...) is the inherit clause *) ();
        abeClientInformation <- abeClientInformation_arg
        end
      end
    method jvmBinaryClassName () = "org.allbinary.logic.visual.transform.info.objectConfig.GenericStoreTransformInfoObjectConfig"
  end [@@warning "-20"]
(* Java overloaded constructors: an OCaml class has one constructor *)
let jinit_genericStoreTransformInfoObjectConfig_3 (jself : Obj.t) ((abeClientInformation_arg : AbeClientInformationInterface.abeClientInformationInterface), (transformInfoInterface : TransformInfoInterface.transformInfoInterface), document_arg) : unit =
  let self : genericStoreTransformInfoObjectConfig = Obj.magic jself in
        (* super(...) is the inherit clause *) ();
        self#set_abeClientInformation (abeClientInformation_arg);
        ignore (self#setDocument ((self#generate_j1 ((self#toXmlDoc ())))));
  ignore self [@@warning "-26-27-32"]
let jinit_genericStoreTransformInfoObjectConfig_4 (jself : Obj.t) ((abeClientInformation_arg : AbeClientInformationInterface.abeClientInformationInterface), (transformInfoInterface : TransformInfoInterface.transformInfoInterface), (name : string), (type_ : string)) : unit =
  let self : genericStoreTransformInfoObjectConfig = Obj.magic jself in
        (* super(...) is the inherit clause *) ();
        self#set_abeClientInformation (abeClientInformation_arg);
        ignore (self#setDocument ((self#generate_j1 ((self#toXmlDoc ())))));
  ignore self [@@warning "-26-27-32"]
let () = java_register_constructor "GenericStoreTransformInfoObjectConfig" (fun arguments -> Obj.repr (new genericStoreTransformInfoObjectConfig (Obj.obj arguments)))
let new_genericStoreTransformInfoObjectConfig_3 ((abeClientInformation_arg : AbeClientInformationInterface.abeClientInformationInterface), (transformInfoInterface : TransformInfoInterface.transformInfoInterface), document_arg) =
  jskip_genericStoreTransformInfoObjectConfig := true;
  let self = new genericStoreTransformInfoObjectConfig ((Obj.magic abeClientInformation_arg), (Obj.magic transformInfoInterface)) in
        (* super(...) is the inherit clause *) ();
        self#set_abeClientInformation (abeClientInformation_arg);
        ignore (self#setDocument ((self#generate_j1 ((self#toXmlDoc ())))));
  self [@@warning "-26-27"]
let () = java_register_constructor "GenericStoreTransformInfoObjectConfig:3" (fun arguments -> Obj.repr (new_genericStoreTransformInfoObjectConfig_3 (Obj.obj arguments)))
let new_genericStoreTransformInfoObjectConfig_4 ((abeClientInformation_arg : AbeClientInformationInterface.abeClientInformationInterface), (transformInfoInterface : TransformInfoInterface.transformInfoInterface), (name : string), (type_ : string)) =
  jskip_genericStoreTransformInfoObjectConfig := true;
  let self = new genericStoreTransformInfoObjectConfig ((Obj.magic abeClientInformation_arg), (Obj.magic transformInfoInterface)) in
        (* super(...) is the inherit clause *) ();
        self#set_abeClientInformation (abeClientInformation_arg);
        ignore (self#setDocument ((self#generate_j1 ((self#toXmlDoc ())))));
  self [@@warning "-26-27"]
let () = java_register_constructor "GenericStoreTransformInfoObjectConfig:4" (fun arguments -> Obj.repr (new_genericStoreTransformInfoObjectConfig_4 (Obj.obj arguments)))


