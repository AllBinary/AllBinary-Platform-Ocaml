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
(* package org.allbinary.animation.image.sprite *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import javax.microedition.lcdui.Image *)
(* import javax.microedition.lcdui.game.Sprite *)
(* import org.allbinary.animation.Animation *)
(* import org.allbinary.animation.AnimationBehaviorFactory *)
(* import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface *)
(* import org.allbinary.animation.image.BaseImageAnimationFactory *)
(* import org.allbinary.image.sprite.AnimationFactorySpriteScaleUtil *)
(* import org.allbinary.logic.communication.log.ForcedLogUtil *)
(* import org.allbinary.logic.math.PrimitiveIntUtil *)

class allBinarySpriteRotationAnimationFactory (image_arg, (sequenceArray_arg : int array), (width : int), (height : int), (dx : int), (dy : int), (animationBehaviorFactory_arg : AnimationBehaviorFactory.animationBehaviorFactory)) =
  object (self)
    inherit BaseImageAnimationFactory.baseImageAnimationFactory (image_arg, sequenceArray_arg, width, height, dx, dy, animationBehaviorFactory_arg)
    val mutable animationFactorySpriteScaleUtil : AnimationFactorySpriteScaleUtil.animationFactorySpriteScaleUtil = (Obj.magic 0)
    method animationFactorySpriteScaleUtil = animationFactorySpriteScaleUtil
    method set_animationFactorySpriteScaleUtil value' = animationFactorySpriteScaleUtil <- value'
    
    

    method init ((dx : int), (dy : int)) : unit =
        begin
        (self#animationFactoryInitializationVisitor)#set_dx (dx);
        (self#animationFactoryInitializationVisitor)#set_dy (dy)
        end [@@warning "-7"]
    

    method initWH ((dx : int), (dy : int)) : unit =
        begin
        (self#init (dx, dy));
        (self#animationFactoryInitializationVisitor)#set_dx (((self#animationFactoryInitializationVisitor)#dx + ((- (self#animationFactoryInitializationVisitor)#width) / 5)));
        (self#animationFactoryInitializationVisitor)#set_dy (((self#animationFactoryInitializationVisitor)#dy + ((- (self#animationFactoryInitializationVisitor)#height) / 5)))
        end [@@warning "-7"]
    

    method getInstance : 'return. int -> 'return = fun ((_instanceId : int)) ->
        try
        begin
        let sprite : Obj.t ref = ref ((Obj.repr (animationFactorySpriteScaleUtil#createImage ((self#getImage ()), (self#animationFactoryInitializationVisitor)#width, (self#animationFactoryInitializationVisitor)#height, (self#scaleProperties)#scaleWidth, (self#scaleProperties)#scaleHeight)))) in ();
        if (((self#animationFactoryInitializationVisitor)#dx <> 0) || ((self#animationFactoryInitializationVisitor)#dy <> 0)) then begin
            raise (Java_return (Obj.repr ((new AllBinaryAdjustedSpriteRotationAnimation.allBinaryAdjustedSpriteRotationAnimation ((Obj.magic !sprite), (self#getImage ()), (self#animationFactoryInitializationVisitor)#dx, (self#animationFactoryInitializationVisitor)#dy, ((self#animationBehaviorFactory)#getOrCreateInstance ()))))))
        end else begin
            raise (Java_return (Obj.repr ((new AllBinarySpriteRotationAnimation.allBinarySpriteRotationAnimation ((Obj.magic !sprite), (self#getImage ()), ((self#animationBehaviorFactory)#getOrCreateInstance ()))))))
        end
        end
        with Java_return value -> Obj.obj value [@@warning "-7"]
    

    method getInstanceAnimation : 'any1 'return. 'any1 -> 'return = fun (_animationInterface) ->
        begin
        (Obj.magic ((self#getInstance (0))))
        end [@@warning "-7-20"]

    initializer
      begin
        animationFactorySpriteScaleUtil <- ((AnimationFactorySpriteScaleUtil.getInstance ()) :> AnimationFactorySpriteScaleUtil.animationFactorySpriteScaleUtil);
        ();
        (* super(...) is the inherit clause *) ();
        if ((Obj.repr animationBehaviorFactory_arg) == (Obj.repr (AnimationBehaviorFactory.getInstance ()))) then begin
            ignore (ForcedLogUtil.log ("Using default AnimationBehaviorFactory with IndexedAnimationFactory", (Obj.magic self)))
        end
      end
    method jvmBinaryClassName () = "org.allbinary.animation.image.sprite.AllBinarySpriteRotationAnimationFactory"
  end
let () = java_register_constructor "AllBinarySpriteRotationAnimationFactory" (fun arguments -> Obj.repr (new allBinarySpriteRotationAnimationFactory (Obj.obj arguments)))

let rec createWHDY : 'any1 'any4 'return. 'any1 * int * int * 'any4 -> 'return = fun (image, (dx : int), (dy : int), animationBehaviorFactory) ->
        let image = Obj.repr image in
        let animationBehaviorFactory = Obj.repr animationBehaviorFactory in
        begin
        let spriteRotationAnimationFactory : Obj.t ref = ref ((Obj.repr (new allBinarySpriteRotationAnimationFactory ((Obj.magic image), (PrimitiveIntUtil.getArrayInstance ()), ((((Obj.magic image)#getHeight ()) asr 2)), ((((Obj.magic image)#getHeight ()) asr 2)), 0, 0, (Obj.magic animationBehaviorFactory))))) in ();
        ignore ((Obj.magic (!spriteRotationAnimationFactory))#initWH (dx, dy));
        (Obj.magic ((Obj.magic !spriteRotationAnimationFactory)))
        end [@@warning "-20"]

and createWH : 'any1 'any2 'return. 'any1 * 'any2 -> 'return = fun (image, animationBehaviorFactory) ->
        let image = Obj.repr image in
        let animationBehaviorFactory = Obj.repr animationBehaviorFactory in
        begin
        (Obj.magic ((createWHDY ((Obj.magic image), 0, 0, (Obj.magic animationBehaviorFactory)))))
        end [@@warning "-20"]

and createDXY : 'any1 'any4 'return. 'any1 * int * int * 'any4 -> 'return = fun (image, (dx : int), (dy : int), animationBehaviorFactory) ->
        let image = Obj.repr image in
        let animationBehaviorFactory = Obj.repr animationBehaviorFactory in
        begin
        let spriteRotationAnimationFactory : Obj.t ref = ref ((Obj.repr (new allBinarySpriteRotationAnimationFactory ((Obj.magic image), (PrimitiveIntUtil.getArrayInstance ()), ((Obj.magic image)#getHeight ()), ((Obj.magic image)#getHeight ()), 0, 0, (Obj.magic animationBehaviorFactory))))) in ();
        ignore ((Obj.magic (!spriteRotationAnimationFactory))#init (dx, dy));
        (Obj.magic ((Obj.magic !spriteRotationAnimationFactory)))
        end [@@warning "-20"]

and createDXYQ : 'any1 'any4 'return. 'any1 * int * int * 'any4 -> 'return = fun (image, (dx : int), (dy : int), animationBehaviorFactory) ->
        let image = Obj.repr image in
        let animationBehaviorFactory = Obj.repr animationBehaviorFactory in
        begin
        let spriteRotationAnimationFactory : Obj.t ref = ref ((Obj.repr (new allBinarySpriteRotationAnimationFactory ((Obj.magic image), (PrimitiveIntUtil.getArrayInstance ()), ((((Obj.magic image)#getHeight ()) asr 2)), ((((Obj.magic image)#getHeight ()) asr 2)), 0, 0, (Obj.magic animationBehaviorFactory))))) in ();
        ignore ((Obj.magic (!spriteRotationAnimationFactory))#init (dx, dy));
        (Obj.magic ((Obj.magic !spriteRotationAnimationFactory)))
        end [@@warning "-20"]

and createQ : 'any1 'any2 'return. 'any1 * 'any2 -> 'return = fun (image, animationBehaviorFactory) ->
        let image = Obj.repr image in
        let animationBehaviorFactory = Obj.repr animationBehaviorFactory in
        begin
        (Obj.magic ((new allBinarySpriteRotationAnimationFactory ((Obj.magic image), (PrimitiveIntUtil.getArrayInstance ()), ((((Obj.magic image)#getHeight ()) asr 2)), ((((Obj.magic image)#getHeight ()) asr 2)), 0, 0, (Obj.magic animationBehaviorFactory)))))
        end [@@warning "-20"]

and createWHF : 'any1 'any2 'return. 'any1 * 'any2 -> 'return = fun (image, animationBehaviorFactory) ->
        let image = Obj.repr image in
        let animationBehaviorFactory = Obj.repr animationBehaviorFactory in
        begin
        (Obj.magic ((new allBinarySpriteRotationAnimationFactory ((Obj.magic image), (PrimitiveIntUtil.getArrayInstance ()), ((Obj.magic image)#getHeight ()), ((Obj.magic image)#getHeight ()), 0, 0, (Obj.magic animationBehaviorFactory)))))
        end [@@warning "-20"]
let () = java_register_static "AllBinarySpriteRotationAnimationFactory.createWHDY" (fun arguments -> Obj.repr (createWHDY (Obj.obj arguments)))
let () = java_register_static "AllBinarySpriteRotationAnimationFactory.createWH" (fun arguments -> Obj.repr (createWH (Obj.obj arguments)))
let () = java_register_static "AllBinarySpriteRotationAnimationFactory.createDXY" (fun arguments -> Obj.repr (createDXY (Obj.obj arguments)))
let () = java_register_static "AllBinarySpriteRotationAnimationFactory.createDXYQ" (fun arguments -> Obj.repr (createDXYQ (Obj.obj arguments)))
let () = java_register_static "AllBinarySpriteRotationAnimationFactory.createQ" (fun arguments -> Obj.repr (createQ (Obj.obj arguments)))
let () = java_register_static "AllBinarySpriteRotationAnimationFactory.createWHF" (fun arguments -> Obj.repr (createWHF (Obj.obj arguments)))


