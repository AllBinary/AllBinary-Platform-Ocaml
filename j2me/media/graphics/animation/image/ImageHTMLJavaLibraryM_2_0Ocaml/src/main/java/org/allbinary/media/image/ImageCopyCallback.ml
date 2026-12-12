(*
 
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
*)
(* Generated Code Do Not Modify *)
(* package org.allbinary.media.image *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import javax.microedition.lcdui.Graphics *)
(* import javax.microedition.lcdui.Image *)
(* import org.allbinary.graphics.Anchor *)
(* import org.allbinary.graphics.color.BasicColor *)
(* import org.allbinary.string.CommonStrings *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.string.StringMaker *)
(* import org.microemu.device.playn.PlaynImage *)
(* import org.microemu.device.ResourceCallbackStrings *)
(* import playn.core.Callback *)
(* import playn.core.Canvas *)
(* import playn.core.CoreImage *)
(* import playn.core.ImageImpl *)
(* import playn.html.HTMLPlaynUtil *)

class imageCopyCallback (jouter : Obj.t) (imageModifierUtil_arg, imageArray_arg, (index_arg : int), image_arg, image3_arg) =
  object (self)
    val mutable imageModifierUtil : Obj.t = Obj.repr 0
    method imageModifierUtil : 'r. 'r = Obj.magic imageModifierUtil
    method set_imageModifierUtil : 'v. 'v -> unit = fun value' -> imageModifierUtil <- Obj.repr value'
    val mutable imageArray : Obj.t = Obj.repr 0
    method imageArray : 'r. 'r = Obj.magic imageArray
    method set_imageArray : 'v. 'v -> unit = fun value' -> imageArray <- Obj.repr value'
    val mutable index : int = 0
    method index = index
    method set_index value' = index <- value'
    val mutable image : Obj.t = Obj.repr 0
    method image : 'r. 'r = Obj.magic image
    method set_image : 'v. 'v -> unit = fun value' -> image <- Obj.repr value'
    val mutable image3 : Obj.t = Obj.repr 0
    method image3 : 'r. 'r = Obj.magic image3
    method set_image3 : 'v. 'v -> unit = fun value' -> image3 <- Obj.repr value'
    
    

    method onSuccess : 'any1. 'any1 -> unit = fun (_resource) ->
        begin
        let logUtil : Obj.t ref = ref ((Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))))) in ();
        let resourceCallbackStrings : Obj.t ref = ref ((Obj.repr (Obj.magic imageModifierUtil)#resourceCallbackStrings)) in ();
        ignore ((Obj.magic (!logUtil))#putF ((java_string_of (Obj.repr ((Obj.magic (!resourceCallbackStrings))#dONE)) ^ ((Obj.magic image)#getName ())), (Obj.magic self), (Obj.magic (!resourceCallbackStrings))#hANDLE_IMAGE));
        ignore ((Obj.magic imageModifierUtil)#copy ((Obj.magic imageArray), index, (Obj.magic image), (Obj.magic image3)))
        end
    

    method onFailure ((e : exn)) : unit =
        begin
        let logUtil : Obj.t ref = ref ((Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))))) in ();
        let resourceCallbackStrings : Obj.t ref = ref ((Obj.repr (Obj.magic imageModifierUtil)#resourceCallbackStrings)) in ();
        ignore ((Obj.magic (!logUtil))#put ((java_string_of (Obj.repr ((((new StringMaker.stringMaker ())#append ((Obj.magic imageModifierUtil)#commonStrings#eXCEPTION_LABEL))#append ((Obj.magic (!resourceCallbackStrings))#eRROR))#append (((Obj.magic image)#getName ()))))), (Obj.magic self), (Obj.magic (!resourceCallbackStrings))#hANDLE_IMAGE, e))
        end

    initializer
      begin
        ();
        imageModifierUtil <- Obj.repr (imageModifierUtil_arg);
        imageArray <- Obj.repr (imageArray_arg);
        index <- index_arg;
        image <- Obj.repr (image_arg);
        image3 <- Obj.repr (image3_arg)
      end
    method jvmBinaryClassName () = "org.allbinary.media.image.ImageModifierUtil$ImageCopyCallback"
  end [@@warning "-20"]
let () = java_register_constructor "ImageCopyCallback" (fun arguments -> Obj.repr (new imageCopyCallback (Obj.repr 0) (Obj.obj arguments)))


