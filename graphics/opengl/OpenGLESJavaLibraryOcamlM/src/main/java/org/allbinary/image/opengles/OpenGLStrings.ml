(* Generated Code Do Not Modify *)
(* package org.allbinary.image.opengles *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "OpenGLStrings.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "OpenGLStrings.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class openGLStrings () =
  object
    val mutable gL_ERROR_LABEL : string = ""
    method gL_ERROR_LABEL = gL_ERROR_LABEL
    method set_gL_ERROR_LABEL value' = gL_ERROR_LABEL <- value'
    val mutable sET : string = ""
    method sET = sET
    method set_sET value' = sET <- value'

    initializer
      begin
        gL_ERROR_LABEL <- "GLError: ";
        sET <- "set(GL10)";
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.image.opengles.OpenGLStrings"
  end
let () = java_register_constructor "OpenGLStrings" (fun arguments -> Obj.repr (new openGLStrings (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "OpenGLStrings.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new openGLStrings ())))


