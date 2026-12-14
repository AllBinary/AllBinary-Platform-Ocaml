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
(* package org.allbinary.logic.visual.transform.info *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.data.tree.dom.DomNodeHelper *)
(* import org.allbinary.data.tree.dom.DomSearchHelper *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.string.StringMaker *)
(* import org.w3c.dom.Attr *)
(* import org.w3c.dom.NamedNodeMap *)
(* import org.w3c.dom.Node *)
(* import org.w3c.dom.NodeList *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

let jskip_transformInfoDomNode : bool ref = ref false
class transformInfoDomNode () =
  object (self)
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable transformInfoInterface : TransformInfoInterface.transformInfoInterface = (Obj.magic 0)
    method transformInfoInterface = transformInfoInterface
    method set_transformInfoInterface value' = transformInfoInterface <- value'
    val mutable mappedName : string = ""
    method mappedName = mappedName
    method set_mappedName value' = mappedName <- value'
    
    
    
    
    

    method getTransformInfoInterface : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic (transformInfoInterface))
        end
    

    method getMappedName () : string =
        begin
        mappedName
        end
    

    method getReplaceKey () : string =
        begin
        let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
        ignore ((!stringBuffer)#append ("<transform:component name=\""));
        ignore ((!stringBuffer)#append ("body"));
        ignore ((!stringBuffer)#append ("\"/>"));
        let key : string ref = ref ((java_string_of (Obj.repr (!stringBuffer)))) in ();
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
            ignore ((Obj.magic logUtil)#putF (("Component Key: " ^ !key), (Obj.magic self), "getReplaceKey()"))
        end;
        !key
        end

    initializer
      begin
        let jskip = !jskip_transformInfoDomNode in jskip_transformInfoDomNode := false;
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        ();
        if not jskip then begin ()
        end
      end
    method jvmBinaryClassName () = "org.allbinary.logic.visual.transform.info.TransformInfoDomNode"
  end [@@warning "-20"]
(* Java overloaded constructors: an OCaml class has one constructor *)
let jinit_transformInfoDomNode_1_Node (jself : Obj.t) (node) : unit =
  let self : transformInfoDomNode = Obj.magic jself in
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
            ignore ((Obj.magic self#logUtil)#putF (("Constructing TransformInfo From TransformInfoDomNode: " ^ java_string_of (Obj.repr (((Obj.magic node)#getNodeName ())))), (Obj.magic self), "TransformInfoDomNode(Node node)"))
        end;
        let transformInfoData : TransformInfoData.transformInfoData ref = ref (((TransformInfoData.getInstance ()) :> TransformInfoData.transformInfoData)) in ();
        let attributes : Obj.t ref = ref ((Obj.repr ((Obj.magic node)#getAttributes ()))) in ();
        let attrNode : Obj.t ref = ref ((Obj.repr (Obj.magic ((Obj.magic (!attributes))#getNamedItem ((!transformInfoData)#nAME))))) in ();
        let name : string ref = ref (((Obj.magic (!attrNode))#getValue ())) in ();
        let nodeList : Obj.t ref = ref ((Obj.repr ((Obj.magic node)#getChildNodes ()))) in ();
        if (((Obj.magic (!nodeList))#getLength ()) > 1) then begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
                let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
                ignore ((!stringBuffer)#append ("Constructing Complete TransformInfo Node For: "));
                ignore ((!stringBuffer)#append (!name));
                ignore ((!stringBuffer)#append (" with "));
                ignore ((!stringBuffer)#appendint ((java_to_int (Obj.repr (((Obj.magic (!nodeList))#getLength ()))))));
                ignore ((!stringBuffer)#append (" children"));
                ignore ((Obj.magic self#logUtil)#putF ((java_string_of (Obj.repr (!stringBuffer))), (Obj.magic self), "TransformInfoObjectConfigComponent(Node node)"))
            end;
            let objectFileNameNode : Obj.t ref = ref ((Obj.repr (DomSearchHelper.getNode ((!transformInfoData)#oBJECTFILENAME, (Obj.magic !nodeList))))) in ();
            let objectFileName : string ref = ref ((DomNodeHelper.getTextNodeValue_j1 ((Obj.magic !objectFileNameNode)))) in ();
            let objectConfigFileNameNode : Obj.t ref = ref ((Obj.repr (DomSearchHelper.getNode ((!transformInfoData)#oBJECTCONFIGFILENAME, (Obj.magic !nodeList))))) in ();
            let objectConfigFileName : string ref = ref ((DomNodeHelper.getTextNodeValue_j1 ((Obj.magic !objectConfigFileNameNode)))) in ();
            let templateFileNameNode : Obj.t ref = ref ((Obj.repr (DomSearchHelper.getNode ((!transformInfoData)#tEMPLATEFILENAME, (Obj.magic !nodeList))))) in ();
            let templateFileName : string ref = ref ((DomNodeHelper.getTextNodeValue_j1 ((Obj.magic !templateFileNameNode)))) in ();
            let dataFileNameNode : Obj.t ref = ref ((Obj.repr (DomSearchHelper.getNode ((!transformInfoData)#dATAFILENAME, (Obj.magic !nodeList))))) in ();
            let dataFileName : string ref = ref ((DomNodeHelper.getTextNodeValue_j1 ((Obj.magic !dataFileNameNode)))) in ();
            self#set_transformInfoInterface ((Obj.magic (Obj.obj (java_new "TransformInfo:5" (Obj.repr (!name, !objectFileName, !objectConfigFileName, !templateFileName, !dataFileName))))))
        end else begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
                let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
                ignore ((!stringBuffer)#append ("Constructing Partial TransformInfo Node For: "));
                ignore ((!stringBuffer)#append (!name));
                ignore ((!stringBuffer)#append (" with "));
                ignore ((!stringBuffer)#appendint ((java_to_int (Obj.repr (((Obj.magic (!nodeList))#getLength ()))))));
                ignore ((!stringBuffer)#append (" children"));
                ignore ((Obj.magic self#logUtil)#putF ((java_string_of (Obj.repr (!stringBuffer))), (Obj.magic self), "TransformInfoObjectConfigComponent(Node node)"))
            end;
            self#set_transformInfoInterface ((Obj.magic (Obj.obj (java_new "TransformInfo:1" (Obj.repr (!name))))))
        end;
        let templateAttrNode : Obj.t ref = ref ((Obj.repr (Obj.magic ((Obj.magic (!attributes))#getNamedItem ((!transformInfoData)#mAPPED))))) in ();
        if ((Obj.repr ((Obj.magic !templateAttrNode))) != (Obj.repr ((Obj.magic 0)))) then begin
            self#set_mappedName (((Obj.magic (!templateAttrNode))#getValue ()))
        end else begin
            self#set_mappedName (((self#getTransformInfoInterface ())#getName ()))
        end;
  ignore self [@@warning "-26-27-32"]
let jinit_transformInfoDomNode_1_TransformInfoInterface (jself : Obj.t) ((transformInfoInterface_arg : TransformInfoInterface.transformInfoInterface)) : unit =
  let self : transformInfoDomNode = Obj.magic jself in
        self#set_transformInfoInterface (transformInfoInterface_arg);
        self#set_mappedName (((Obj.magic transformInfoInterface_arg)#getName ()));
  ignore self [@@warning "-26-27-32"]
let jinit_transformInfoDomNode_2_TransformInfoInterface_String (jself : Obj.t) ((transformInfoInterface_arg : TransformInfoInterface.transformInfoInterface), (mappedName_arg : string)) : unit =
  let self : transformInfoDomNode = Obj.magic jself in
        self#set_transformInfoInterface (transformInfoInterface_arg);
        self#set_mappedName (mappedName_arg);
  ignore self [@@warning "-26-27-32"]
let jinit_transformInfoDomNode_2_String_String (jself : Obj.t) ((name : string), (mappedName_arg : string)) : unit =
  let self : transformInfoDomNode = Obj.magic jself in
        self#set_transformInfoInterface (((Obj.obj (java_new "TransformInfo:1" (Obj.repr (name)))) :> TransformInfoInterface.transformInfoInterface));
        self#set_mappedName (mappedName_arg);
  ignore self [@@warning "-26-27-32"]
let () = java_register_constructor "TransformInfoDomNode" (fun arguments -> Obj.repr (new transformInfoDomNode (Obj.obj arguments)))
let new_transformInfoDomNode_1_Node (node) =
  let self = new transformInfoDomNode () in
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
            ignore ((Obj.magic self#logUtil)#putF (("Constructing TransformInfo From TransformInfoDomNode: " ^ java_string_of (Obj.repr (((Obj.magic node)#getNodeName ())))), (Obj.magic self), "TransformInfoDomNode(Node node)"))
        end;
        let transformInfoData : TransformInfoData.transformInfoData ref = ref (((TransformInfoData.getInstance ()) :> TransformInfoData.transformInfoData)) in ();
        let attributes : Obj.t ref = ref ((Obj.repr ((Obj.magic node)#getAttributes ()))) in ();
        let attrNode : Obj.t ref = ref ((Obj.repr (Obj.magic ((Obj.magic (!attributes))#getNamedItem ((!transformInfoData)#nAME))))) in ();
        let name : string ref = ref (((Obj.magic (!attrNode))#getValue ())) in ();
        let nodeList : Obj.t ref = ref ((Obj.repr ((Obj.magic node)#getChildNodes ()))) in ();
        if (((Obj.magic (!nodeList))#getLength ()) > 1) then begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
                let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
                ignore ((!stringBuffer)#append ("Constructing Complete TransformInfo Node For: "));
                ignore ((!stringBuffer)#append (!name));
                ignore ((!stringBuffer)#append (" with "));
                ignore ((!stringBuffer)#appendint ((java_to_int (Obj.repr (((Obj.magic (!nodeList))#getLength ()))))));
                ignore ((!stringBuffer)#append (" children"));
                ignore ((Obj.magic self#logUtil)#putF ((java_string_of (Obj.repr (!stringBuffer))), (Obj.magic self), "TransformInfoObjectConfigComponent(Node node)"))
            end;
            let objectFileNameNode : Obj.t ref = ref ((Obj.repr (DomSearchHelper.getNode ((!transformInfoData)#oBJECTFILENAME, (Obj.magic !nodeList))))) in ();
            let objectFileName : string ref = ref ((DomNodeHelper.getTextNodeValue_j1 ((Obj.magic !objectFileNameNode)))) in ();
            let objectConfigFileNameNode : Obj.t ref = ref ((Obj.repr (DomSearchHelper.getNode ((!transformInfoData)#oBJECTCONFIGFILENAME, (Obj.magic !nodeList))))) in ();
            let objectConfigFileName : string ref = ref ((DomNodeHelper.getTextNodeValue_j1 ((Obj.magic !objectConfigFileNameNode)))) in ();
            let templateFileNameNode : Obj.t ref = ref ((Obj.repr (DomSearchHelper.getNode ((!transformInfoData)#tEMPLATEFILENAME, (Obj.magic !nodeList))))) in ();
            let templateFileName : string ref = ref ((DomNodeHelper.getTextNodeValue_j1 ((Obj.magic !templateFileNameNode)))) in ();
            let dataFileNameNode : Obj.t ref = ref ((Obj.repr (DomSearchHelper.getNode ((!transformInfoData)#dATAFILENAME, (Obj.magic !nodeList))))) in ();
            let dataFileName : string ref = ref ((DomNodeHelper.getTextNodeValue_j1 ((Obj.magic !dataFileNameNode)))) in ();
            self#set_transformInfoInterface ((Obj.magic (Obj.obj (java_new "TransformInfo:5" (Obj.repr (!name, !objectFileName, !objectConfigFileName, !templateFileName, !dataFileName))))))
        end else begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
                let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
                ignore ((!stringBuffer)#append ("Constructing Partial TransformInfo Node For: "));
                ignore ((!stringBuffer)#append (!name));
                ignore ((!stringBuffer)#append (" with "));
                ignore ((!stringBuffer)#appendint ((java_to_int (Obj.repr (((Obj.magic (!nodeList))#getLength ()))))));
                ignore ((!stringBuffer)#append (" children"));
                ignore ((Obj.magic self#logUtil)#putF ((java_string_of (Obj.repr (!stringBuffer))), (Obj.magic self), "TransformInfoObjectConfigComponent(Node node)"))
            end;
            self#set_transformInfoInterface ((Obj.magic (Obj.obj (java_new "TransformInfo:1" (Obj.repr (!name))))))
        end;
        let templateAttrNode : Obj.t ref = ref ((Obj.repr (Obj.magic ((Obj.magic (!attributes))#getNamedItem ((!transformInfoData)#mAPPED))))) in ();
        if ((Obj.repr ((Obj.magic !templateAttrNode))) != (Obj.repr ((Obj.magic 0)))) then begin
            self#set_mappedName (((Obj.magic (!templateAttrNode))#getValue ()))
        end else begin
            self#set_mappedName (((self#getTransformInfoInterface ())#getName ()))
        end;
  self [@@warning "-26-27"]
let () = java_register_constructor "TransformInfoDomNode:1_Node" (fun arguments -> Obj.repr (new_transformInfoDomNode_1_Node (Obj.obj arguments)))
let new_transformInfoDomNode_1_TransformInfoInterface ((transformInfoInterface_arg : TransformInfoInterface.transformInfoInterface)) =
  let self = new transformInfoDomNode () in
        self#set_transformInfoInterface (transformInfoInterface_arg);
        self#set_mappedName (((Obj.magic transformInfoInterface_arg)#getName ()));
  self [@@warning "-26-27"]
let () = java_register_constructor "TransformInfoDomNode:1_TransformInfoInterface" (fun arguments -> Obj.repr (new_transformInfoDomNode_1_TransformInfoInterface (Obj.obj arguments)))
let new_transformInfoDomNode_2_TransformInfoInterface_String ((transformInfoInterface_arg : TransformInfoInterface.transformInfoInterface), (mappedName_arg : string)) =
  let self = new transformInfoDomNode () in
        self#set_transformInfoInterface (transformInfoInterface_arg);
        self#set_mappedName (mappedName_arg);
  self [@@warning "-26-27"]
let () = java_register_constructor "TransformInfoDomNode:2_TransformInfoInterface_String" (fun arguments -> Obj.repr (new_transformInfoDomNode_2_TransformInfoInterface_String (Obj.obj arguments)))
let new_transformInfoDomNode_2_String_String ((name : string), (mappedName_arg : string)) =
  let self = new transformInfoDomNode () in
        self#set_transformInfoInterface (((Obj.obj (java_new "TransformInfo:1" (Obj.repr (name)))) :> TransformInfoInterface.transformInfoInterface));
        self#set_mappedName (mappedName_arg);
  self [@@warning "-26-27"]
let () = java_register_constructor "TransformInfoDomNode:2_String_String" (fun arguments -> Obj.repr (new_transformInfoDomNode_2_String_String (Obj.obj arguments)))


