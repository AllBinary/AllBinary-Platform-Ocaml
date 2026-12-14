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
(* package views.compound.objectConfig *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.io.ByteArrayInputStream *)
(* import java.io.InputStream *)
(* import org.allbinary.util.BasicArrayList *)
(* import org.allbinary.util.BasicArrayListD *)
(* import org.allbinary.data.tree.dom.document.DocumentToNode *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.string.StringMaker *)
(* import org.allbinary.logic.string.StringUtil *)
(* import org.allbinary.logic.string.regex.replace.Replace *)
(* import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface *)
(* import org.allbinary.logic.visual.transform.TransformFactory *)
(* import org.allbinary.logic.visual.transform.TransformInterface *)
(* import org.allbinary.logic.visual.transform.info.RootTransformInfoData *)
(* import org.allbinary.logic.visual.transform.info.TransformInfoData *)
(* import org.allbinary.logic.visual.transform.info.TransformInfoDomNode *)
(* import org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface *)
(* import org.allbinary.logic.visual.transform.info.TransformInfoInterface *)
(* import org.allbinary.logic.visual.transform.info.objectConfig.GenericStoreTransformInfoObjectConfig *)
(* import org.allbinary.string.CommonSeps *)
(* import org.w3c.dom.Document *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

let jskip_compoundContextTransformInfoObjectConfig : bool ref = ref false
class compoundContextTransformInfoObjectConfig ((abeClientInformation_arg : AbeClientInformationInterface.abeClientInformationInterface), (transformInfoInterface : TransformInfoInterface.transformInfoInterface)) =
  object (self)
    inherit GenericStoreTransformInfoObjectConfig.genericStoreTransformInfoObjectConfig (abeClientInformation_arg, transformInfoInterface)
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    
    
    
    

    method get () : string =
        begin
        let storeName : string ref = ref (((self#getTransformInfoInterface ())#getStoreName ())) in ();
        let httpTransformInfoInterface : TransformInfoHttpInterface.transformInfoHttpInterface ref = ref (((Obj.magic (self#getTransformInfoInterface ())) :> TransformInfoHttpInterface.transformInfoHttpInterface)) in ();
        let templateNameOverride : string ref = ref (((StringUtil.getInstance ())#getNonNull ((Obj.magic (((!httpTransformInfoInterface)#getPropertiesHashMap ())#get ((TransformInfoData.getInstance ())#pARTIAL)))))) in ();
        let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
        ignore ((!stringBuffer)#append (!storeName));
        ignore ((!stringBuffer)#append (!templateNameOverride));
        ignore ((!stringBuffer)#append ((CommonSeps.getInstance ())#sPACE));
        ignore ((!stringBuffer)#append ((RootTransformInfoData.get_nAME ())));
        let rootComponentInterface : TransformInterface.transformInterface ref = ref ((((TransformFactory.getInstance ())#getInstance (abeClientInformation, (java_string_of (Obj.repr (!stringBuffer))), (self#getTransformInfoInterface ()))) :> TransformInterface.transformInterface)) in ();
        let viewVector : BasicArrayList.basicArrayList ref = ref (((self#getTransformDomNodes_j0 ()) :> BasicArrayList.basicArrayList)) in ();
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
            ignore ((Obj.magic logUtil)#putF (("Root View Called with: " ^ java_string_of (Obj.repr (((!viewVector)#size ())))), (Obj.magic self), "get(transformInfoInterface)"))
        end;
        let rootView : string ref = ref (((!rootComponentInterface)#view ())) in ();
        let startXMLHeader : string ref = ref ("<xsl:text disable-output-escaping=\"yes\" ><![CDATA[") in ();
        let endXMLHeader : string ref = ref ("]]></xsl:text>") in ();
        let size : int ref = ref (((!viewVector)#size ())) in ();
        for index = 0 to !size - 1 do
            let objectConfigTransformInfoDomNode : TransformInfoDomNode.transformInfoDomNode ref = ref (((Obj.magic ((!viewVector)#get (index))) :> TransformInfoDomNode.transformInfoDomNode)) in ();
            let templateKey : string ref = ref (((!objectConfigTransformInfoDomNode)#getReplaceKey ())) in ();
            let componentInterface : TransformInterface.transformInterface ref = ref ((((TransformFactory.getInstance ())#getInstance (abeClientInformation, (((!objectConfigTransformInfoDomNode)#getTransformInfoInterface ())#getName ()), (self#getTransformInfoInterface ()))) :> TransformInterface.transformInterface)) in ();
            let replacementViewString : string ref = ref (((!componentInterface)#view ())) in ();
            replacementViewString := (DocumentToNode.convertDocumentToNodeString (!replacementViewString));
            ignore ((!stringBuffer)#delete (0, ((!stringBuffer)#length ())));
            ignore ((!stringBuffer)#append (!startXMLHeader));
            ignore ((!stringBuffer)#append (!replacementViewString));
            ignore ((!stringBuffer)#append (!endXMLHeader));
            let templateValue : string ref = ref ((java_string_of (Obj.repr (!stringBuffer)))) in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
                ignore ((!stringBuffer)#delete (0, ((!stringBuffer)#length ())));
                ignore ((!stringBuffer)#append ("Replacing: "));
                ignore ((!stringBuffer)#append (!templateKey));
                ignore ((!stringBuffer)#append (" with "));
                ignore ((!stringBuffer)#append (!templateValue));
                ignore ((Obj.magic logUtil)#putF ((java_string_of (Obj.repr (!stringBuffer))), (Obj.magic self), "get()"))
            end;
            let replace : Replace.replace ref = ref (((Replace.new_replace_2_String_String (Obj.magic (!templateKey, !templateValue))) :> Replace.replace)) in ();
            rootView := ((!replace)#all (!rootView))
        done;
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
            ignore ((Obj.magic logUtil)#putF (("End: Result of a compound view: " ^ !rootView), (Obj.magic self), "get()"))
        end;
        !rootView
        end [@@warning "-7"]
    

    method createInputStream : 'return. unit -> 'return = fun () ->
        begin
        let completeTemplateViewBytes : int array ref = ref ((java_string_get_bytes (self#get ()))) in ();
        let bais : java_byte_array_input_stream ref = ref (((new java_byte_array_input_stream (!completeTemplateViewBytes)) :> java_byte_array_input_stream)) in ();
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
            ignore ((Obj.magic logUtil)#putF (("Template: " ^ (Obj.obj (java_new "String" (Obj.repr (!completeTemplateViewBytes))))), (Obj.magic self), "createInputStream()"))
        end;
        (Obj.magic (!bais))
        end [@@warning "-7"]

    initializer
      begin
        let jskip = !jskip_compoundContextTransformInfoObjectConfig in jskip_compoundContextTransformInfoObjectConfig := false;
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        ();
        if not jskip then begin ();
        (* super(...) is the inherit clause *) ()
        end
      end
    method jvmBinaryClassName () = "views.compound.objectConfig.CompoundContextTransformInfoObjectConfig"
  end [@@warning "-20"]
(* Java overloaded constructors: an OCaml class has one constructor *)
let jinit_compoundContextTransformInfoObjectConfig_3 (jself : Obj.t) ((abeClientInformation_arg : AbeClientInformationInterface.abeClientInformationInterface), (transformInfoInterface : TransformInfoInterface.transformInfoInterface), document_arg) : unit =
  let self : compoundContextTransformInfoObjectConfig = Obj.magic jself in
        (* super(...) is the inherit clause *) ();
        ignore (self#setDocument ((self#generate_j1 ((self#toXmlDoc ())))));
  ignore self [@@warning "-26-27-32"]
let jinit_compoundContextTransformInfoObjectConfig_4 (jself : Obj.t) ((abeClientInformation_arg : AbeClientInformationInterface.abeClientInformationInterface), (transformInfoInterface : TransformInfoInterface.transformInfoInterface), (name : string), (type_ : string)) : unit =
  let self : compoundContextTransformInfoObjectConfig = Obj.magic jself in
        (* super(...) is the inherit clause *) ();
        ignore (self#setDocument ((self#generate_j1 ((self#toXmlDoc ())))));
  ignore self [@@warning "-26-27-32"]
let () = java_register_constructor "CompoundContextTransformInfoObjectConfig" (fun arguments -> Obj.repr (new compoundContextTransformInfoObjectConfig (Obj.obj arguments)))
let new_compoundContextTransformInfoObjectConfig_3 ((abeClientInformation_arg : AbeClientInformationInterface.abeClientInformationInterface), (transformInfoInterface : TransformInfoInterface.transformInfoInterface), document_arg) =
  jskip_compoundContextTransformInfoObjectConfig := true;
  let self = new compoundContextTransformInfoObjectConfig ((Obj.magic abeClientInformation_arg), (Obj.magic transformInfoInterface)) in
        (* super(...) is the inherit clause *) ();
        ignore (self#setDocument ((self#generate_j1 ((self#toXmlDoc ())))));
  self [@@warning "-26-27"]
let () = java_register_constructor "CompoundContextTransformInfoObjectConfig:3" (fun arguments -> Obj.repr (new_compoundContextTransformInfoObjectConfig_3 (Obj.obj arguments)))
let new_compoundContextTransformInfoObjectConfig_4 ((abeClientInformation_arg : AbeClientInformationInterface.abeClientInformationInterface), (transformInfoInterface : TransformInfoInterface.transformInfoInterface), (name : string), (type_ : string)) =
  jskip_compoundContextTransformInfoObjectConfig := true;
  let self = new compoundContextTransformInfoObjectConfig ((Obj.magic abeClientInformation_arg), (Obj.magic transformInfoInterface)) in
        (* super(...) is the inherit clause *) ();
        ignore (self#setDocument ((self#generate_j1 ((self#toXmlDoc ())))));
  self [@@warning "-26-27"]
let () = java_register_constructor "CompoundContextTransformInfoObjectConfig:4" (fun arguments -> Obj.repr (new_compoundContextTransformInfoObjectConfig_4 (Obj.obj arguments)))


