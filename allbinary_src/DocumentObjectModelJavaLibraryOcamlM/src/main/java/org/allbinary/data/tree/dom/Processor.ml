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

let qUIXSLT_FACTORY_PROPERTY : string = "allbinary.xslt.quixslt.factory"
let get_qUIXSLT_FACTORY_PROPERTY () = qUIXSLT_FACTORY_PROPERTY
let () = java_register_static "Processor.get_qUIXSLT_FACTORY_PROPERTY" (fun _ -> Obj.repr (get_qUIXSLT_FACTORY_PROPERTY ()))
let gAE_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_gAE : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !gAE_cell with Lazy.Undefined -> java_null)
let set_gAE value' = gAE_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "Processor.get_gAE" (fun _ -> Obj.repr (get_gAE ()))
let () = java_register_static "Processor.set_gAE" (fun value' -> set_gAE value'; Obj.repr ())
let jAXP_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_jAXP : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !jAXP_cell with Lazy.Undefined -> java_null)
let set_jAXP value' = jAXP_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "Processor.get_jAXP" (fun _ -> Obj.repr (get_jAXP ()))
let () = java_register_static "Processor.set_jAXP" (fun value' -> set_jAXP value'; Obj.repr ())
let jDK_XSLTC_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_jDK_XSLTC : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !jDK_XSLTC_cell with Lazy.Undefined -> java_null)
let set_jDK_XSLTC value' = jDK_XSLTC_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "Processor.get_jDK_XSLTC" (fun _ -> Obj.repr (get_jDK_XSLTC ()))
let () = java_register_static "Processor.set_jDK_XSLTC" (fun value' -> set_jDK_XSLTC value'; Obj.repr ())
let sAXON_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_sAXON : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !sAXON_cell with Lazy.Undefined -> java_null)
let set_sAXON value' = sAXON_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "Processor.get_sAXON" (fun _ -> Obj.repr (get_sAXON ()))
let () = java_register_static "Processor.set_sAXON" (fun value' -> set_sAXON value'; Obj.repr ())
let xALAN_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_xALAN : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !xALAN_cell with Lazy.Undefined -> java_null)
let set_xALAN value' = xALAN_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "Processor.get_xALAN" (fun _ -> Obj.repr (get_xALAN ()))
let () = java_register_static "Processor.set_xALAN" (fun value' -> set_xALAN value'; Obj.repr ())
let qUIXSLT_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_qUIXSLT : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !qUIXSLT_cell with Lazy.Undefined -> java_null)
let set_qUIXSLT value' = qUIXSLT_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "Processor.get_qUIXSLT" (fun _ -> Obj.repr (get_qUIXSLT ()))
let () = java_register_static "Processor.set_qUIXSLT" (fun value' -> set_qUIXSLT value'; Obj.repr ())

let loadFactory : 'return. string -> 'return = fun ((factoryClass : string)) ->
        begin
        (Obj.magic ((TransformerFactory.newInstance (factoryClass, ((Obj.magic (Allbinary_java_null.java_non_null "Thread.currentThread" (java_call_static "Thread.currentThread" (Obj.repr ()))))#getContextClassLoader ())))))
        end

let () = java_register_static "Processor.loadFactory" (fun arguments -> Obj.repr (loadFactory (Obj.obj arguments)))
class processor ((name_arg : string), factory_arg) =
  object
    val mutable name : string = ""
    method name = name
    method set_name value' = name <- value'
    val mutable factory : Obj.t = Obj.repr 0
    method factory : 'r. 'r = Obj.magic factory
    method set_factory : 'v. 'v -> unit = fun value' -> factory <- Obj.repr value'
    
    

    method newTransformerFactory : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic (((Obj.magic factory)#get ())))
        end
    

    method toString () : string =
        begin
        name
        end

    initializer
      begin
        ();
        name <- name_arg;
        factory <- Obj.repr (factory_arg)
      end
    method jvmBinaryClassName () = "org.allbinary.data.tree.dom.XslHelper$Processor"
  end [@@warning "-20"]
let () = java_register_constructor "Processor" (fun arguments -> Obj.repr (new processor (Obj.obj arguments)))

let named : 'return. string * string -> 'return = fun ((name_arg : string), (factoryClass : string)) ->
        begin
        (Obj.magic ((new processor (name_arg, (* Otherwise - expression - LambdaExpr *) ()))))
        end

and newQuiXsltFactory : 'return. unit -> 'return = fun () ->
        begin
        let factoryClass : string ref = ref ((String.trim (Obj.magic (java_call_static "System.getProperty" (Obj.repr (qUIXSLT_FACTORY_PROPERTY, "")))))) in ();
        if ((!factoryClass) = "") then begin
            raise (Obj.magic ((new TransformerFactoryConfigurationError.transformerFactoryConfigurationError ((("QuiXSLT requires a JAXP adapter on the classpath. Set " ^ qUIXSLT_FACTORY_PROPERTY) ^ " to its TransformerFactory class name.")))) : exn)
        end;
        (Obj.magic ((loadFactory (!factoryClass))))
        end
let () = java_register_static "Processor.named" (fun arguments -> Obj.repr (named (Obj.obj arguments)))
let () = java_register_static "Processor.newQuiXsltFactory" (fun arguments -> Obj.repr (newQuiXsltFactory (Obj.obj arguments)))

let () = gAE_cell := lazy (Obj.repr ((named ("GAE", "org.apache.xalan.processor.TransformerFactoryImpl"))))

let () = jAXP_cell := lazy (Obj.repr ((new processor ("JAXP", (* Otherwise - expression - MethodReferenceExpr *) ()))))

let () = jDK_XSLTC_cell := lazy (Obj.repr ((named ("JDK_XSLTC", "com.sun.org.apache.xalan.internal.xsltc.trax.TransformerFactoryImpl"))))

let () = sAXON_cell := lazy (Obj.repr ((named ("SAXON", "net.sf.saxon.TransformerFactoryImpl"))))

let () = xALAN_cell := lazy (Obj.repr ((named ("XALAN", "org.apache.xalan.xsltc.trax.TransformerFactoryImpl"))))

let () = qUIXSLT_cell := lazy (Obj.repr ((new processor ("QUIXSLT", (* Otherwise - expression - MethodReferenceExpr *) ()))))


