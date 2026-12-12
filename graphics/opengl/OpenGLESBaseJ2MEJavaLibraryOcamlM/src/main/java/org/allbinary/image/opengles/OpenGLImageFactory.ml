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
(* package org.allbinary.image.opengles *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import javax.microedition.lcdui.Image *)
(* import org.allbinary.platform.graphics.PlatformBitmapBaseFactory *)
(* import org.allbinary.platform.opengles.PlatformTextureBaseFactory *)

let nULL_OPENGL_IMAGE_FACTORY_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_nULL_OPENGL_IMAGE_FACTORY : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !nULL_OPENGL_IMAGE_FACTORY_cell with Lazy.Undefined -> java_null)
let set_nULL_OPENGL_IMAGE_FACTORY value' = nULL_OPENGL_IMAGE_FACTORY_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "OpenGLImageFactory.get_nULL_OPENGL_IMAGE_FACTORY" (fun _ -> Obj.repr (get_nULL_OPENGL_IMAGE_FACTORY ()))
let () = java_register_static "OpenGLImageFactory.set_nULL_OPENGL_IMAGE_FACTORY" (fun value' -> set_nULL_OPENGL_IMAGE_FACTORY value'; Obj.repr ())
class openGLImageFactory () =
  object
    

    method getInstance : 'any1 'any2 'any3 'return. 'any1 * 'any2 * 'any3 -> 'return = fun (_image, _bitmapFactory, _textureFactory) ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end [@@warning "-20"]

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.image.opengles.OpenGLImageFactory"
  end
let () = java_register_constructor "OpenGLImageFactory" (fun arguments -> Obj.repr (new openGLImageFactory (Obj.obj arguments)))

let () = nULL_OPENGL_IMAGE_FACTORY_cell := lazy (Obj.repr ((new openGLImageFactory ())))


