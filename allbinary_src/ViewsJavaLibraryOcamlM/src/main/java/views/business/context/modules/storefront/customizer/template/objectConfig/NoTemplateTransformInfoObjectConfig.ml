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
(* package views.business.context.modules.storefront.customizer.template.objectConfig *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.util.HashMap *)
(* import org.allbinary.business.context.modules.storefront.StoreFrontData *)
(* import org.allbinary.data.tree.dom.document.DomDocumentHelper *)
(* import org.allbinary.data.tree.dom.document.XmlDocumentHelper *)
(* import org.allbinary.logic.StdUtil *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.string.regex.replace.Replace *)
(* import org.allbinary.logic.visual.transform.info.TransformInfoData *)
(* import org.allbinary.logic.visual.transform.info.TransformInfoInterface *)
(* import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfig *)
(* import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigData *)
(* import org.allbinary.logic.visual.transform.template.util.TransformTemplateCustomizerUtil *)
(* import org.w3c.dom.Document *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

let jskip_noTemplateTransformInfoObjectConfig : bool ref = ref false
class noTemplateTransformInfoObjectConfig ((transformInfoInterface : TransformInfoInterface.transformInfoInterface)) =
  object (self)
    inherit TransformInfoObjectConfig.transformInfoObjectConfig (transformInfoInterface)
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    
    
    
    

    method generate : 'any1 'return. 'any1 -> 'return = fun (objectConfigDocument) ->
        let objectConfigDocument = Obj.repr objectConfigDocument in
        begin
        let docString : string ref = ref ((XmlDocumentHelper.toString ((Obj.magic objectConfigDocument)))) in ();
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
            ignore ((Obj.magic logUtil)#putF (("Initial ObjectConfig: " ^ !docString), (Obj.magic self), "generate()"))
        end;
        let storeName : string ref = ref (((self#getTransformInfoInterface ())#getStoreName ())) in ();
        let viewName : string ref = ref (((self#getTransformInfoInterface ())#getName ())) in ();
        let hashMap : java_hash_map ref = ref ((((Obj.magic (Allbinary_java_null.java_non_null "StdUtil.getInstance" (java_call_static "StdUtil.getInstance" (Obj.repr ()))))#createHashMap ()) :> java_hash_map)) in ();
        let vARKEY : string ref = ref ((TransformInfoObjectConfigData.getInstance ())#vARKEY) in ();
        ignore ((!hashMap)#put ((!vARKEY ^ (StoreFrontData.getInstance ())#nAME), !storeName));
        ignore ((!hashMap)#put ((!vARKEY ^ (TransformInfoData.getInstance ())#oWNER), !viewName));
        let pageName : string ref = ref (((TransformTemplateCustomizerUtil.getInstance ())#getPageNameHack (((self#getTransformInfoInterface ())#getName ()), ((self#getTransformInfoInterface ())#getStoreName ())))) in ();
        ignore ((!hashMap)#put ((!vARKEY ^ (TransformInfoData.getInstance ())#pARTIAL), !pageName));
        let replace : Replace.replace ref = ref (((new Replace.replace (!hashMap)) :> Replace.replace)) in ();
        let newObjectConfigDocument : Obj.t ref = ref ((Obj.repr (DomDocumentHelper.create_j1_String (((!replace)#all (!docString)))))) in ();
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
            ignore ((Obj.magic logUtil)#putF (("Final ObjectConfig: " ^ (XmlDocumentHelper.toString ((Obj.magic !newObjectConfigDocument)))), (Obj.magic self), "generate()"))
        end;
        (Obj.magic ((Obj.magic !newObjectConfigDocument)))
        end [@@warning "-7-20"]

    initializer
      begin
        let jskip = !jskip_noTemplateTransformInfoObjectConfig in jskip_noTemplateTransformInfoObjectConfig := false;
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        ();
        if not jskip then begin ();
        (* super(...) is the inherit clause *) ()
        end
      end
    method jvmBinaryClassName () = "views.business.context.modules.storefront.customizer.template.objectConfig.NoTemplateTransformInfoObjectConfig"
  end [@@warning "-20"]
(* Java overloaded constructors: an OCaml class has one constructor *)
let jinit_noTemplateTransformInfoObjectConfig_2 (jself : Obj.t) ((transformInfoInterface : TransformInfoInterface.transformInfoInterface), document_arg) : unit =
  let self : noTemplateTransformInfoObjectConfig = Obj.magic jself in
        (* super(...) is the inherit clause *) ();
        ignore (self#setDocument ((self#generate ((self#toXmlDoc ())))));
  ignore self [@@warning "-26-27-32"]
let jinit_noTemplateTransformInfoObjectConfig_3 (jself : Obj.t) ((transformInfoInterface : TransformInfoInterface.transformInfoInterface), (name : string), (type_ : string)) : unit =
  let self : noTemplateTransformInfoObjectConfig = Obj.magic jself in
        (* super(...) is the inherit clause *) ();
        ignore (self#setDocument ((self#generate ((self#toXmlDoc ())))));
  ignore self [@@warning "-26-27-32"]
let () = java_register_constructor "NoTemplateTransformInfoObjectConfig" (fun arguments -> Obj.repr (new noTemplateTransformInfoObjectConfig (Obj.obj arguments)))
let new_noTemplateTransformInfoObjectConfig_2 ((transformInfoInterface : TransformInfoInterface.transformInfoInterface), document_arg) =
  jskip_noTemplateTransformInfoObjectConfig := true;
  let self = new noTemplateTransformInfoObjectConfig ((Obj.magic transformInfoInterface)) in
        (* super(...) is the inherit clause *) ();
        ignore (self#setDocument ((self#generate ((self#toXmlDoc ())))));
  self [@@warning "-26-27"]
let () = java_register_constructor "NoTemplateTransformInfoObjectConfig:2" (fun arguments -> Obj.repr (new_noTemplateTransformInfoObjectConfig_2 (Obj.obj arguments)))
let new_noTemplateTransformInfoObjectConfig_3 ((transformInfoInterface : TransformInfoInterface.transformInfoInterface), (name : string), (type_ : string)) =
  jskip_noTemplateTransformInfoObjectConfig := true;
  let self = new noTemplateTransformInfoObjectConfig ((Obj.magic transformInfoInterface)) in
        (* super(...) is the inherit clause *) ();
        ignore (self#setDocument ((self#generate ((self#toXmlDoc ())))));
  self [@@warning "-26-27"]
let () = java_register_constructor "NoTemplateTransformInfoObjectConfig:3" (fun arguments -> Obj.repr (new_noTemplateTransformInfoObjectConfig_3 (Obj.obj arguments)))


