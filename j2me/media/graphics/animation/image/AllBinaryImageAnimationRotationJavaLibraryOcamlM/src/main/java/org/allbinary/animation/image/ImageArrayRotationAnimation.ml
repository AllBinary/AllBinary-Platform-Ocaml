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
(* package org.allbinary.animation.image *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import javax.microedition.lcdui.Image *)
(* import org.allbinary.animation.AnimationBehavior *)
(* import org.allbinary.math.AngleInfo *)

class imageArrayRotationAnimation (imageArray_arg, (angleInfo_arg : AngleInfo.angleInfo), (totalAngle : int), (animationBehavior : AnimationBehavior.animationBehavior)) =
  object (self)
    inherit ImageArrayBaseRotationAnimation.imageArrayBaseRotationAnimation (imageArray_arg, angleInfo_arg, animationBehavior) as super
    val mutable expectedTotalFrames : int = 0
    method expectedTotalFrames = expectedTotalFrames
    method set_expectedTotalFrames value' = expectedTotalFrames <- value'
    
    

    method initImageArray : 'any1 'any2. 'any1 * 'any2 * int -> unit = fun (_imageArray, _angleInfo, (totalAngle : int)) ->
        begin
        expectedTotalFrames <- (totalAngle / (((self#angleInfo)#getAngleIncrementInfo ())#getAngleIncrement ()));
        ignore ((self#angleInfo)#adjustAngle (0));
        if (expectedTotalFrames <> (self#getSize ())) then begin
            raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr ("Wrong Number of Frames")))
        end
        end [@@warning "-7-20"]
    

    method setImageArray : 'any1. 'any1 -> unit = fun (imageArray) ->
        let imageArray = Obj.repr imageArray in
        begin
        ignore (super#setImageArray ((Obj.magic imageArray)));
        ignore ((self#angleInfo)#adjustAngle (0))
        end [@@warning "-7-20"]

    initializer
      begin
        ();
        (* super(...) is the inherit clause *) ();
        (self#initImageArray (imageArray_arg, angleInfo_arg, totalAngle))
      end
    method jvmBinaryClassName () = "org.allbinary.animation.image.ImageArrayRotationAnimation"
  end
let () = java_register_constructor "ImageArrayRotationAnimation" (fun arguments -> Obj.repr (new imageArrayRotationAnimation (Obj.obj arguments)))

let createAnimation : 'any1 'any2 'return. 'any1 * 'any2 -> 'return = fun (anyType, animationBehavior) ->
        let anyType = Obj.repr anyType in
        let animationBehavior = Obj.repr animationBehavior in
        begin
        let imageRotationAnimationInfo : ImageArrayRotationAnimationInfo.imageArrayRotationAnimationInfo ref = ref (((Obj.magic anyType) :> ImageArrayRotationAnimationInfo.imageArrayRotationAnimationInfo)) in ();
        (Obj.magic ((new imageArrayRotationAnimation (((!imageRotationAnimationInfo)#getImageArray ()), ((!imageRotationAnimationInfo)#getAngleInfoP ()), ((!imageRotationAnimationInfo)#getTotalAngle ()), (Obj.magic animationBehavior)))))
        end [@@warning "-20"]
let () = java_register_static "ImageArrayRotationAnimation.createAnimation" (fun arguments -> Obj.repr (createAnimation (Obj.obj arguments)))


