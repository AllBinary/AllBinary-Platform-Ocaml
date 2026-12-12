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
(* package org.allbinary.data.tree.dom *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.util.HashMap *)
(* import java.util.Set *)
(* import org.allbinary.util.BasicArrayList *)
(* import org.allbinary.util.BasicArrayListD *)
(* import org.allbinary.logic.java.anyType.clazz.ClassUtil *)
(* import org.allbinary.logic.string.StringUtil *)
(* import org.allbinary.string.CommonSeps *)
(* import org.w3c.dom.Document *)
(* import org.w3c.dom.Node *)


let createTextNode : 'any1 'return. 'any1 * string * string -> 'return = fun (document, (name : string), (text : string)) ->
        let document = Obj.repr document in
        begin
        let newValueNode : Obj.t ref = ref ((Obj.repr ((Obj.magic document)#createElement (name)))) in ();
        let newValueTextNode : Obj.t ref = ref ((Obj.repr ((Obj.magic document)#createTextNode (text)))) in ();
        ignore ((Obj.magic (!newValueNode))#appendChild ((Obj.magic !newValueTextNode)));
        (Obj.magic ((Obj.magic !newValueNode)))
        end [@@warning "-20"]

let () = java_register_static "ModDomHelper.createTextNode" (fun arguments -> Obj.repr (createTextNode (Obj.obj arguments)))
class modDomHelper () =
  object
    

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.data.tree.dom.ModDomHelper"
  end
let () = java_register_constructor "ModDomHelper" (fun arguments -> Obj.repr (new modDomHelper (Obj.obj arguments)))

let rec createValueNode : 'any1 'return. 'any1 * string -> 'return = fun (document, (text : string)) ->
        let document = Obj.repr document in
        begin
        (Obj.magic ((createTextNode ((Obj.magic document), (DomData.get_vALUE ()), text))))
        end [@@warning "-20"]

and createNameNode : 'any1 'return. 'any1 * string -> 'return = fun (document, (text : string)) ->
        let document = Obj.repr document in
        begin
        (Obj.magic ((createTextNode ((Obj.magic document), (DomData.get_nAME ()), text))))
        end [@@warning "-20"]

and createIndexNode : 'any1 'return. 'any1 * int -> 'return = fun (document, (index : int)) ->
        let document = Obj.repr document in
        begin
        (Obj.magic ((createTextNode ((Obj.magic document), (DomData.get_iNDEX ()), (string_of_int index)))))
        end [@@warning "-20"]

and createNameValueNodes : 'any1 'return. 'any1 * string * string * string -> 'return = fun (document, (elementName : string), (nameText : string), (valueText : string)) ->
        let document = Obj.repr document in
        begin
        let newNode : Obj.t ref = ref ((Obj.repr ((Obj.magic document)#createElement (elementName)))) in ();
        ignore ((Obj.magic (!newNode))#appendChild ((createNameNode ((Obj.magic document), nameText))));
        ignore ((Obj.magic (!newNode))#appendChild ((createValueNode ((Obj.magic document), valueText))));
        (Obj.magic ((Obj.magic !newNode)))
        end [@@warning "-20"]
and createNameValueNodes_j4 : 'any1 'return. 'any1 * string * string * string -> 'return = fun (document, (elementName : string), (nameText : string), (valueText : string)) ->
        let document = Obj.repr document in
        begin
        let newNode : Obj.t ref = ref ((Obj.repr ((Obj.magic document)#createElement (elementName)))) in ();
        ignore ((Obj.magic (!newNode))#appendChild ((createNameNode ((Obj.magic document), nameText))));
        ignore ((Obj.magic (!newNode))#appendChild ((createValueNode ((Obj.magic document), valueText))));
        (Obj.magic ((Obj.magic !newNode)))
        end [@@warning "-20"]
and createNameValueNodes_j4_Document_String_String_String : 'any1 'return. 'any1 * string * string * string -> 'return = fun (document, (elementName : string), (nameText : string), (valueText : string)) ->
        let document = Obj.repr document in
        begin
        let newNode : Obj.t ref = ref ((Obj.repr ((Obj.magic document)#createElement (elementName)))) in ();
        ignore ((Obj.magic (!newNode))#appendChild ((createNameNode ((Obj.magic document), nameText))));
        ignore ((Obj.magic (!newNode))#appendChild ((createValueNode ((Obj.magic document), valueText))));
        (Obj.magic ((Obj.magic !newNode)))
        end [@@warning "-20"]

and createNameValueNodes_j3 : 'any1 'return. 'any1 * string * string -> 'return = fun (document, (elementNameAndNameText : string), (valueText : string)) ->
        let document = Obj.repr document in
        begin
        let newNode : Obj.t ref = ref ((Obj.repr (createNameValueNodes_j4_Document_String_String_String ((Obj.magic document), elementNameAndNameText, elementNameAndNameText, valueText)))) in ();
        (Obj.magic ((Obj.magic !newNode)))
        end [@@warning "-20"]
and createNameValueNodes_j3_Document_String_String : 'any1 'return. 'any1 * string * string -> 'return = fun (document, (elementNameAndNameText : string), (valueText : string)) ->
        let document = Obj.repr document in
        begin
        let newNode : Obj.t ref = ref ((Obj.repr (createNameValueNodes_j4_Document_String_String_String ((Obj.magic document), elementNameAndNameText, elementNameAndNameText, valueText)))) in ();
        (Obj.magic ((Obj.magic !newNode)))
        end [@@warning "-20"]

and createNameValueIndexNodes : 'any1 'return. 'any1 * string * int * string -> 'return = fun (document, (elementNameAndNameText : string), (index : int), (valueText : string)) ->
        let document = Obj.repr document in
        begin
        let newNode : Obj.t ref = ref ((Obj.repr (createNameValueNodes_j3_Document_String_String ((Obj.magic document), elementNameAndNameText, valueText)))) in ();
        ignore ((Obj.magic (!newNode))#appendChild ((createIndexNode ((Obj.magic document), index))));
        (Obj.magic ((Obj.magic !newNode)))
        end [@@warning "-20"]
and createNameValueIndexNodes_j4_Document_String_int_String : 'any1 'return. 'any1 * string * int * string -> 'return = fun (document, (elementNameAndNameText : string), (index : int), (valueText : string)) ->
        let document = Obj.repr document in
        begin
        let newNode : Obj.t ref = ref ((Obj.repr (createNameValueNodes_j3_Document_String_String ((Obj.magic document), elementNameAndNameText, valueText)))) in ();
        ignore ((Obj.magic (!newNode))#appendChild ((createIndexNode ((Obj.magic document), index))));
        (Obj.magic ((Obj.magic !newNode)))
        end [@@warning "-20"]

and createNameValueNodes_j3_Document_String_HashMap : 'any1 'return. 'any1 * string * java_hash_map -> 'return = fun (document, (rootNode : string), (hashMap : java_hash_map)) ->
        let document = Obj.repr document in
        begin
        let node : Obj.t ref = ref ((Obj.repr ((Obj.magic document)#createElement (rootNode)))) in ();
        (Obj.magic ((createNameValueNodes_j3_Document_Node_HashMap ((Obj.magic document), (Obj.magic !node), hashMap))))
        end [@@warning "-20"]

and createNameValueNodes_j3_Document_Node_HashMap : 'any1 'any2 'return. 'any1 * 'any2 * java_hash_map -> 'return = fun (document, node, (hashMap : java_hash_map)) ->
        let document = Obj.repr document in
        let node = Obj.repr node in
        begin
        let stringUtil : StringUtil.stringUtil ref = ref (((StringUtil.getInstance ()) :> StringUtil.stringUtil)) in ();
        let keySet : Obj.t ref = ref ((Obj.repr (hashMap#keySet ()))) in ();
        let keyArray : Obj.t array ref = ref (((Obj.magic (!keySet))#toArray ())) in ();
        let size : int ref = ref ((Array.length (!keyArray))) in ();
        for i = 0 to !size - 1 do
            let objectKey : Obj.t ref = ref ((Obj.repr !keyArray.(i))) in ();
            let name : string ref = ref ((Obj.magic !objectKey)) in ();
            let anyType : Obj.t ref = ref ((Obj.repr (Obj.magic (hashMap#get (!objectKey))))) in ();
            if ((Obj.repr (!anyType)) == (Obj.repr ((Obj.magic 0)))) then begin
                let value : string ref = ref ((!stringUtil)#eMPTY_STRING) in ();
                ignore ((Obj.magic node)#appendChild ((createNameValueNodes_j3_Document_String_String ((Obj.magic document), !name, !value))))
            end else if (java_instanceof (Obj.repr !anyType) "String") then begin
                let value : string ref = ref (((!stringUtil)#getNonNull ((Obj.magic !anyType)))) in ();
                ignore ((Obj.magic node)#appendChild ((createNameValueNodes_j3_Document_String_String ((Obj.magic document), !name, !value))))
            end else if (java_instanceof (Obj.repr !anyType) "HashMap") then begin
                ignore ((Obj.magic node)#appendChild ((createNameValueNodes_j3_Document_String_HashMap ((Obj.magic document), !name, hashMap))))
            end else begin
                raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr (("HashMap value is the wrong instance and is: " ^ (ClassUtil.viewAll (!anyType, (CommonSeps.getInstance ())#nEW_LINE))))))
            end
        done;
        (Obj.magic ((Obj.magic node)))
        end [@@warning "-20"]

and createNameValueNodes_j4_Document_String_String_BasicArrayList : 'any1 'any4 'return. 'any1 * string * string * 'any4 -> 'return = fun (document, (rootNodeName : string), (duplicateNodeName : string), valueVector) ->
        let document = Obj.repr document in
        let valueVector = Obj.repr valueVector in
        begin
        let stringUtil : StringUtil.stringUtil ref = ref (((StringUtil.getInstance ()) :> StringUtil.stringUtil)) in ();
        let node : Obj.t ref = ref ((Obj.repr ((Obj.magic document)#createElement (rootNodeName)))) in ();
        let size : int ref = ref (((Obj.magic valueVector)#size ())) in ();
        for i = 0 to !size - 1 do
            let value : string ref = ref (((!stringUtil)#getNonNull ((Obj.magic ((Obj.magic valueVector)#get (i)))))) in ();
            ignore ((Obj.magic (!node))#appendChild ((createNameValueNodes_j3_Document_String_String ((Obj.magic document), duplicateNodeName, !value))))
        done;
        (Obj.magic ((Obj.magic !node)))
        end [@@warning "-20"]

and createNameValueIndexNodes_j4_Document_String_String_BasicArrayList : 'any1 'any4 'return. 'any1 * string * string * 'any4 -> 'return = fun (document, (rootNodeName : string), (duplicateNodeName : string), valueVector) ->
        let document = Obj.repr document in
        let valueVector = Obj.repr valueVector in
        begin
        let stringUtil : StringUtil.stringUtil ref = ref (((StringUtil.getInstance ()) :> StringUtil.stringUtil)) in ();
        let node : Obj.t ref = ref ((Obj.repr ((Obj.magic document)#createElement (rootNodeName)))) in ();
        let size : int ref = ref (((Obj.magic valueVector)#size ())) in ();
        for index = 0 to !size - 1 do
            let value : string ref = ref (((!stringUtil)#getNonNull ((Obj.magic ((Obj.magic valueVector)#get (index)))))) in ();
            ignore ((Obj.magic (!node))#appendChild ((createNameValueIndexNodes_j4_Document_String_int_String ((Obj.magic document), duplicateNodeName, index, !value))))
        done;
        (Obj.magic ((Obj.magic !node)))
        end [@@warning "-20"]

and createNodeWithValueNodes : 'any1 'return. 'any1 * string * java_hash_map -> 'return = fun (document, (rootNode : string), (hashMap : java_hash_map)) ->
        let document = Obj.repr document in
        begin
        let node : Obj.t ref = ref ((Obj.repr ((Obj.magic document)#createElement (rootNode)))) in ();
        (Obj.magic ((createNodeWithValueNodes_j3_Document_Node_HashMap ((Obj.magic document), (Obj.magic !node), hashMap))))
        end [@@warning "-20"]
and createNodeWithValueNodes_j3_Document_String_HashMap : 'any1 'return. 'any1 * string * java_hash_map -> 'return = fun (document, (rootNode : string), (hashMap : java_hash_map)) ->
        let document = Obj.repr document in
        begin
        let node : Obj.t ref = ref ((Obj.repr ((Obj.magic document)#createElement (rootNode)))) in ();
        (Obj.magic ((createNodeWithValueNodes_j3_Document_Node_HashMap ((Obj.magic document), (Obj.magic !node), hashMap))))
        end [@@warning "-20"]

and createNodeWithValueNodes_j3_Document_Node_HashMap : 'any1 'any2 'return. 'any1 * 'any2 * java_hash_map -> 'return = fun (document, node, (hashMap : java_hash_map)) ->
        let document = Obj.repr document in
        let node = Obj.repr node in
        begin
        let stringUtil : StringUtil.stringUtil ref = ref (((StringUtil.getInstance ()) :> StringUtil.stringUtil)) in ();
        let keySet : Obj.t ref = ref ((Obj.repr (hashMap#keySet ()))) in ();
        let keyArray : Obj.t array ref = ref (((Obj.magic (!keySet))#toArray ())) in ();
        let size : int ref = ref ((Array.length (!keyArray))) in ();
        for i = 0 to !size - 1 do
            let name : string ref = ref ((Obj.magic !keyArray.(i))) in ();
            let anyType : Obj.t ref = ref ((Obj.repr (Obj.magic (hashMap#get (!name))))) in ();
            let value : string ref = ref (((!stringUtil)#getNonNull ((Obj.magic !anyType)))) in ();
            ignore ((Obj.magic node)#appendChild ((createTextNode ((Obj.magic document), !name, !value))))
        done;
        (Obj.magic ((Obj.magic node)))
        end [@@warning "-20"]
let () = java_register_static "ModDomHelper.createValueNode" (fun arguments -> Obj.repr (createValueNode (Obj.obj arguments)))
let () = java_register_static "ModDomHelper.createNameNode" (fun arguments -> Obj.repr (createNameNode (Obj.obj arguments)))
let () = java_register_static "ModDomHelper.createIndexNode" (fun arguments -> Obj.repr (createIndexNode (Obj.obj arguments)))
let () = java_register_static "ModDomHelper.createNameValueNodes" (fun arguments -> Obj.repr (createNameValueNodes (Obj.obj arguments)))
let () = java_register_static "ModDomHelper.createNameValueNodes_j4" (fun arguments -> Obj.repr (createNameValueNodes_j4 (Obj.obj arguments)))
let () = java_register_static "ModDomHelper.createNameValueNodes_j4_Document_String_String_String" (fun arguments -> Obj.repr (createNameValueNodes_j4_Document_String_String_String (Obj.obj arguments)))
let () = java_register_static "ModDomHelper.createNameValueNodes_j3" (fun arguments -> Obj.repr (createNameValueNodes_j3 (Obj.obj arguments)))
let () = java_register_static "ModDomHelper.createNameValueNodes_j3_Document_String_String" (fun arguments -> Obj.repr (createNameValueNodes_j3_Document_String_String (Obj.obj arguments)))
let () = java_register_static "ModDomHelper.createNameValueIndexNodes" (fun arguments -> Obj.repr (createNameValueIndexNodes (Obj.obj arguments)))
let () = java_register_static "ModDomHelper.createNameValueIndexNodes_j4_Document_String_int_String" (fun arguments -> Obj.repr (createNameValueIndexNodes_j4_Document_String_int_String (Obj.obj arguments)))
let () = java_register_static "ModDomHelper.createNameValueNodes_j3_Document_String_HashMap" (fun arguments -> Obj.repr (createNameValueNodes_j3_Document_String_HashMap (Obj.obj arguments)))
let () = java_register_static "ModDomHelper.createNameValueNodes_j3_Document_Node_HashMap" (fun arguments -> Obj.repr (createNameValueNodes_j3_Document_Node_HashMap (Obj.obj arguments)))
let () = java_register_static "ModDomHelper.createNameValueNodes_j4_Document_String_String_BasicArrayList" (fun arguments -> Obj.repr (createNameValueNodes_j4_Document_String_String_BasicArrayList (Obj.obj arguments)))
let () = java_register_static "ModDomHelper.createNameValueIndexNodes_j4_Document_String_String_BasicArrayList" (fun arguments -> Obj.repr (createNameValueIndexNodes_j4_Document_String_String_BasicArrayList (Obj.obj arguments)))
let () = java_register_static "ModDomHelper.createNodeWithValueNodes" (fun arguments -> Obj.repr (createNodeWithValueNodes (Obj.obj arguments)))
let () = java_register_static "ModDomHelper.createNodeWithValueNodes_j3_Document_String_HashMap" (fun arguments -> Obj.repr (createNodeWithValueNodes_j3_Document_String_HashMap (Obj.obj arguments)))
let () = java_register_static "ModDomHelper.createNodeWithValueNodes_j3_Document_Node_HashMap" (fun arguments -> Obj.repr (createNodeWithValueNodes_j3_Document_Node_HashMap (Obj.obj arguments)))


