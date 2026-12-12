(* Generated Code Do Not Modify *)
(* package org.platform.graphics *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.image.opengles.OpenGLImageUtilBase *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "OpenGLImageUtil.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "OpenGLImageUtil.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class openGLImageUtil () =
  object
    inherit OpenGLImageUtilBase.openGLImageUtilBase ()

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.platform.graphics.OpenGLImageUtil"
  end
let () = java_register_constructor "OpenGLImageUtil" (fun arguments -> Obj.repr (new openGLImageUtil (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "OpenGLImageUtil.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new openGLImageUtil ())))


