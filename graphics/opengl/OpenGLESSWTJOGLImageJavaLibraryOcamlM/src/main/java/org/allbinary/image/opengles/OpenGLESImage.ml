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
(* import javax.microedition.lcdui.OpenGLESPostLoadPlatformImage *)
(* import javax.microedition.lcdui.PostLoadImageProcessor *)
(* import org.allbinary.graphics.GraphicsStrings *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.string.StringMaker *)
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
  object (self)
    inherit Image.image (((Obj.magic image)#getName ()), (PostLoadImageProcessor.get_nULL_POST_LOAD_IMAGE_PROCESSOR ()))
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable commonStrings : CommonStrings.commonStrings = (Obj.magic 0)
    method commonStrings = commonStrings
    method set_commonStrings value' = commonStrings <- value'
    val mutable textureFactory : PlatformTextureBaseFactory.platformTextureBaseFactory = (Obj.magic 0)
    method textureFactory = textureFactory
    method set_textureFactory value' = textureFactory <- value'
    val mutable openGLBitmap : Obj.t = Obj.repr 0
    method openGLBitmap : 'r. 'r = Obj.magic openGLBitmap
    method set_openGLBitmap : 'v. 'v -> unit = fun value' -> openGLBitmap <- Obj.repr value'
    val mutable imageProcessor : Obj.t = Obj.repr 0
    method imageProcessor : 'r. 'r = Obj.magic imageProcessor
    method set_imageProcessor : 'v. 'v -> unit = fun value' -> imageProcessor <- Obj.repr value'
    val mutable openGLESImageTranslate : Obj.t = Obj.repr 0
    method openGLESImageTranslate : 'r. 'r = Obj.magic openGLESImageTranslate
    method set_openGLESImageTranslate : 'v. 'v -> unit = fun value' -> openGLESImageTranslate <- Obj.repr value'
    val mutable openGLESImageProperties : Obj.t = Obj.repr 0
    method openGLESImageProperties : 'r. 'r = Obj.magic openGLESImageProperties
    method set_openGLESImageProperties : 'v. 'v -> unit = fun value' -> openGLESImageProperties <- Obj.repr value'
    
    

    method getHeight () : int =
        begin
        (int_of_float (((((Obj.magic openGLBitmap)#getHeight ()) *. (Obj.magic openGLESImageProperties)#scaleY2))))
        end [@@warning "-7"]
    

    method getWidth () : int =
        begin
        (int_of_float (((((Obj.magic openGLBitmap)#getWidth ()) *. (Obj.magic openGLESImageProperties)#scaleX2))))
        end [@@warning "-7"]
    

    method set : 'any1. 'any1 -> unit = fun (_gl) ->
        begin
        raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr (commonStrings#nOT_IMPLEMENTED)))
        end [@@warning "-7-20"]
    

    method initTexture : 'any1. 'any1 -> bool = fun (gl) ->
        let gl = Obj.repr gl in
        try
        begin
        if (not ((Obj.obj (get_texture2dList ()) : BasicArrayList.basicArrayList)#contains ((Obj.magic self)))) then begin
            ignore ((Obj.obj (get_texture2dList ()) : BasicArrayList.basicArrayList)#add ((Obj.magic self)));
            let textures : int array ref = ref ((Array.make (1) 0)) in ();
            ignore ((Obj.magic gl)#glEnable ((Obj.magic (java_call_static "GL10.get_gL_TEXTURE_2D" (Obj.repr ())))));
            if ((Obj.magic openGLESImageProperties)#textureID <> (- 1)) then begin
                !textures.(0) <- (Obj.magic openGLESImageProperties)#textureID;
                ignore ((Obj.magic gl)#glDeleteTextures (1, !textures, 0))
            end;
            ignore ((Obj.magic gl)#glGenTextures (1, !textures, 0));
            ignore ((Obj.magic openGLESImageProperties)#set_textureID (!textures.(0)));
            ignore ((Obj.magic gl)#glBindTexture ((Obj.magic (java_call_static "GL10.get_gL_TEXTURE_2D" (Obj.repr ()))), (Obj.magic openGLESImageProperties)#textureID));
            ignore ((Obj.magic gl)#glTexParameterf ((Obj.magic (java_call_static "GL10.get_gL_TEXTURE_2D" (Obj.repr ()))), (Obj.magic (java_call_static "GL10.get_gL_TEXTURE_MIN_FILTER" (Obj.repr ()))), (Obj.magic (java_call_static "GL10.get_gL_NEAREST" (Obj.repr ())))));
            ignore ((Obj.magic gl)#glTexParameterf ((Obj.magic (java_call_static "GL10.get_gL_TEXTURE_2D" (Obj.repr ()))), (Obj.magic (java_call_static "GL10.get_gL_TEXTURE_WRAP_S" (Obj.repr ()))), (Obj.magic (java_call_static "GL10.get_gL_CLAMP_TO_EDGE" (Obj.repr ())))));
            ignore ((Obj.magic gl)#glTexParameterf ((Obj.magic (java_call_static "GL10.get_gL_TEXTURE_2D" (Obj.repr ()))), (Obj.magic (java_call_static "GL10.get_gL_TEXTURE_WRAP_T" (Obj.repr ()))), (Obj.magic (java_call_static "GL10.get_gL_CLAMP_TO_EDGE" (Obj.repr ())))));
            raise (Java_return (Obj.repr (true)))
        end;
        false
        end
        with Java_return value -> Obj.obj value [@@warning "-7-20"]
    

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
    

    method toString () : string =
        begin
        let graphicsStrings : GraphicsStrings.graphicsStrings ref = ref (((GraphicsStrings.getInstance ()) :> GraphicsStrings.graphicsStrings)) in ();
        (java_string_of (Obj.repr (((((new StringMaker.stringMaker ())#append ((self#getName ())))#append (("Object@" ^ string_of_int (Oo.id self))))#append ((!graphicsStrings)#oPACITY))#appendfloat ((Obj.magic openGLESImageProperties)#alphaf))))
        end [@@warning "-7"]

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        commonStrings <- ((CommonStrings.getInstance ()) :> CommonStrings.commonStrings);
        imageProcessor <- (Obj.repr (Obj.magic (java_call_static "OpenGLESImageProcessor.getInstance" (Obj.repr ()))));
        openGLESImageTranslate <- (Obj.repr (Obj.magic (java_call_static "OpenGLESImageTranslate.getInstance" (Obj.repr ()))));
        openGLESImageProperties <- (Obj.repr (Obj.obj (java_new "OpenGLESImageProperties" (Obj.repr ()))));
        ();
        (* super(...) is the inherit clause *) ();
        openGLBitmap <- Obj.repr (((Obj.magic bitmapFactory)#createBitmap (image)));
        textureFactory <- textureFactory_arg;
        ignore ((Obj.magic (Allbinary_java_null.java_non_null "OpenGLImageCacheFactory.getInstance" (java_call_static "OpenGLImageCacheFactory.getInstance" (Obj.repr ()))))#init ((Obj.magic self)));
        (self#set_platformImage) ((OpenGLESPostLoadPlatformImage.getInstance ()))
      end
    method jvmBinaryClassName () = "org.allbinary.image.opengles.OpenGLESImage"
  end [@@warning "-20"]
let () = java_register_constructor "OpenGLESImage" (fun arguments -> Obj.repr (new openGLESImage (Obj.obj arguments)))

let () = nULL_OPENGL_IMAGE_cell := lazy (Obj.repr ((new openGLESImage ((NullImage.get_nULL_IMAGE ()), (Obj.magic (java_call_static "PlatformBitmapBaseFactory.get_nULL_PLATFORM_BITMAP_BASE_FACTORY" (Obj.repr ()))), (PlatformTextureBaseFactory.get_nULL_PLATFORM_TEXTURE_BASE_FACTORY ())))))

let () = texture2dList_cell := lazy (Obj.repr ((new BasicArrayListD.basicArrayListD ())))


