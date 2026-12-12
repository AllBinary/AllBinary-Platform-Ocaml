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
(* import org.allbinary.data.tree.dom.DomNodeInterface *)
(* import org.w3c.dom.Attr *)
(* import org.w3c.dom.Document *)
(* import org.w3c.dom.NamedNodeMap *)
(* import org.w3c.dom.Node *)

let jskip_transformInfoDomNodeView : bool ref = ref false
class transformInfoDomNodeView ((transformInfoInterface_arg : TransformInfoInterface.transformInfoInterface)) =
  object (self)
    inherit TransformInfoDomNode.transformInfoDomNode (transformInfoInterface_arg)
    
    
    
    
    

    method toXmlNode : 'any1 'return. 'any1 -> 'return = fun (document) ->
        let document = Obj.repr document in
        begin
        let transformInfoData : TransformInfoData.transformInfoData ref = ref (((TransformInfoData.getInstance ()) :> TransformInfoData.transformInfoData)) in ();
        let subViewNode : Obj.t ref = ref ((Obj.repr ((Obj.magic document)#createElement ((!transformInfoData)#nAME)))) in ();
        let viewNameAttr : Obj.t ref = ref ((Obj.repr ((Obj.magic document)#createAttribute ((!transformInfoData)#nAME)))) in ();
        ignore ((Obj.magic (!viewNameAttr))#setValue (((self#getTransformInfoInterface ())#getName ())));
        let componentNodeAttributes : Obj.t ref = ref ((Obj.repr ((Obj.magic (!subViewNode))#getAttributes ()))) in ();
        ignore ((Obj.magic (!componentNodeAttributes))#setNamedItem ((Obj.magic !viewNameAttr)));
        if ((Obj.repr ((self#getMappedName ()))) != (Obj.repr ((Obj.magic 0)))) then begin
            let mappedNameAttr : Obj.t ref = ref ((Obj.repr ((Obj.magic document)#createAttribute ((!transformInfoData)#mAPPED)))) in ();
            ignore ((Obj.magic (!mappedNameAttr))#setValue ((self#getMappedName ())));
            ignore ((Obj.magic (!componentNodeAttributes))#setNamedItem ((Obj.magic !mappedNameAttr)))
        end;
        (Obj.magic ((Obj.magic !subViewNode)))
        end [@@warning "-7-20"]

    initializer
      begin
        let jskip = !jskip_transformInfoDomNodeView in jskip_transformInfoDomNodeView := false;
        ();
        if not jskip then begin ();
        (* super(...) is the inherit clause *) ()
        end
      end
    method jvmBinaryClassName () = "org.allbinary.logic.visual.transform.info.TransformInfoDomNodeView"
  end
(* Java overloaded constructors: an OCaml class has one constructor *)
let jinit_transformInfoDomNodeView_2_TransformInfoInterface_String (jself : Obj.t) ((transformInfoInterface_arg : TransformInfoInterface.transformInfoInterface), (mapping : string)) : unit =
  let self : transformInfoDomNodeView = Obj.magic jself in
  ignore self [@@warning "-26-27-32"]
let jinit_transformInfoDomNodeView_2_String_String (jself : Obj.t) ((name : string), (mappedName_arg : string)) : unit =
  let self : transformInfoDomNodeView = Obj.magic jself in
  ignore self [@@warning "-26-27-32"]
let jinit_transformInfoDomNodeView_1_String (jself : Obj.t) ((name : string)) : unit =
  let self : transformInfoDomNodeView = Obj.magic jself in
  ignore self [@@warning "-26-27-32"]
let () = java_register_constructor "TransformInfoDomNodeView" (fun arguments -> Obj.repr (new transformInfoDomNodeView (Obj.obj arguments)))
let new_transformInfoDomNodeView_2_TransformInfoInterface_String jarguments =
  jskip_transformInfoDomNodeView := true;
  let self = new transformInfoDomNodeView ((Obj.magic 0)) in
  jinit_transformInfoDomNodeView_2_TransformInfoInterface_String (Obj.repr self) jarguments;
  self
let () = java_register_constructor "TransformInfoDomNodeView:2_TransformInfoInterface_String" (fun arguments -> Obj.repr (new_transformInfoDomNodeView_2_TransformInfoInterface_String (Obj.obj arguments)))
let new_transformInfoDomNodeView_2_String_String jarguments =
  jskip_transformInfoDomNodeView := true;
  let self = new transformInfoDomNodeView ((Obj.magic 0)) in
  jinit_transformInfoDomNodeView_2_String_String (Obj.repr self) jarguments;
  self
let () = java_register_constructor "TransformInfoDomNodeView:2_String_String" (fun arguments -> Obj.repr (new_transformInfoDomNodeView_2_String_String (Obj.obj arguments)))
let new_transformInfoDomNodeView_1_String ((name : string)) =
  let self = new transformInfoDomNodeView (Obj.magic (name, (Obj.magic 0))) in
  self [@@warning "-26-27"]
let () = java_register_constructor "TransformInfoDomNodeView:1_String" (fun arguments -> Obj.repr (new_transformInfoDomNodeView_1_String (Obj.obj arguments)))


