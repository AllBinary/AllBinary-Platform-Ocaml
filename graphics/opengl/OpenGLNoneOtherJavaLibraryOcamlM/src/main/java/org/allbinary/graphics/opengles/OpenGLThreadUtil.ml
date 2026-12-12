(* Generated Code Do Not Modify *)
(* package org.allbinary.graphics.opengles *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "OpenGLThreadUtil.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "OpenGLThreadUtil.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class openGLThreadUtil () =
  object
    

    method set : 'any1. 'any1 -> unit = fun (_glSurfaceView) ->
        begin
        ()
        end
    

    method onPause () : unit =
        begin
        ()
        end
    

    method onResume () : unit =
        begin
        ()
        end

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.graphics.opengles.OpenGLThreadUtil"
  end
let () = java_register_constructor "OpenGLThreadUtil" (fun arguments -> Obj.repr (new openGLThreadUtil (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "OpenGLThreadUtil.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new openGLThreadUtil ())))


