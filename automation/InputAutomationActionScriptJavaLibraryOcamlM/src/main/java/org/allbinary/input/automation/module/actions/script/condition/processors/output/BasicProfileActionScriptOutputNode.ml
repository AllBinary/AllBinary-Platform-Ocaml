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
(* package org.allbinary.input.automation.module.actions.script.condition.processors.output *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.data.tree.dom.DomSearchHelper *)
(* import org.w3c.dom.Document *)
(* import org.w3c.dom.Node *)

class basicProfileActionScriptOutputNode () =
  object
    
    
    

    method toXmlNode : 'any1 'return. 'any1 -> 'return = fun (document) ->
        let document = Obj.repr document in
        begin
        let node : Obj.t ref = ref ((Obj.repr ((Obj.magic document)#createElement ((GenericProfileActionScriptOutputData.get_nAME ()))))) in ();
        (Obj.magic ((Obj.magic !node)))
        end [@@warning "-20"]

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.input.automation.module.actions.script.condition.processors.output.BasicProfileActionScriptOutputNode"
  end
(* Java overloaded constructors: an OCaml class has one constructor *)
let jinit_basicProfileActionScriptOutputNode_1 (jself : Obj.t) (node) : unit =
  let self : basicProfileActionScriptOutputNode = Obj.magic jself in
        let actionNode : Obj.t ref = ref ((Obj.repr (DomSearchHelper.getNode ((GenericProfileActionScriptOutputData.get_nAME ()), ((Obj.magic node)#getChildNodes ()))))) in ();
  ignore self [@@warning "-26-27"]
let () = java_register_constructor "BasicProfileActionScriptOutputNode" (fun arguments -> Obj.repr (new basicProfileActionScriptOutputNode (Obj.obj arguments)))
let rec new_basicProfileActionScriptOutputNode_1 (node) =
  let self = new basicProfileActionScriptOutputNode () in
        let actionNode : Obj.t ref = ref ((Obj.repr (DomSearchHelper.getNode ((GenericProfileActionScriptOutputData.get_nAME ()), ((Obj.magic node)#getChildNodes ()))))) in ();
  self
let () = java_register_constructor "BasicProfileActionScriptOutputNode:1" (fun arguments -> Obj.repr (new_basicProfileActionScriptOutputNode_1 (Obj.obj arguments)))


