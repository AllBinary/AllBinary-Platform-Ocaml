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
(* package org.allbinary.data.tree.dom.document *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.io.InputStream *)
(* import java.io.StringBufferInputStream *)
(* import javax.xml.parsers.DocumentBuilder *)
(* import javax.xml.parsers.DocumentBuilderFactory *)
(* import org.allbinary.string.CommonPhoneStrings *)
(* import org.w3c.dom.Document *)


let init () : unit =
        begin
        let commonPhoneStrings : CommonPhoneStrings.commonPhoneStrings ref = ref (((CommonPhoneStrings.getInstance ()) :> CommonPhoneStrings.commonPhoneStrings)) in ();
        ignore (Obj.magic (java_call_static "System.setProperty" (Obj.repr ("jdk.xml.maxElementDepth", (!commonPhoneStrings)#zERO))));
        ignore (Obj.magic (java_call_static "System.setProperty" (Obj.repr ("jdk.xml.xpathExprOpLimit", (!commonPhoneStrings)#zERO))));
        ignore (Obj.magic (java_call_static "System.setProperty" (Obj.repr ("jdk.xml.xpathTotalOpLimit", (!commonPhoneStrings)#zERO))));
        let lIMIT : string ref = ref ("500000") in ();
        ignore (Obj.magic (java_call_static "System.setProperty" (Obj.repr ("jdk.xml.maxGeneralEntitySizeLimit", !lIMIT))));
        ignore (Obj.magic (java_call_static "System.setProperty" (Obj.repr ("jdk.xml.totalEntitySizeLimit", !lIMIT))))
        end

and create : 'return. unit -> 'return = fun () ->
        begin
        (try
            let factory : Obj.t ref = ref ((Obj.repr (DocumentBuilderFactory.newInstance ()))) in ();
            let builder : Obj.t ref = ref ((Obj.repr ((Obj.magic (!factory))#newDocumentBuilder ()))) in ();
            let document : Obj.t ref = ref ((Obj.repr ((Obj.magic (!builder))#newDocument ()))) in ();
            (Obj.magic ((Obj.magic !document)))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            (Obj.magic ((Obj.magic 0)))
        end)
        end
and create_j0 : 'return. unit -> 'return = fun () ->
        begin
        (try
            let factory : Obj.t ref = ref ((Obj.repr (DocumentBuilderFactory.newInstance ()))) in ();
            let builder : Obj.t ref = ref ((Obj.repr ((Obj.magic (!factory))#newDocumentBuilder ()))) in ();
            let document : Obj.t ref = ref ((Obj.repr ((Obj.magic (!builder))#newDocument ()))) in ();
            (Obj.magic ((Obj.magic !document)))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            (Obj.magic ((Obj.magic 0)))
        end)
        end

and create_j1 : 'any1 'return. 'any1 -> 'return = fun (inputStream) ->
        let inputStream = Obj.repr inputStream in
        begin
        (try
            let factory : Obj.t ref = ref ((Obj.repr (DocumentBuilderFactory.newInstance ()))) in ();
            let builder : Obj.t ref = ref ((Obj.repr ((Obj.magic (!factory))#newDocumentBuilder ()))) in ();
            let document : Obj.t ref = ref ((Obj.repr ((Obj.magic (!builder))#parse ((Obj.magic inputStream))))) in ();
            (Obj.magic ((Obj.magic !document)))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            raise e
        end)
        end [@@warning "-20"]
and create_j1_InputStream : 'any1 'return. 'any1 -> 'return = fun (inputStream) ->
        let inputStream = Obj.repr inputStream in
        begin
        (try
            let factory : Obj.t ref = ref ((Obj.repr (DocumentBuilderFactory.newInstance ()))) in ();
            let builder : Obj.t ref = ref ((Obj.repr ((Obj.magic (!factory))#newDocumentBuilder ()))) in ();
            let document : Obj.t ref = ref ((Obj.repr ((Obj.magic (!builder))#parse ((Obj.magic inputStream))))) in ();
            (Obj.magic ((Obj.magic !document)))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            raise e
        end)
        end [@@warning "-20"]

and create_j1_String : 'return. string -> 'return = fun ((xmlString : string)) ->
        begin
        (try
            let factory : Obj.t ref = ref ((Obj.repr (DocumentBuilderFactory.newInstance ()))) in ();
            let builder : Obj.t ref = ref ((Obj.repr ((Obj.magic (!factory))#newDocumentBuilder ()))) in ();
            let document : Obj.t ref = ref ((Obj.repr ((Obj.magic (!builder))#parse ((new StringBufferInputStream.stringBufferInputStream (xmlString)))))) in ();
            (Obj.magic ((Obj.magic !document)))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            raise e
        end)
        end

let () = java_register_static "DomDocumentHelper.init" (fun arguments -> Obj.repr (init (Obj.obj arguments)))
let () = java_register_static "DomDocumentHelper.create" (fun arguments -> Obj.repr (create (Obj.obj arguments)))
let () = java_register_static "DomDocumentHelper.create_j0" (fun arguments -> Obj.repr (create_j0 (Obj.obj arguments)))
let () = java_register_static "DomDocumentHelper.create_j1" (fun arguments -> Obj.repr (create_j1 (Obj.obj arguments)))
let () = java_register_static "DomDocumentHelper.create_j1_InputStream" (fun arguments -> Obj.repr (create_j1_InputStream (Obj.obj arguments)))
let () = java_register_static "DomDocumentHelper.create_j1_String" (fun arguments -> Obj.repr (create_j1_String (Obj.obj arguments)))
class domDocumentHelper () =
  object
    

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.data.tree.dom.document.DomDocumentHelper"
  end
let () = java_register_constructor "DomDocumentHelper" (fun arguments -> Obj.repr (new domDocumentHelper (Obj.obj arguments)))


