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
(* package org.allbinary.logic.java.exception *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.io.ByteArrayOutputStream *)
(* import java.io.PrintStream *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "ExceptionUtil.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "ExceptionUtil.set_instance" (fun value' -> set_instance value'; Obj.repr ())
let pRETEND_EXCEPTION_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_pRETEND_EXCEPTION : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !pRETEND_EXCEPTION_cell with Lazy.Undefined -> java_null)
let set_pRETEND_EXCEPTION value' = pRETEND_EXCEPTION_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "ExceptionUtil.get_pRETEND_EXCEPTION" (fun _ -> Obj.repr (get_pRETEND_EXCEPTION ()))
let () = java_register_static "ExceptionUtil.set_pRETEND_EXCEPTION" (fun value' -> set_pRETEND_EXCEPTION value'; Obj.repr ())
class exceptionUtil () =
  object
    val mutable nONE : string = ""
    method nONE = nONE
    method set_nONE value' = nONE <- value'
    
    

    method getStackTrace ((e : exn)) : string =
        try
        begin
        if ((Obj.repr (e)) != (Obj.repr ((Obj.magic 0)))) then begin
            let byteArrayOutputStream : java_byte_array_output_stream ref = ref ((new java_byte_array_output_stream ())) in ();
            let printStream : java_print_stream ref = ref (((Obj.obj (java_new "PrintStream" (Obj.repr (!byteArrayOutputStream)))) :> java_print_stream)) in ();
            ignore (java_print_stack_trace e (!printStream));
            let output : string ref = ref ((java_string_of (Obj.repr (!byteArrayOutputStream)))) in ();
            raise (Java_return (Obj.repr ((java_string_of (Obj.repr (!output))))))
        end;
        nONE
        end
        with Java_return value -> Obj.obj value

    initializer
      begin
        nONE <- "No Stack Trace";
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.java.exception.ExceptionUtil"
  end
let () = java_register_constructor "ExceptionUtil" (fun arguments -> Obj.repr (new exceptionUtil (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "ExceptionUtil.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new exceptionUtil ())))

let () = pRETEND_EXCEPTION_cell := lazy (Obj.repr ((Allbinary_java_exception.java_exception "Exception" (Obj.repr ("Not Really An Exception")))))


