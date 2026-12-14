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
(* import org.allbinary.util.BasicArrayList *)
(* import org.allbinary.util.BasicArrayListD *)
(* import org.allbinary.data.tree.dom.DomNodeHelper *)
(* import org.allbinary.data.tree.dom.DomSearchHelper *)
(* import org.allbinary.data.tree.dom.document.DomDocumentHelper *)
(* import org.allbinary.data.tree.dom.document.XmlDocumentHelper *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.io.InputOutputTypeData *)
(* import org.allbinary.logic.io.OutputTypeData *)
(* import org.allbinary.logic.string.StringMaker *)
(* import org.allbinary.logic.visual.transform.info.TransformInfoData *)
(* import org.allbinary.logic.visual.transform.info.TransformInfoDomNode *)
(* import org.allbinary.logic.visual.transform.info.TransformInfoInterface *)
(* import org.allbinary.logic.visual.transform.info.TransformInfosData *)
(* import org.allbinary.logic.visual.transform.template.XslData *)
(* import org.allbinary.string.CommonStrings *)
(* import org.w3c.dom.Attr *)
(* import org.w3c.dom.Document *)
(* import org.w3c.dom.NamedNodeMap *)
(* import org.w3c.dom.Node *)
(* import org.w3c.dom.NodeList *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

let jskip_transformInfoObjectConfig : bool ref = ref false
class transformInfoObjectConfig ((transformInfoInterface : TransformInfoInterface.transformInfoInterface)) =
  object (self)
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable commonStrings : CommonStrings.commonStrings = (Obj.magic 0)
    method commonStrings = commonStrings
    method set_commonStrings value' = commonStrings <- value'
    val mutable ownerTransformInfoInterface : TransformInfoInterface.transformInfoInterface = (Obj.magic 0)
    method ownerTransformInfoInterface = ownerTransformInfoInterface
    method set_ownerTransformInfoInterface value' = ownerTransformInfoInterface <- value'
    val mutable document : Obj.t = Obj.repr 0
    method document : 'r. 'r = Obj.magic document
    method set_document : 'v. 'v -> unit = fun value' -> document <- Obj.repr value'
    val mutable outputTypeName : string = ""
    method outputTypeName = outputTypeName
    method set_outputTypeName value' = outputTypeName <- value'
    
    
    
    

    method createDocument () : unit =
        begin
        document <- Obj.repr ((DomDocumentHelper.create_j0 ()));
        let objectConfigNode : Obj.t ref = ref ((Obj.repr ((Obj.magic document)#createElement ((TransformInfoObjectConfigData.getInstance ())#nAME)))) in ();
        ignore ((Obj.magic document)#appendChild ((Obj.magic !objectConfigNode)))
        end
    

    method getTransformInfoInterface : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic (ownerTransformInfoInterface))
        end
    

    method toXmlDoc : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic document)))
        end
    

    method setDocument : 'any1. 'any1 -> unit = fun (document_arg) ->
        let document_arg = Obj.repr document_arg in
        begin
        document <- Obj.repr ((Obj.magic document_arg))
        end [@@warning "-20"]
    

    method containsView : 'any1. 'any1 -> bool = fun (transformInfoInterface) ->
        let transformInfoInterface = Obj.repr transformInfoInterface in
        try
        begin
        let objectConfigNode : Obj.t ref = ref ((Obj.repr (((Obj.magic document)#getElementsByTagName ((TransformInfoObjectConfigData.getInstance ())#nAME))#item (0)))) in ();
        let viewNodeList : Obj.t ref = ref ((Obj.repr ((Obj.magic (!objectConfigNode))#getChildNodes ()))) in ();
        let numberOfViews : int ref = ref (((Obj.magic (!viewNodeList))#getLength ())) in ();
        for index = 0 to !numberOfViews - 1 do
            let viewNode : Obj.t ref = ref ((Obj.repr ((Obj.magic (!viewNodeList))#item (index)))) in ();
            let viewAttributes : Obj.t ref = ref ((Obj.repr ((Obj.magic (!viewNode))#getAttributes ()))) in ();
            let attrNode : Obj.t ref = ref ((Obj.repr (Obj.magic ((Obj.magic (!viewAttributes))#getNamedItem ((TransformInfoData.getInstance ())#nAME))))) in ();
            if ((String.compare ((Obj.magic transformInfoInterface)#getName ()) (((Obj.magic (!attrNode))#getValue ()))) == 0) then begin
                raise (Java_return (Obj.repr (true)))
            end
        done;
        false
        end
        with Java_return value -> Obj.obj value [@@warning "-20"]
    

    method getTemplateAttributes : 'return. unit -> 'return = fun () ->
        begin
        let componentNode : Obj.t ref = ref ((Obj.repr (((Obj.magic document)#getElementsByTagName ((TransformInfoObjectConfigData.getInstance ())#nAME))#item (0)))) in ();
        (Obj.magic (((Obj.magic (!componentNode))#getAttributes ())))
        end
    

    method getName () : string =
        begin
        let attrNode : Obj.t ref = ref ((Obj.repr (Obj.magic ((self#getTemplateAttributes ())#getNamedItem ((TransformInfoObjectConfigData.getInstance ())#nAME))))) in ();
        ((Obj.magic (!attrNode))#getValue ())
        end
    

    method setName ((name : string)) : unit =
        begin
        let attrNode : Obj.t ref = ref ((Obj.repr (Obj.magic ((self#getTemplateAttributes ())#getNamedItem ((TransformInfoObjectConfigData.getInstance ())#nAME))))) in ();
        ignore ((Obj.magic (!attrNode))#setValue (name))
        end
    

    method getNodeVector : 'return. string -> 'return = fun ((nodeName : string)) ->
        try
        begin
        let componentsNodeList : Obj.t ref = ref ((Obj.repr ((Obj.magic document)#getElementsByTagName (nodeName)))) in ();
        if (((Obj.repr ((Obj.magic !componentsNodeList))) != (Obj.repr ((Obj.magic 0)))) && (((Obj.magic (!componentsNodeList))#getLength ()) > 0)) then begin
            let viewNodeVector : BasicArrayList.basicArrayList ref = ref (((DomSearchHelper.getAllNodes ((TransformInfoData.getInstance ())#nAME, (((Obj.magic (!componentsNodeList))#item (0))#getChildNodes ()))) :> BasicArrayList.basicArrayList)) in ();
            let numberOfViews : int ref = ref (((!viewNodeVector)#size ())) in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
                let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
                ignore ((!stringBuffer)#append ("Number Of "));
                ignore ((!stringBuffer)#append (nodeName));
                ignore ((!stringBuffer)#append (" Nodes: "));
                ignore ((!stringBuffer)#appendint (!numberOfViews));
                ignore ((Obj.magic logUtil)#putF ((java_string_of (Obj.repr (!stringBuffer))), (Obj.magic self), "getNodeVector(nodename)"))
            end;
            raise (Java_return (Obj.repr (!viewNodeVector)))
        end;
        (Obj.magic ((new BasicArrayListD.basicArrayListD ())))
        end
        with Java_return value -> Obj.obj value
    

    method getTransformDomNodes : 'return. string -> 'return = fun ((nodeName : string)) ->
        begin
        let viewVector : BasicArrayList.basicArrayList ref = ref (((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList)) in ();
        let viewNodeVector : BasicArrayList.basicArrayList ref = ref (((self#getNodeVector (nodeName)) :> BasicArrayList.basicArrayList)) in ();
        let size : int ref = ref (((!viewNodeVector)#size ())) in ();
        for index = 0 to !size - 1 do
            let viewNode : Obj.t ref = ref ((Obj.repr (Obj.magic ((!viewNodeVector)#get (index))))) in ();
            ignore ((!viewVector)#add ((Obj.obj (java_new "TransformInfoDomNode:1_Node" (Obj.repr ((Obj.magic !viewNode)))))))
        done;
        (Obj.magic (!viewVector))
        end

    method getTransformDomNodes_j1 : 'return. string -> 'return = fun ((nodeName : string)) ->
        begin
        let viewVector : BasicArrayList.basicArrayList ref = ref (((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList)) in ();
        let viewNodeVector : BasicArrayList.basicArrayList ref = ref (((self#getNodeVector (nodeName)) :> BasicArrayList.basicArrayList)) in ();
        let size : int ref = ref (((!viewNodeVector)#size ())) in ();
        for index = 0 to !size - 1 do
            let viewNode : Obj.t ref = ref ((Obj.repr (Obj.magic ((!viewNodeVector)#get (index))))) in ();
            ignore ((!viewVector)#add ((Obj.obj (java_new "TransformInfoDomNode:1_Node" (Obj.repr ((Obj.magic !viewNode)))))))
        done;
        (Obj.magic (!viewVector))
        end
    

    method getTransforms : 'return. string -> 'return = fun ((nodeName : string)) ->
        begin
        let viewVector : BasicArrayList.basicArrayList ref = ref (((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList)) in ();
        let viewNodeVector : BasicArrayList.basicArrayList ref = ref (((self#getNodeVector (nodeName)) :> BasicArrayList.basicArrayList)) in ();
        let size : int ref = ref (((!viewNodeVector)#size ())) in ();
        for index = 0 to !size - 1 do
            let viewNode : Obj.t ref = ref ((Obj.repr (Obj.magic ((!viewNodeVector)#get (index))))) in ();
            ignore ((!viewVector)#add (((Obj.obj (java_new "TransformInfoDomNode:1_Node" (Obj.repr ((Obj.magic !viewNode)))))#getTransformInfoInterface ())))
        done;
        (Obj.magic (!viewVector))
        end

    method getTransforms_j1 : 'return. string -> 'return = fun ((nodeName : string)) ->
        begin
        let viewVector : BasicArrayList.basicArrayList ref = ref (((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList)) in ();
        let viewNodeVector : BasicArrayList.basicArrayList ref = ref (((self#getNodeVector (nodeName)) :> BasicArrayList.basicArrayList)) in ();
        let size : int ref = ref (((!viewNodeVector)#size ())) in ();
        for index = 0 to !size - 1 do
            let viewNode : Obj.t ref = ref ((Obj.repr (Obj.magic ((!viewNodeVector)#get (index))))) in ();
            ignore ((!viewVector)#add (((Obj.obj (java_new "TransformInfoDomNode:1_Node" (Obj.repr ((Obj.magic !viewNode)))))#getTransformInfoInterface ())))
        done;
        (Obj.magic (!viewVector))
        end
    

    method getTransformsGroup : 'return. string -> 'return = fun ((group : string)) ->
        begin
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
            ignore ((Obj.magic logUtil)#putF (("Started: " ^ group), (Obj.magic self), "getTransformsGroup()"))
        end;
        let viewVector : BasicArrayList.basicArrayList ref = ref (((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList)) in ();
        let gROUP : string ref = ref ((TransformInfosData.getInstance ())#gROUP) in ();
        let componentsNodeList : Obj.t ref = ref ((Obj.repr ((Obj.magic document)#getElementsByTagName (!gROUP)))) in ();
        if (((Obj.repr ((Obj.magic !componentsNodeList))) != (Obj.repr ((Obj.magic 0)))) && (((Obj.magic (!componentsNodeList))#getLength ()) > 0)) then begin
            let componentsNode : Obj.t ref = ref ((Obj.repr ((Obj.magic (!componentsNodeList))#item (0)))) in ();
            let length : int ref = ref (((Obj.magic (!componentsNodeList))#getLength ())) in ();
            (try for index = 0 to !length - 1 do
                let node : Obj.t ref = ref ((Obj.repr ((Obj.magic (!componentsNodeList))#item (index)))) in ();
                let attributes : Obj.t ref = ref ((Obj.repr ((Obj.magic (!node))#getAttributes ()))) in ();
                let attrNode : Obj.t ref = ref ((Obj.repr (Obj.magic ((Obj.magic (!attributes))#getNamedItem (!gROUP))))) in ();
                let value : string ref = ref (((Obj.magic (!attrNode))#getValue ())) in ();
                if ((String.compare (!value) (group)) == 0) then begin
                    componentsNode := Obj.repr ((Obj.magic !node));
                    raise Java_break
                end
            done with Java_break -> ());
            let viewNodeVector : BasicArrayList.basicArrayList ref = ref (((DomSearchHelper.getAllNodes ((TransformInfoData.getInstance ())#nAME, ((Obj.magic (!componentsNode))#getChildNodes ()))) :> BasicArrayList.basicArrayList)) in ();
            let numberOfViews : int ref = ref (((!viewNodeVector)#size ())) in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
                ignore ((Obj.magic logUtil)#putF (("Number Of Nodes: " ^ java_string_of (Obj.repr (!numberOfViews))), (Obj.magic self), "getTransformsGroup()"))
            end;
            let size : int ref = ref (((!viewNodeVector)#size ())) in ();
            for index = 0 to !size - 1 do
                let viewNode : Obj.t ref = ref ((Obj.repr (Obj.magic ((!viewNodeVector)#get (index))))) in ();
                ignore ((!viewVector)#add ((Obj.obj (java_new "TransformInfoDomNode:1_Node" (Obj.repr ((Obj.magic !viewNode)))))))
            done
        end else begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
                if ((Obj.repr ((Obj.magic !componentsNodeList))) == (Obj.repr ((Obj.magic 0)))) then begin
                    ignore ((Obj.magic logUtil)#putF ("Number Of Nodes: NULL", (Obj.magic self), "getTransformsGroup()"))
                end else begin
                    ignore ((Obj.magic logUtil)#putF ("Number Of Nodes: 0", (Obj.magic self), "getTransformsGroup()"))
                end
            end
        end;
        (Obj.magic (!viewVector))
        end
    

    method getTransformDomNodes_j0 : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((self#getTransformDomNodes_j1 ((TransformInfosData.getInstance ())#gROUP))))
        end
    

    method getTransforms_j0 : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((self#getTransforms_j1 ((TransformInfosData.getInstance ())#nAME))))
        end
    

    method getGroupTransforms : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((self#getTransforms_j1 ((TransformInfosData.getInstance ())#gROUP))))
        end
    

    method getParentTransforms : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((self#getTransforms_j1 ((TransformInfoData.getInstance ())#pARENT))))
        end
    

    method getRootNode : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((((Obj.magic document)#getElementsByTagName ((TransformInfoObjectConfigData.getInstance ())#nAME))#item (0))))
        end
    

    method setOutputTypeName ((outputTypeName_arg : string)) : unit =
        begin
        outputTypeName <- outputTypeName_arg
        end
    

    method getOutputTypeName () : string =
        begin
        outputTypeName
        end
    

    method getInputOutputTypeName () : string =
        begin
        let node : Obj.t ref = ref ((Obj.repr (DomSearchHelper.getNode ((InputOutputTypeData.getInstance ())#nAME, ((self#getRootNode ())#getChildNodes ()))))) in ();
        (DomNodeHelper.getTextNodeValue_j1 ((Obj.magic !node)))
        end
    

    method getInputOutputTypeFile () : string =
        begin
        let node : Obj.t ref = ref ((Obj.repr (DomSearchHelper.getNode ((InputOutputTypeData.getInstance ())#fILE, ((self#getRootNode ())#getChildNodes ()))))) in ();
        (DomNodeHelper.getTextNodeValue_j1 ((Obj.magic !node)))
        end
    

    method getImportUriPath () : string =
        begin
        let node : Obj.t ref = ref ((Obj.repr (DomSearchHelper.getNode ((XslData.getInstance ())#rOOT_IMPORT_URI, ((self#getRootNode ())#getChildNodes ()))))) in ();
        (DomNodeHelper.getTextNodeValue_j1 ((Obj.magic !node)))
        end
    

    method toString () : string =
        try
        begin
        (try
            if ((Obj.repr ((Obj.magic document))) != (Obj.repr ((Obj.magic 0)))) then begin
                raise (Java_return (Obj.repr ((XmlDocumentHelper.toString ((Obj.magic document))))))
            end else begin
                raise (Java_return (Obj.repr ((Obj.magic 0))))
            end
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEWERROR)) then begin
                ignore ((Obj.magic logUtil)#putF ("DOM Document error", (Obj.magic self), commonStrings#tOSTRING))
            end;
            (Obj.magic 0)
        end)
        end
        with Java_return value -> Obj.obj value

    initializer
      begin
        let jskip = !jskip_transformInfoObjectConfig in jskip_transformInfoObjectConfig := false;
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        commonStrings <- ((CommonStrings.getInstance ()) :> CommonStrings.commonStrings);
        ();
        if not jskip then begin ();
        ownerTransformInfoInterface <- transformInfoInterface;
        (self#createDocument ());
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
            let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
            ignore ((!stringBuffer)#append ("TransformInfo: "));
            if ((Obj.repr (ownerTransformInfoInterface)) != (Obj.repr ((Obj.magic 0)))) then begin
                ignore ((!stringBuffer)#append ((ownerTransformInfoInterface#getName ())))
            end else begin
                ignore ((!stringBuffer)#append ("No Owner!?#@"))
            end;
            ignore ((!stringBuffer)#append ("\nConstructed with document: "));
            ignore ((!stringBuffer)#append ((java_string_of (Obj.repr self))));
            ignore ((Obj.magic logUtil)#putF ((java_string_of (Obj.repr (!stringBuffer))), (Obj.magic self), "Constructor(TransformInfoInterface)"))
        end
        end
      end
    method jvmBinaryClassName () = "org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfig"
  end [@@warning "-20"]
(* Java overloaded constructors: an OCaml class has one constructor *)
let jinit_transformInfoObjectConfig_2 (jself : Obj.t) ((transformInfoInterface : TransformInfoInterface.transformInfoInterface), document_arg) : unit =
  let self : transformInfoObjectConfig = Obj.magic jself in
        self#set_ownerTransformInfoInterface (transformInfoInterface);
        self#set_document (document_arg);
        let node : Obj.t ref = ref ((Obj.repr (DomSearchHelper.getNodeNoThrow ((OutputTypeData.getInstance ())#nAME, ((self#getRootNode ())#getChildNodes ()))))) in ();
        if ((Obj.repr ((Obj.magic !node))) != (Obj.repr ((Obj.magic 0)))) then begin
            (self#setOutputTypeName ((DomNodeHelper.getTextNodeValue_j1 ((Obj.magic !node)))))
        end;
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
            let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
            ignore ((!stringBuffer)#append ("TransformInfo: "));
            if ((Obj.repr (self#ownerTransformInfoInterface)) != (Obj.repr ((Obj.magic 0)))) then begin
                ignore ((!stringBuffer)#append ((self#ownerTransformInfoInterface#getName ())))
            end else begin
                ignore ((!stringBuffer)#append ("No Owner!?#@"))
            end;
            ignore ((!stringBuffer)#append ("\nConstructed with document: "));
            ignore ((!stringBuffer)#append ((java_string_of (Obj.repr self))));
            ignore ((Obj.magic self#logUtil)#putF ((java_string_of (Obj.repr (!stringBuffer))), (Obj.magic self), "Constructor(TransformInfoInterface, Document)"))
        end;
  ignore self [@@warning "-26-27-32"]
let jinit_transformInfoObjectConfig_3 (jself : Obj.t) ((transformInfoInterface : TransformInfoInterface.transformInfoInterface), (name : string), (_type_ : string)) : unit =
  let self : transformInfoObjectConfig = Obj.magic jself in
        self#set_ownerTransformInfoInterface (transformInfoInterface);
        (self#createDocument ());
        let configNameAttr : Obj.t ref = ref ((Obj.repr ((Obj.magic self#document)#createAttribute ((TransformInfoObjectConfigData.getInstance ())#nAME)))) in ();
        ignore ((Obj.magic (!configNameAttr))#setValue (name));
        let objectConfigNode : Obj.t ref = ref ((Obj.repr (((Obj.magic self#document)#getElementsByTagName ((TransformInfoObjectConfigData.getInstance ())#nAME))#item (0)))) in ();
        ignore ((Obj.magic (!objectConfigNode))#appendChild ((Obj.magic !configNameAttr)));
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
            let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
            ignore ((!stringBuffer)#append ("TransformInfo: "));
            if ((Obj.repr (self#ownerTransformInfoInterface)) != (Obj.repr ((Obj.magic 0)))) then begin
                ignore ((!stringBuffer)#append ((self#ownerTransformInfoInterface#getName ())))
            end else begin
                ignore ((!stringBuffer)#append ("No Owner!?#@"))
            end;
            ignore ((!stringBuffer)#append ("\nConstructed with document: "));
            ignore ((!stringBuffer)#append ((java_string_of (Obj.repr self))));
            ignore ((Obj.magic self#logUtil)#putF ((java_string_of (Obj.repr (!stringBuffer))), (Obj.magic self), "Constructor(TransformInfoInterface, name, type)"))
        end;
  ignore self [@@warning "-26-27-32"]
let () = java_register_constructor "TransformInfoObjectConfig" (fun arguments -> Obj.repr (new transformInfoObjectConfig (Obj.obj arguments)))
let new_transformInfoObjectConfig_2 ((transformInfoInterface : TransformInfoInterface.transformInfoInterface), document_arg) =
  jskip_transformInfoObjectConfig := true;
  let self = new transformInfoObjectConfig ((Obj.magic transformInfoInterface)) in
        self#set_ownerTransformInfoInterface (transformInfoInterface);
        self#set_document (document_arg);
        let node : Obj.t ref = ref ((Obj.repr (DomSearchHelper.getNodeNoThrow ((OutputTypeData.getInstance ())#nAME, ((self#getRootNode ())#getChildNodes ()))))) in ();
        if ((Obj.repr ((Obj.magic !node))) != (Obj.repr ((Obj.magic 0)))) then begin
            (self#setOutputTypeName ((DomNodeHelper.getTextNodeValue_j1 ((Obj.magic !node)))))
        end;
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
            let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
            ignore ((!stringBuffer)#append ("TransformInfo: "));
            if ((Obj.repr (self#ownerTransformInfoInterface)) != (Obj.repr ((Obj.magic 0)))) then begin
                ignore ((!stringBuffer)#append ((self#ownerTransformInfoInterface#getName ())))
            end else begin
                ignore ((!stringBuffer)#append ("No Owner!?#@"))
            end;
            ignore ((!stringBuffer)#append ("\nConstructed with document: "));
            ignore ((!stringBuffer)#append ((java_string_of (Obj.repr self))));
            ignore ((Obj.magic self#logUtil)#putF ((java_string_of (Obj.repr (!stringBuffer))), (Obj.magic self), "Constructor(TransformInfoInterface, Document)"))
        end;
  self [@@warning "-26-27"]
let () = java_register_constructor "TransformInfoObjectConfig:2" (fun arguments -> Obj.repr (new_transformInfoObjectConfig_2 (Obj.obj arguments)))
let new_transformInfoObjectConfig_3 ((transformInfoInterface : TransformInfoInterface.transformInfoInterface), (name : string), (_type_ : string)) =
  jskip_transformInfoObjectConfig := true;
  let self = new transformInfoObjectConfig ((Obj.magic transformInfoInterface)) in
        self#set_ownerTransformInfoInterface (transformInfoInterface);
        (self#createDocument ());
        let configNameAttr : Obj.t ref = ref ((Obj.repr ((Obj.magic self#document)#createAttribute ((TransformInfoObjectConfigData.getInstance ())#nAME)))) in ();
        ignore ((Obj.magic (!configNameAttr))#setValue (name));
        let objectConfigNode : Obj.t ref = ref ((Obj.repr (((Obj.magic self#document)#getElementsByTagName ((TransformInfoObjectConfigData.getInstance ())#nAME))#item (0)))) in ();
        ignore ((Obj.magic (!objectConfigNode))#appendChild ((Obj.magic !configNameAttr)));
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
            let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
            ignore ((!stringBuffer)#append ("TransformInfo: "));
            if ((Obj.repr (self#ownerTransformInfoInterface)) != (Obj.repr ((Obj.magic 0)))) then begin
                ignore ((!stringBuffer)#append ((self#ownerTransformInfoInterface#getName ())))
            end else begin
                ignore ((!stringBuffer)#append ("No Owner!?#@"))
            end;
            ignore ((!stringBuffer)#append ("\nConstructed with document: "));
            ignore ((!stringBuffer)#append ((java_string_of (Obj.repr self))));
            ignore ((Obj.magic self#logUtil)#putF ((java_string_of (Obj.repr (!stringBuffer))), (Obj.magic self), "Constructor(TransformInfoInterface, name, type)"))
        end;
  self [@@warning "-26-27"]
let () = java_register_constructor "TransformInfoObjectConfig:3" (fun arguments -> Obj.repr (new_transformInfoObjectConfig_3 (Obj.obj arguments)))


