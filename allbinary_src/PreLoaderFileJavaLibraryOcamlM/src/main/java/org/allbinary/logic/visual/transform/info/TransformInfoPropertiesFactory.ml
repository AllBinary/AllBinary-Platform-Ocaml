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
(* import org.allbinary.string.CommonLabels *)
(* import org.w3c.dom.Attr *)
(* import org.w3c.dom.NamedNodeMap *)
(* import org.w3c.dom.Node *)
(* import org.w3c.dom.NodeList *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "TransformInfoPropertiesFactory.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "TransformInfoPropertiesFactory.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class transformInfoPropertiesFactory () =
  object (self)
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    
    

    method getInstance : 'any1 'return. 'any1 -> 'return = fun (node) ->
        let node = Obj.repr node in
        begin
        let transformInfoChildNodeList : Obj.t ref = ref ((Obj.repr ((Obj.magic node)#getChildNodes ()))) in ();
        let transformInfoData : TransformInfoData.transformInfoData ref = ref (((TransformInfoData.getInstance ()) :> TransformInfoData.transformInfoData)) in ();
        let attributes : Obj.t ref = ref ((Obj.repr ((Obj.magic node)#getAttributes ()))) in ();
        let attrNode : Obj.t ref = ref ((Obj.repr (Obj.magic ((Obj.magic (!attributes))#getNamedItem ((!transformInfoData)#nAME))))) in ();
        let name : string ref = ref (((Obj.magic (!attrNode))#getValue ())) in ();
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
            ignore ((Obj.magic logUtil)#putF ((((CommonLabels.getInstance ())#nEXT ^ " View Name: ") ^ !name), (Obj.magic self), "toTransformInfoPropertiesHashMap()"))
        end;
        let labelNode : Obj.t ref = ref ((Obj.repr (DomSearchHelper.getNodeNoThrow ((!transformInfoData)#lABEL, (Obj.magic !transformInfoChildNodeList))))) in ();
        let label : string ref = ref ((DomNodeHelper.getTextNodesValue ((Obj.magic !labelNode)))) in ();
        if ((Obj.repr (!label)) == (Obj.repr ((Obj.magic 0)))) then begin
            label := !name
        end;
        let descriptionNode : Obj.t ref = ref ((Obj.repr (DomSearchHelper.getNode ((!transformInfoData)#dESCRIPTION, (Obj.magic !transformInfoChildNodeList))))) in ();
        let description : string ref = ref ((DomNodeHelper.getTextNodesValue ((Obj.magic !descriptionNode)))) in ();
        let objectFileNode : Obj.t ref = ref ((Obj.repr (DomSearchHelper.getNode ((!transformInfoData)#oBJECTFILENAME, (Obj.magic !transformInfoChildNodeList))))) in ();
        let objectFileName : string ref = ref ((DomNodeHelper.getTextNodeValue_j1 ((Obj.magic !objectFileNode)))) in ();
        let objectConfigFileNode : Obj.t ref = ref ((Obj.repr (DomSearchHelper.getNode ((!transformInfoData)#oBJECTCONFIGFILENAME, (Obj.magic !transformInfoChildNodeList))))) in ();
        let objectConfigFileName : string ref = ref ((DomNodeHelper.getTextNodeValue_j1 ((Obj.magic !objectConfigFileNode)))) in ();
        let templateFileNode : Obj.t ref = ref ((Obj.repr (DomSearchHelper.getNode ((!transformInfoData)#tEMPLATEFILENAME, (Obj.magic !transformInfoChildNodeList))))) in ();
        let templateFileName : string ref = ref ((DomNodeHelper.getTextNodeValue_j1 ((Obj.magic !templateFileNode)))) in ();
        let transformInfoProperties : TransformInfoProperties.transformInfoProperties ref = ref (((new TransformInfoProperties.transformInfoProperties (!name, !label, !description, !objectFileName, !objectConfigFileName, !templateFileName)) :> TransformInfoProperties.transformInfoProperties)) in ();
        (Obj.magic (!transformInfoProperties))
        end [@@warning "-20"]

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.visual.transform.info.TransformInfoPropertiesFactory"
  end [@@warning "-20"]
let () = java_register_constructor "TransformInfoPropertiesFactory" (fun arguments -> Obj.repr (new transformInfoPropertiesFactory (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "TransformInfoPropertiesFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new transformInfoPropertiesFactory ())))


