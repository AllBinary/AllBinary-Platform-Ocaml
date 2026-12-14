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
(* package org.allbinary.animation.image *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import javax.microedition.khronos.opengles.GL *)
(* import javax.microedition.lcdui.Graphics *)
(* import javax.microedition.lcdui.Image *)
(* import org.allbinary.animation.AnimationBehavior *)
(* import org.allbinary.animation.IndexedAnimation *)
(* import org.allbinary.animation.NullRotationAnimationFactory *)
(* import org.allbinary.animation.RotationAnimation *)
(* import org.allbinary.graphics.color.BasicColor *)
(* import org.allbinary.image.ImageCache *)
(* import org.allbinary.image.ImageCacheFactory *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.math.AngleFactory *)
(* import org.allbinary.math.AngleInfo *)
(* import org.allbinary.string.CommonSeps *)
(* import org.allbinary.logic.string.StringMaker *)
(* import org.allbinary.media.ScaleProperties *)
(* import org.allbinary.util.CircularIndexUtil *)

class actualRotationAnimation (jcaptured : (string * Obj.t) list) (lazyImageRotationAnimation_arg) =
  object (self)
    inherit RotationAnimation.rotationAnimation ((AngleInfo.getInstance ((AngleFactory.getInstance ())#qUARTER_TOTAL_ANGLE)), (CircularIndexUtil.createInstance (4)), (Obj.magic (Stdlib.List.assoc "animationBehavior" jcaptured)))
    val mutable lazyImageRotationAnimation : Obj.t = Obj.repr 0
    method lazyImageRotationAnimation : 'r. 'r = Obj.magic lazyImageRotationAnimation
    method set_lazyImageRotationAnimation : 'v. 'v -> unit = fun value' -> lazyImageRotationAnimation <- Obj.repr value'
    val mutable index : int = 0
    method index = index
    method set_index value' = index <- value'
    
    

    method setFrame ((index_arg : int)) : unit =
        begin
        index <- index_arg
        end [@@warning "-7"]
    

    method getFrame () : int =
        begin
        index
        end [@@warning "-7"]
    

    method paintXY : 'any1. 'any1 * int * int -> unit = fun (_graphics, (_x : int), (_y : int)) ->
        begin
        (try
            ignore ((Obj.magic (Allbinary_java_null.java_non_null "ImageCacheFactory.getInstance" (java_call_static "ImageCacheFactory.getInstance" (Obj.repr ()))))#insertFirst ((Obj.magic self)));
            ignore ((Obj.magic lazyImageRotationAnimation)#set_animation ((Obj.magic lazyImageRotationAnimation)#nULL_INDEX_ANIMATION))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            let logUtil : Obj.t ref = ref ((Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))))) in ();
            ignore ((Obj.magic (!logUtil))#put ((self#commonStrings)#eXCEPTION, (Obj.magic self), (self#commonStrings)#pROCESS, e))
        end)
        end [@@warning "-7-20"]
    

    method paintThreedXYZ : 'any1. 'any1 * int * int * int -> unit = fun (_graphics, (_x : int), (_y : int), (_z : int)) ->
        begin
        (try
            ignore ((Obj.magic (Allbinary_java_null.java_non_null "ImageCacheFactory.getInstance" (java_call_static "ImageCacheFactory.getInstance" (Obj.repr ()))))#insertFirst ((Obj.magic self)));
            ignore ((Obj.magic lazyImageRotationAnimation)#set_animation ((Obj.magic lazyImageRotationAnimation)#nULL_INDEX_ANIMATION))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            let logUtil : Obj.t ref = ref ((Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))))) in ();
            ignore ((Obj.magic (!logUtil))#put ((self#commonStrings)#eXCEPTION, (Obj.magic self), (self#commonStrings)#pROCESS, e))
        end)
        end [@@warning "-7-20"]

    initializer
      begin
        ();
        (* super(...) is the inherit clause *) ();
        lazyImageRotationAnimation <- Obj.repr (lazyImageRotationAnimation_arg)
      end
    method jvmBinaryClassName () = "org.allbinary.animation.image.ActualRotationAnimation"
  end [@@warning "-20"]
let () = java_register_constructor "ActualRotationAnimation" (fun arguments -> Obj.repr (new actualRotationAnimation [] (Obj.obj arguments)))


