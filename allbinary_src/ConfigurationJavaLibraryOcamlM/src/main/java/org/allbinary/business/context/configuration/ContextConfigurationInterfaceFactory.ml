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
(* package org.allbinary.business.context.configuration *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.data.tree.dom.DomSearchHelper *)
(* import org.allbinary.data.tree.dom.document.DomDocumentHelper *)
(* import org.allbinary.logic.control.crypt.file.CryptFileReader *)
(* import org.allbinary.logic.io.path.AbPath *)
(* import org.w3c.dom.Document *)
(* import org.w3c.dom.Node *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "ContextConfigurationInterfaceFactory.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "ContextConfigurationInterfaceFactory.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class contextConfigurationInterfaceFactory () =
  object (self)
    
    

    method getInstance : 'any1 'return. 'any1 -> 'return = fun (document) ->
        let document = Obj.repr document in
        begin
        let contextConfigurationData : ContextConfigurationData.contextConfigurationData ref = ref (((ContextConfigurationData.getInstance ()) :> ContextConfigurationData.contextConfigurationData)) in ();
        let contextConfigurationNode : Obj.t ref = ref ((Obj.repr (DomSearchHelper.getNode ((!contextConfigurationData)#nAME, ((Obj.magic document)#getChildNodes ()))))) in ();
        (Obj.magic ((Obj.magic ((ContextConfigurationView.new_contextConfigurationView_1_Node ((Obj.magic !contextConfigurationNode)))#getContextConfigurationInterface ()))))
        end [@@warning "-20"]

    method getInstance_j1_Document : 'any1 'return. 'any1 -> 'return = fun (document) ->
        let document = Obj.repr document in
        begin
        let contextConfigurationData : ContextConfigurationData.contextConfigurationData ref = ref (((ContextConfigurationData.getInstance ()) :> ContextConfigurationData.contextConfigurationData)) in ();
        let contextConfigurationNode : Obj.t ref = ref ((Obj.repr (DomSearchHelper.getNode ((!contextConfigurationData)#nAME, ((Obj.magic document)#getChildNodes ()))))) in ();
        (Obj.magic ((Obj.magic ((ContextConfigurationView.new_contextConfigurationView_1_Node ((Obj.magic !contextConfigurationNode)))#getContextConfigurationInterface ()))))
        end [@@warning "-20"]
    

    method getInstance_j1_String : 'return. string -> 'return = fun ((contextName : string)) ->
        begin
        let abPath : AbPath.abPath ref = ref (((Obj.magic (java_call_static "ContextConfigurationPathUtil.getAbPath" (Obj.repr (contextName)))) :> AbPath.abPath)) in ();
        let contextConfigurationData : ContextConfigurationData.contextConfigurationData ref = ref (((ContextConfigurationData.getInstance ()) :> ContextConfigurationData.contextConfigurationData)) in ();
        let documentString : string ref = ref (((Obj.obj (java_new "CryptFileReader" (Obj.repr ((!contextConfigurationData)#uNCRYPTED_EXTENSION, (!contextConfigurationData)#eNCRYPTED_EXTENSION))))#get (!abPath))) in ();
        let document : Obj.t ref = ref ((Obj.repr (DomDocumentHelper.create_j1_String (!documentString)))) in ();
        (Obj.magic ((self#getInstance_j1_Document ((Obj.magic !document)))))
        end

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.business.context.configuration.ContextConfigurationInterfaceFactory"
  end
let () = java_register_constructor "ContextConfigurationInterfaceFactory" (fun arguments -> Obj.repr (new contextConfigurationInterfaceFactory (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "ContextConfigurationInterfaceFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new contextConfigurationInterfaceFactory ())))


