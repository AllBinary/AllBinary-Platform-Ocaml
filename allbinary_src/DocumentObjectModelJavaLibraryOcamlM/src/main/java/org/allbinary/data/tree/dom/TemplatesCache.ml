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

class templatesCache (resolver_arg) =
  object
    val mutable resolver : Obj.t = Obj.repr 0
    method resolver : 'r. 'r = Obj.magic resolver
    method set_resolver : 'v. 'v -> unit = fun value' -> resolver <- Obj.repr value'
    val mutable processor : Processor.processor = (Obj.magic 0)
    method processor = processor
    method set_processor value' = processor <- value'
    val mutable templates : Obj.t = Obj.repr 0
    method templates : 'r. 'r = Obj.magic templates
    method set_templates : 'v. 'v -> unit = fun value' -> templates <- Obj.repr value'
    
    

    method get : 'any1 'return. 'any1 -> 'return = fun (stylesheet) ->
        let stylesheet = Obj.repr stylesheet in
        begin
        let selected : Processor.processor ref = ref ((((Obj.magic (Allbinary_java_null.java_non_null "XslHelper.getInstance" (java_call_static "XslHelper.getInstance" (Obj.repr ()))))#getProcessor ()) :> Processor.processor)) in ();
        if (((Obj.repr ((Obj.magic templates))) == (Obj.repr ((Obj.magic 0)))) || ((Obj.repr processor) != (Obj.repr !selected))) then begin
            let factory : Obj.t ref = ref ((Obj.repr ((!selected)#newTransformerFactory ()))) in ();
            ignore ((Obj.magic (!factory))#setURIResolver ((Obj.magic resolver)));
            templates <- Obj.repr (((Obj.magic (!factory))#newTemplates (((Obj.magic stylesheet)#call ()))));
            processor <- !selected
        end;
        (Obj.magic ((Obj.magic templates)))
        end [@@warning "-20"]

    initializer
      begin
        ();
        resolver <- Obj.repr (resolver_arg)
      end
    method jvmBinaryClassName () = "org.allbinary.data.tree.dom.XslHelper$TemplatesCache"
  end [@@warning "-20"]
let () = java_register_constructor "TemplatesCache" (fun arguments -> Obj.repr (new templatesCache (Obj.obj arguments)))


