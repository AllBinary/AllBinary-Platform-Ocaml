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
(* import org.allbinary.animation.Animation *)
(* import org.allbinary.animation.AnimationBehaviorFactory *)

class leftToRightImageAnimationFactory (image_arg, (sequenceArray_arg : int array), (dx : int), (dy : int), (animationBehaviorFactory_arg : AnimationBehaviorFactory.animationBehaviorFactory)) =
  object (self)
    inherit BaseImageAnimationFactory.baseImageAnimationFactory (image_arg, sequenceArray_arg, ((Obj.magic image_arg)#getWidth ()), ((Obj.magic image_arg)#getHeight ()), dx, dy, animationBehaviorFactory_arg)
    
    

    method getInstance : 'return. int -> 'return = fun ((_instanceId : int)) ->
        try
        begin
        let scaledImage : Obj.t ref = ref ((Obj.repr ((self#animationFactoryImageScaleUtil)#createImage ((self#getImage ()), (self#animationFactoryInitializationVisitor)#width, (self#animationFactoryInitializationVisitor)#height, (self#scaleProperties)#scaleWidth, (self#scaleProperties)#scaleHeight)))) in ();
        if (((self#animationFactoryInitializationVisitor)#dx <> 0) || ((self#animationFactoryInitializationVisitor)#dy <> 0)) then begin
            ignore ((self#animationFactoryImageScaleUtil)#processAdjust ((Obj.magic self)));
            raise (Java_return (Obj.repr ((new AdjustedLeftToRightImageAnimation.adjustedLeftToRightImageAnimation ((Obj.magic !scaledImage), (self#getSequenceArray ()), (self#animationFactoryInitializationVisitor)#dx, (self#animationFactoryInitializationVisitor)#dy, ((self#animationBehaviorFactory)#getOrCreateInstance ()))))))
        end else begin
            raise (Java_return (Obj.repr ((new LeftToRightImageAnimation.leftToRightImageAnimation ((Obj.magic !scaledImage), (self#getSequenceArray ()), ((self#animationBehaviorFactory)#getOrCreateInstance ()))))))
        end
        end
        with Java_return value -> Obj.obj value [@@warning "-7"]

    initializer
      begin
        ();
        (* super(...) is the inherit clause *) ()
      end
    method jvmBinaryClassName () = "org.allbinary.animation.image.LeftToRightImageAnimationFactory"
  end
let () = java_register_constructor "LeftToRightImageAnimationFactory" (fun arguments -> Obj.repr (new leftToRightImageAnimationFactory (Obj.obj arguments)))


