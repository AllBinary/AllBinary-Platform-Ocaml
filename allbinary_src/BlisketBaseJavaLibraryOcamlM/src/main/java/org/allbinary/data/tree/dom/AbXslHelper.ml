(*

  AllBinary Open License Version 1
  Copyright (c) 2022 AllBinary
  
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
(* import javax.xml.transform.stream.StreamResult *)
(* import javax.xml.transform.stream.StreamSource *)
(* import org.allbinary.logic.io.file.AbFile *)
(* import org.allbinary.logic.io.path.AbPath *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "AbXslHelper.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "AbXslHelper.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class abXslHelper () =
  object (self)
    

    method translate_j2_AbFile_AbFile : 'any1 'any2. 'any1 * 'any2 -> string = fun (xslFile, xmlFile) ->
        let xslFile = Obj.repr xslFile in
        let xmlFile = Obj.repr xmlFile in
        begin
        (self#translate_j2_String_String (((Obj.magic xslFile)#getAbsolutePath ()), ((Obj.magic xmlFile)#getAbsolutePath ())))
        end [@@warning "-20"]
    

    method translate_j2_AbPath_AbPath : 'any1 'any2. 'any1 * 'any2 -> string = fun (xslPath, xmlPath) ->
        let xslPath = Obj.repr xslPath in
        let xmlPath = Obj.repr xmlPath in
        begin
        (self#translate_j2_String_String (((Obj.magic xslPath)#getPath ()), ((Obj.magic xmlPath)#getPath ())))
        end [@@warning "-20"]
    

    method translate ((xsltFilePath : string), (xmlFilePath : string)) : string =
        begin
        (try
            let outputStream : java_byte_array_output_stream ref = ref ((new java_byte_array_output_stream ())) in ();
            (java_string_of (Obj.repr ((XslHelper.getInstance ())#translate_j3_StreamSource_StreamSource_StreamResult ((new StreamSource.streamSource (xsltFilePath)), (new StreamSource.streamSource (xmlFilePath)), (new StreamResult.streamResult (!outputStream))))))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            raise e
        end)
        end

    method translate_j2_String_String ((xsltFilePath : string), (xmlFilePath : string)) : string =
        begin
        (try
            let outputStream : java_byte_array_output_stream ref = ref ((new java_byte_array_output_stream ())) in ();
            (java_string_of (Obj.repr ((XslHelper.getInstance ())#translate_j3_StreamSource_StreamSource_StreamResult ((new StreamSource.streamSource (xsltFilePath)), (new StreamSource.streamSource (xmlFilePath)), (new StreamResult.streamResult (!outputStream))))))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            raise e
        end)
        end

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.data.tree.dom.AbXslHelper"
  end
let () = java_register_constructor "AbXslHelper" (fun arguments -> Obj.repr (new abXslHelper (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "AbXslHelper.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new abXslHelper ())))


