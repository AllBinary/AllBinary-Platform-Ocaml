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
(* import javax.microedition.khronos.opengles.GL *)
(* import javax.microedition.khronos.opengles.GL10 *)
(* import javax.microedition.lcdui.Image *)
(* import javax.microedition.lcdui.NullImage *)
(* import org.allbinary.platform.graphics.PlatformBitmapBase *)
(* import org.allbinary.platform.graphics.PlatformBitmapBaseFactory *)
(* import org.allbinary.platform.opengles.PlatformTextureBaseFactory *)
(* import org.allbinary.string.CommonStrings *)
(* import org.allbinary.util.BasicArrayList *)
(* import org.allbinary.util.BasicArrayListD *)

let nULL_OPENGL_IMAGE_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_nULL_OPENGL_IMAGE : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !nULL_OPENGL_IMAGE_cell with Lazy.Undefined -> java_null)
let set_nULL_OPENGL_IMAGE value' = nULL_OPENGL_IMAGE_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "OpenGLESImage.get_nULL_OPENGL_IMAGE" (fun _ -> Obj.repr (get_nULL_OPENGL_IMAGE ()))
let () = java_register_static "OpenGLESImage.set_nULL_OPENGL_IMAGE" (fun value' -> set_nULL_OPENGL_IMAGE value'; Obj.repr ())
let texture2dList_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_texture2dList : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !texture2dList_cell with Lazy.Undefined -> java_null)
let set_texture2dList value' = texture2dList_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "OpenGLESImage.get_texture2dList" (fun _ -> Obj.repr (get_texture2dList ()))
let () = java_register_static "OpenGLESImage.set_texture2dList" (fun value' -> set_texture2dList value'; Obj.repr ())
let tYPE : int = 4
let get_tYPE () = tYPE
let () = java_register_static "OpenGLESImage.get_tYPE" (fun _ -> Obj.repr (get_tYPE ()))
class openGLESImage (image, bitmapFactory, (textureFactory_arg : PlatformTextureBaseFactory.platformTextureBaseFactory)) =
  object
    inherit Image.image ()
    val mutable commonStrings : CommonStrings.commonStrings = (Obj.magic 0)
    method commonStrings = commonStrings
    method set_commonStrings value' = commonStrings <- value'
    val mutable textureFactory : PlatformTextureBaseFactory.platformTextureBaseFactory = (Obj.magic 0)
    method textureFactory = textureFactory
    method set_textureFactory value' = textureFactory <- value'
    val mutable openGLBitmap : Obj.t = Obj.repr 0
    method openGLBitmap : 'r. 'r = Obj.magic openGLBitmap
    method set_openGLBitmap : 'v. 'v -> unit = fun value' -> openGLBitmap <- Obj.repr value'
    val mutable openGLESImageProperties : Obj.t = Obj.repr 0
    method openGLESImageProperties : 'r. 'r = Obj.magic openGLESImageProperties
    method set_openGLESImageProperties : 'v. 'v -> unit = fun value' -> openGLESImageProperties <- Obj.repr value'
    val mutable imageProcessor : Obj.t = Obj.repr 0
    method imageProcessor : 'r. 'r = Obj.magic imageProcessor
    method set_imageProcessor : 'v. 'v -> unit = fun value' -> imageProcessor <- Obj.repr value'
    val mutable openGLESImageTranslate : Obj.t = Obj.repr 0
    method openGLESImageTranslate : 'r. 'r = Obj.magic openGLESImageTranslate
    method set_openGLESImageTranslate : 'v. 'v -> unit = fun value' -> openGLESImageTranslate <- Obj.repr value'
    
    

    method set : 'any1. 'any1 -> unit = fun (_gl) ->
        begin
        raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr (commonStrings#nOT_IMPLEMENTED)))
        end [@@warning "-7-20"]
    

    method initTexture : 'any1. 'any1 -> bool = fun (_gl) ->
        begin
        false
        end [@@warning "-7-20"]
    

    method drawRegion : 'any1. 'any1 * int * float * float * float * float * int * int * int -> unit = fun (_gl, (_viewHeight : int), (_x_src : float), (_y_src : float), (_width : float), (_height : float), (_x : int), (_y : int), (_z : int)) ->
        begin
        ()
        end [@@warning "-7-20"]
    

    method draw : 'any1. 'any1 * int * int * int -> unit = fun (_gl, (_x : int), (_y : int), (_z : int)) ->
        begin
        ()
        end [@@warning "-7-20"]
    

    method getType () : int =
        begin
        tYPE
        end [@@warning "-7"]

    initializer
      begin
        commonStrings <- ((CommonStrings.getInstance ()) :> CommonStrings.commonStrings);
        openGLESImageProperties <- (Obj.repr (Obj.obj (java_new "OpenGLESImageProperties" (Obj.repr ()))));
        imageProcessor <- (Obj.repr (Obj.magic (java_call_static "OpenGLESImageProcessor.getInstance" (Obj.repr ()))));
        openGLESImageTranslate <- (Obj.repr (Obj.magic (java_call_static "OpenGLESImageTranslate.getInstance" (Obj.repr ()))));
        ();
        openGLBitmap <- Obj.repr (((Obj.magic bitmapFactory)#createBitmap (image)));
        textureFactory <- textureFactory_arg
      end
    method jvmBinaryClassName () = "org.allbinary.image.opengles.OpenGLESImage"
  end [@@warning "-20"]
let () = java_register_constructor "OpenGLESImage" (fun arguments -> Obj.repr (new openGLESImage (Obj.obj arguments)))

let () = nULL_OPENGL_IMAGE_cell := lazy (Obj.repr ((new openGLESImage ((NullImage.get_nULL_IMAGE ()), (Obj.magic (java_call_static "PlatformBitmapBaseFactory.get_nULL_PLATFORM_BITMAP_BASE_FACTORY" (Obj.repr ()))), (PlatformTextureBaseFactory.get_nULL_PLATFORM_TEXTURE_BASE_FACTORY ())))))

let () = texture2dList_cell := lazy (Obj.repr ((new BasicArrayListD.basicArrayListD ())))


