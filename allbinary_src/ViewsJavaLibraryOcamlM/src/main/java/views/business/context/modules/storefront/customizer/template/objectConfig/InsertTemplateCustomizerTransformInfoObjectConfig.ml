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
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.visual.transform.info.TransformInfoDomNodeView *)
(* import org.allbinary.logic.visual.transform.info.TransformInfoInterface *)
(* import org.allbinary.logic.visual.transform.info.TransformInfosData *)
(* import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigData *)
(* import org.w3c.dom.Document *)
(* import org.w3c.dom.Node *)
(* import org.w3c.dom.NodeList *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

let jskip_insertTemplateCustomizerTransformInfoObjectConfig : bool ref = ref false
class insertTemplateCustomizerTransformInfoObjectConfig ((transformInfoInterface : TransformInfoInterface.transformInfoInterface)) =
  object (self)
    inherit NoTemplateTransformInfoObjectConfig.noTemplateTransformInfoObjectConfig (transformInfoInterface)
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    
    
    
    

    method set ((aParentViewName : string)) : unit =
        begin
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
            ignore ((Obj.magic logUtil)#putF (("Setting: " ^ aParentViewName), (Obj.magic self), "set()"))
        end;
        let document : Obj.t ref = ref ((Obj.repr (self#toXmlDoc ()))) in ();
        let parentComponentsNodeList : Obj.t ref = ref ((Obj.repr ((Obj.magic (!document))#getElementsByTagName ((TransformInfosData.getInstance ())#nAME)))) in ();
        if (((Obj.repr ((Obj.magic !parentComponentsNodeList))) != (Obj.repr ((Obj.magic 0)))) && (((Obj.magic (!parentComponentsNodeList))#getLength ()) > 0)) then begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
                ignore ((Obj.magic logUtil)#putF ("Replacing", (Obj.magic self), "set()"))
            end;
            let componentNode : Obj.t ref = ref ((Obj.repr ((((Obj.magic (!parentComponentsNodeList))#item (0))#getChildNodes ())#item (0)))) in ();
            if ((Obj.repr ((Obj.magic !componentNode))) != (Obj.repr ((Obj.magic 0)))) then begin
                ignore ((Obj.magic (!document))#removeChild ((Obj.magic !componentNode)))
            end;
            ignore (((Obj.magic (!parentComponentsNodeList))#item (0))#appendChild (((TransformInfoDomNodeView.new_transformInfoDomNodeView_1_String (aParentViewName))#toXmlNode ((Obj.magic !document)))))
        end else begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
                ignore ((Obj.magic logUtil)#putF ("Setting", (Obj.magic self), "set()"))
            end;
            let objectConfigNode : Obj.t ref = ref ((Obj.repr (((Obj.magic (!document))#getElementsByTagName ((TransformInfoObjectConfigData.getInstance ())#nAME))#item (0)))) in ();
            let parentComponentsNode : Obj.t ref = ref ((Obj.repr ((Obj.magic (!document))#createElement ((TransformInfosData.getInstance ())#nAME)))) in ();
            ignore ((Obj.magic (!objectConfigNode))#appendChild ((Obj.magic !parentComponentsNode)));
            let transformInfoDomNodeView : TransformInfoDomNodeView.transformInfoDomNodeView ref = ref (((TransformInfoDomNodeView.new_transformInfoDomNodeView_1_String (aParentViewName)) :> TransformInfoDomNodeView.transformInfoDomNodeView)) in ();
            ignore ((Obj.magic (!parentComponentsNode))#appendChild (((!transformInfoDomNodeView)#toXmlNode ((Obj.magic !document)))))
        end
        end [@@warning "-7"]

    initializer
      begin
        let jskip = !jskip_insertTemplateCustomizerTransformInfoObjectConfig in jskip_insertTemplateCustomizerTransformInfoObjectConfig := false;
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        ();
        if not jskip then begin ();
        (* super(...) is the inherit clause *) ()
        end
      end
    method jvmBinaryClassName () = "views.business.context.modules.storefront.customizer.template.objectConfig.InsertTemplateCustomizerTransformInfoObjectConfig"
  end [@@warning "-20"]
(* Java overloaded constructors: an OCaml class has one constructor *)
let jinit_insertTemplateCustomizerTransformInfoObjectConfig_2 (jself : Obj.t) ((transformInfoInterface : TransformInfoInterface.transformInfoInterface), document_arg) : unit =
  let self : insertTemplateCustomizerTransformInfoObjectConfig = Obj.magic jself in
        (* super(...) is the inherit clause *) ();
        ignore (self#setDocument ((self#generate ((self#toXmlDoc ())))));
  ignore self [@@warning "-26-27-32"]
let jinit_insertTemplateCustomizerTransformInfoObjectConfig_3 (jself : Obj.t) ((transformInfoInterface : TransformInfoInterface.transformInfoInterface), (name : string), (type_ : string)) : unit =
  let self : insertTemplateCustomizerTransformInfoObjectConfig = Obj.magic jself in
        (* super(...) is the inherit clause *) ();
        ignore (self#setDocument ((self#generate ((self#toXmlDoc ())))));
  ignore self [@@warning "-26-27-32"]
let () = java_register_constructor "InsertTemplateCustomizerTransformInfoObjectConfig" (fun arguments -> Obj.repr (new insertTemplateCustomizerTransformInfoObjectConfig (Obj.obj arguments)))
let new_insertTemplateCustomizerTransformInfoObjectConfig_2 ((transformInfoInterface : TransformInfoInterface.transformInfoInterface), document_arg) =
  jskip_insertTemplateCustomizerTransformInfoObjectConfig := true;
  let self = new insertTemplateCustomizerTransformInfoObjectConfig ((Obj.magic transformInfoInterface)) in
        (* super(...) is the inherit clause *) ();
        ignore (self#setDocument ((self#generate ((self#toXmlDoc ())))));
  self [@@warning "-26-27"]
let () = java_register_constructor "InsertTemplateCustomizerTransformInfoObjectConfig:2" (fun arguments -> Obj.repr (new_insertTemplateCustomizerTransformInfoObjectConfig_2 (Obj.obj arguments)))
let new_insertTemplateCustomizerTransformInfoObjectConfig_3 ((transformInfoInterface : TransformInfoInterface.transformInfoInterface), (name : string), (type_ : string)) =
  jskip_insertTemplateCustomizerTransformInfoObjectConfig := true;
  let self = new insertTemplateCustomizerTransformInfoObjectConfig ((Obj.magic transformInfoInterface)) in
        (* super(...) is the inherit clause *) ();
        ignore (self#setDocument ((self#generate ((self#toXmlDoc ())))));
  self [@@warning "-26-27"]
let () = java_register_constructor "InsertTemplateCustomizerTransformInfoObjectConfig:3" (fun arguments -> Obj.repr (new_insertTemplateCustomizerTransformInfoObjectConfig_3 (Obj.obj arguments)))


