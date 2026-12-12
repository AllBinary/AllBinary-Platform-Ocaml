(* Generated Code Do Not Modify *)
(* package org.platform.opengl *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import javax.microedition.khronos.opengles.GL10 *)
(* import javax.microedition.lcdui.Image *)
(* import org.allbinary.platform.opengles.PlatformTextureBaseFactory *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "OpenGLTextureFactory.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "OpenGLTextureFactory.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class openGLTextureFactory () =
  object
    inherit PlatformTextureBaseFactory.platformTextureBaseFactory ()
    val mutable gluUtils : OpenGLGLUUtils.openGLGLUUtils = (Obj.magic 0)
    method gluUtils = gluUtils
    method set_gluUtils value' = gluUtils <- value'
    
    

    method load : 'any1 'any4. 'any1 * int * int * 'any4 * int * bool -> unit = fun (_gl, (_target : int), (_level : int), _image, (_border : int), (_flip : bool)) ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end [@@warning "-7-20"]

    initializer
      begin
        gluUtils <- ((OpenGLGLUUtils.getInstance ()) :> OpenGLGLUUtils.openGLGLUUtils);
        ();
        ()
      end
    method jvmBinaryClassName () = "org.platform.opengl.OpenGLTextureFactory"
  end
let () = java_register_constructor "OpenGLTextureFactory" (fun arguments -> Obj.repr (new openGLTextureFactory (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "OpenGLTextureFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new openGLTextureFactory ())))


