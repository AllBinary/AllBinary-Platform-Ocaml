(* Generated Code Do Not Modify *)
(* package org.allbinary.graphics *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.io.InputStream *)
(* import javax.microedition.lcdui.Image *)
(* import android.graphics.Bitmap *)
(* import android.graphics.BitmapFactory *)
(* import java.io.IOException *)
(* import org.allbinary.platform.graphics.PlatformBitmapBaseFactory *)
(* import org.allbinary.platform.graphics.PlatformBitmapBase *)
(* import org.microemu.android.device.AndroidImageInterface *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "OpenGLBitmapFactory.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "OpenGLBitmapFactory.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class openGLBitmapFactory () =
  object
    inherit PlatformBitmapBaseFactory.platformBitmapBaseFactory ()
    val mutable aRGB_8888 : Obj.t = Obj.repr 0
    method aRGB_8888 : 'r. 'r = Obj.magic aRGB_8888
    method set_aRGB_8888 : 'v. 'v -> unit = fun value' -> aRGB_8888 <- Obj.repr value'
    

    method createBitmap_j3 : 'any3 'return. int * int * 'any3 -> 'return = fun ((width : int), (height : int), config) ->
        let config = Obj.repr config in
        begin
        (Obj.magic ((Obj.obj (java_new "OpenGLBitmap" (Obj.repr ((Obj.repr ((Bitmap.createBitmap (width, height, (Obj.magic (Obj.magic config))#bitmapConfig))))))))))
        end [@@warning "-7-20"]
    

    method decodeStream : 'any1 'return. 'any1 -> 'return = fun (inputStream) ->
        let inputStream = Obj.repr inputStream in
        begin
        (Obj.magic ((Obj.obj (java_new "OpenGLBitmap" (Obj.repr ((Obj.repr ((BitmapFactory.decodeStream ((Obj.magic inputStream)))))))))))
        end [@@warning "-7-20"]
    

    method createBitmap : 'any1 'return. 'any1 -> 'return = fun (image) ->
        let image = Obj.repr image in
        begin
        (Obj.magic ((Obj.obj (java_new "OpenGLBitmap" (Obj.repr ((Obj.repr ((((Obj.magic (Obj.magic image)))#getBitmap ())))))))))
        end [@@warning "-7-20"]

    method createBitmap_j1 : 'any1 'return. 'any1 -> 'return = fun (image) ->
        let image = Obj.repr image in
        begin
        (Obj.magic ((Obj.obj (java_new "OpenGLBitmap" (Obj.repr ((Obj.repr ((((Obj.magic (Obj.magic image)))#getBitmap ())))))))))
        end [@@warning "-7-20"]

    initializer
      begin
        aRGB_8888 <- (Obj.repr (Obj.obj (java_new "OpenGLBitmapConfig" (Obj.repr ((Bitmap.get_config ())#aRGB_8888)))));
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.graphics.OpenGLBitmapFactory"
  end [@@warning "-20"]
let () = java_register_constructor "OpenGLBitmapFactory" (fun arguments -> Obj.repr (new openGLBitmapFactory (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "OpenGLBitmapFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new openGLBitmapFactory ())))


