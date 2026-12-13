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
(* import java.io.ByteArrayOutputStream *)
(* import java.io.File *)
(* import java.io.OutputStream *)
(* import java.io.StringBufferInputStream *)
(* import java.util.Objects *)
(* import java.util.concurrent.Callable *)
(* import java.util.function.Supplier *)
(* import javax.xml.transform.Source *)
(* import javax.xml.transform.Templates *)
(* import javax.xml.transform.Transformer *)
(* import javax.xml.transform.TransformerFactory *)
(* import javax.xml.transform.TransformerFactoryConfigurationError *)
(* import javax.xml.transform.URIResolver *)
(* import javax.xml.transform.stream.StreamResult *)
(* import javax.xml.transform.stream.StreamSource *)
(* import org.allbinary.data.tree.dom.document.XmlDocumentHelper *)
(* import org.w3c.dom.Document *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "XslHelper.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "XslHelper.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class xslHelper () =
  object (self)
    val mutable processor : Processor.processor = (Obj.magic 0)
    method processor = processor
    method set_processor value' = processor <- value'
    

    method getProcessor : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic (processor))
        end
    

    method setProcessor : 'any1. 'any1 -> unit = fun (processor_arg) ->
        let processor_arg = Obj.repr processor_arg in
        begin
        processor <- (Objects.requireNonNull_j1 ((Obj.magic processor_arg)))
        end [@@warning "-20"]
    

    method newTransformerFactory : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((processor#newTransformerFactory ())))
        end
    
    

    method translate : 'any1 'any2 'any3 'return. 'any1 * 'any2 * 'any3 -> 'return = fun (xsltStreamSource, xmlStreamSource, streamResult) ->
        let xsltStreamSource = Obj.repr xsltStreamSource in
        let xmlStreamSource = Obj.repr xmlStreamSource in
        let streamResult = Obj.repr streamResult in
        begin
        (try
            let transformerFactory : Obj.t ref = ref ((Obj.repr (self#newTransformerFactory ()))) in ();
            let transformer : Obj.t ref = ref ((Obj.repr ((Obj.magic (!transformerFactory))#newTransformer ((Obj.magic xsltStreamSource))))) in ();
            ignore ((Obj.magic (!transformer))#transform ((Obj.magic xmlStreamSource), (Obj.magic streamResult)));
            (Obj.magic (((Obj.magic streamResult)#getOutputStream ())))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            raise e
        end)
        end [@@warning "-20"]

    method translate_j3 : 'any1 'any2 'any3 'return. 'any1 * 'any2 * 'any3 -> 'return = fun (xsltStreamSource, xmlStreamSource, streamResult) ->
        let xsltStreamSource = Obj.repr xsltStreamSource in
        let xmlStreamSource = Obj.repr xmlStreamSource in
        let streamResult = Obj.repr streamResult in
        begin
        (try
            let transformerFactory : Obj.t ref = ref ((Obj.repr (self#newTransformerFactory ()))) in ();
            let transformer : Obj.t ref = ref ((Obj.repr ((Obj.magic (!transformerFactory))#newTransformer ((Obj.magic xsltStreamSource))))) in ();
            ignore ((Obj.magic (!transformer))#transform ((Obj.magic xmlStreamSource), (Obj.magic streamResult)));
            (Obj.magic (((Obj.magic streamResult)#getOutputStream ())))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            raise e
        end)
        end [@@warning "-20"]

    method translate_j3_StreamSource_StreamSource_StreamResult : 'any1 'any2 'any3 'return. 'any1 * 'any2 * 'any3 -> 'return = fun (xsltStreamSource, xmlStreamSource, streamResult) ->
        let xsltStreamSource = Obj.repr xsltStreamSource in
        let xmlStreamSource = Obj.repr xmlStreamSource in
        let streamResult = Obj.repr streamResult in
        begin
        (try
            let transformerFactory : Obj.t ref = ref ((Obj.repr (self#newTransformerFactory ()))) in ();
            let transformer : Obj.t ref = ref ((Obj.repr ((Obj.magic (!transformerFactory))#newTransformer ((Obj.magic xsltStreamSource))))) in ();
            ignore ((Obj.magic (!transformer))#transform ((Obj.magic xmlStreamSource), (Obj.magic streamResult)));
            (Obj.magic (((Obj.magic streamResult)#getOutputStream ())))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            raise e
        end)
        end [@@warning "-20"]
    

    method translate_j4 : 'any1 'any2 'any3 'any4 'return. 'any1 * 'any2 * 'any3 * 'any4 -> 'return = fun (resolver_arg, xsltStreamSource, xmlStreamSource, streamResult) ->
        let resolver_arg = Obj.repr resolver_arg in
        let xsltStreamSource = Obj.repr xsltStreamSource in
        let xmlStreamSource = Obj.repr xmlStreamSource in
        let streamResult = Obj.repr streamResult in
        begin
        (try
            let tFactory : Obj.t ref = ref ((Obj.repr (self#newTransformerFactory ()))) in ();
            ignore ((Obj.magic (!tFactory))#setURIResolver ((Obj.magic resolver_arg)));
            let transformer : Obj.t ref = ref ((Obj.repr ((Obj.magic (!tFactory))#newTransformer ((Obj.magic xsltStreamSource))))) in ();
            ignore ((Obj.magic (!transformer))#transform ((Obj.magic xmlStreamSource), (Obj.magic streamResult)));
            (Obj.magic (((Obj.magic streamResult)#getOutputStream ())))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            raise e
        end)
        end [@@warning "-20"]
    

    method translateTemplate : 'any1 'any2. 'any1 * 'any2 -> string = fun (templates_arg, xmlStreamSource) ->
        let templates_arg = Obj.repr templates_arg in
        let xmlStreamSource = Obj.repr xmlStreamSource in
        begin
        (try
            let outputStream : java_byte_array_output_stream ref = ref ((new java_byte_array_output_stream ())) in ();
            let streamResult : Obj.t ref = ref ((Obj.repr (new StreamResult.streamResult (!outputStream)))) in ();
            ignore (((Obj.magic templates_arg)#newTransformer ())#transform ((Obj.magic xmlStreamSource), (Obj.magic !streamResult)));
            (java_string_of (Obj.repr ((Obj.magic (!streamResult))#getOutputStream ())))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            raise e
        end)
        end [@@warning "-20"]
    

    method translate_j2 : 'any1 'any2. 'any1 * 'any2 -> string = fun (xsltStreamSource, xmlDocument) ->
        let xsltStreamSource = Obj.repr xsltStreamSource in
        let xmlDocument = Obj.repr xmlDocument in
        begin
        (try
            let outputStream : java_byte_array_output_stream ref = ref ((new java_byte_array_output_stream ())) in ();
            (java_string_of (Obj.repr (self#translate_j3_StreamSource_StreamSource_StreamResult ((Obj.magic xsltStreamSource), (new StreamSource.streamSource ((new StringBufferInputStream.stringBufferInputStream ((Obj.magic (java_call_static "XmlDocumentHelper.toString" (Obj.repr ((Obj.magic xmlDocument))))))))), (new StreamResult.streamResult (!outputStream))))))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            raise e
        end)
        end [@@warning "-20"]

    method translate_j2_StreamSource_Document : 'any1 'any2. 'any1 * 'any2 -> string = fun (xsltStreamSource, xmlDocument) ->
        let xsltStreamSource = Obj.repr xsltStreamSource in
        let xmlDocument = Obj.repr xmlDocument in
        begin
        (try
            let outputStream : java_byte_array_output_stream ref = ref ((new java_byte_array_output_stream ())) in ();
            (java_string_of (Obj.repr (self#translate_j3_StreamSource_StreamSource_StreamResult ((Obj.magic xsltStreamSource), (new StreamSource.streamSource ((new StringBufferInputStream.stringBufferInputStream ((Obj.magic (java_call_static "XmlDocumentHelper.toString" (Obj.repr ((Obj.magic xmlDocument))))))))), (new StreamResult.streamResult (!outputStream))))))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            raise e
        end)
        end [@@warning "-20"]
    

    method translate_j2_StreamSource_StreamSource : 'any1 'any2. 'any1 * 'any2 -> string = fun (xsltStreamSource, xmlStreamSource) ->
        let xsltStreamSource = Obj.repr xsltStreamSource in
        let xmlStreamSource = Obj.repr xmlStreamSource in
        begin
        (try
            let outputStream : java_byte_array_output_stream ref = ref ((new java_byte_array_output_stream ())) in ();
            (java_string_of (Obj.repr (self#translate_j3_StreamSource_StreamSource_StreamResult ((Obj.magic xsltStreamSource), (Obj.magic xmlStreamSource), (new StreamResult.streamResult (!outputStream))))))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            raise e
        end)
        end [@@warning "-20"]
    

    method translate_j3_URIResolver_StreamSource_StreamSource : 'any1 'any2 'any3. 'any1 * 'any2 * 'any3 -> string = fun (resolver_arg, xsltStreamSource, xmlStreamSource) ->
        let resolver_arg = Obj.repr resolver_arg in
        let xsltStreamSource = Obj.repr xsltStreamSource in
        let xmlStreamSource = Obj.repr xmlStreamSource in
        begin
        (try
            let outputStream : java_byte_array_output_stream ref = ref ((new java_byte_array_output_stream ())) in ();
            (java_string_of (Obj.repr (self#translate_j4 ((Obj.magic resolver_arg), (Obj.magic xsltStreamSource), (Obj.magic xmlStreamSource), (new StreamResult.streamResult (!outputStream))))))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            raise e
        end)
        end [@@warning "-20"]
    

    method export : 'any3. java_file * string * 'any3 -> unit = fun ((outputFile : java_file), (xsltFilePath : string), xmlDocument) ->
        let xmlDocument = Obj.repr xmlDocument in
        begin
        (try
            ignore (outputFile#createNewFile ());
            ignore (self#translate_j3_StreamSource_StreamSource_StreamResult ((new StreamSource.streamSource (xsltFilePath)), (new StreamSource.streamSource ((new StringBufferInputStream.stringBufferInputStream ((Obj.magic (java_call_static "XmlDocumentHelper.toString" (Obj.repr ((Obj.magic xmlDocument))))))))), (new StreamResult.streamResult (outputFile))))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            raise e
        end)
        end [@@warning "-20"]

    initializer
      begin
        processor <- ((Processor.get_jAXP ()) :> Processor.processor);
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.data.tree.dom.XslHelper"
  end
let () = java_register_constructor "XslHelper" (fun arguments -> Obj.repr (new xslHelper (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "XslHelper.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new xslHelper ())))


