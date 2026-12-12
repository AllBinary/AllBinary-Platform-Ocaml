(* Generated Code Do Not Modify *)
(* package org.platform.opengl *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.nio.ByteBuffer *)
(* import javax.microedition.khronos.opengles.GL10 *)
(* import org.allbinary.graphics.OpenGLBitmap *)
(* import org.allbinary.image.opengles.OpenGLESImage *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "OpenGLGLUUtils.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "OpenGLGLUUtils.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class openGLGLUUtils () =
  object
    

    method makeByteBuffer : 'any1 'return. 'any1 * bool -> 'return = fun (_bmp, (_flip : bool)) ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end [@@warning "-20"]
    

    method texImage2D : 'any1 'any6. 'any1 * string * int * int * bool * 'any6 * int * bool -> unit = fun (_gl, (_glVersion : string), (_target : int), (_level : int), (_generateMipMap : bool), _openGLESImage, (_border : int), (_flip : bool)) ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end [@@warning "-20"]

    method texImage2D_j8_GL10_String_int_int_boolean_OpenGLESImage_int_boolean : 'any1 'any6. 'any1 * string * int * int * bool * 'any6 * int * bool -> unit = fun (_gl, (_glVersion : string), (_target : int), (_level : int), (_generateMipMap : bool), _openGLESImage, (_border : int), (_flip : bool)) ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end [@@warning "-20"]
    

    method texImage2D_j8_GL10_String_int_int_boolean_OpenGLBitmap_int_boolean : 'any1 'any6. 'any1 * string * int * int * bool * 'any6 * int * bool -> unit = fun (_gl, (_glVersion : string), (_target : int), (_level : int), (_generateMipMap : bool), _bitmap, (_border : int), (_flip : bool)) ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end [@@warning "-20"]

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.platform.opengl.OpenGLGLUUtils"
  end
let () = java_register_constructor "OpenGLGLUUtils" (fun arguments -> Obj.repr (new openGLGLUUtils (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "OpenGLGLUUtils.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new openGLGLUUtils ())))


