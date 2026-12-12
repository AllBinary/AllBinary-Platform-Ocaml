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
(* package org.allbinary.animation *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import javax.microedition.lcdui.Graphics *)
(* import org.allbinary.graphics.color.BasicColorFactory *)

class colorLessVectorAnimation ((currentPoints_arg : int array array array), (animationBehavior : AnimationBehavior.animationBehavior)) =
  object (self)
    inherit VectorAnimation.vectorAnimation (currentPoints_arg, (BasicColorFactory.getInstance ())#wHITE, animationBehavior)
    
    

    method paintXY : 'any1. 'any1 * int * int -> unit = fun (graphics, (x : int), (y : int)) ->
        let graphics = Obj.repr graphics in
        begin
        ignore (self#paintVectors ((Obj.magic graphics), x, y))
        end [@@warning "-7-20"]

    initializer
      begin
        ();
        (* super(...) is the inherit clause *) ()
      end
    method jvmBinaryClassName () = "org.allbinary.animation.ColorLessVectorAnimation"
  end
let () = java_register_constructor "ColorLessVectorAnimation" (fun arguments -> Obj.repr (new colorLessVectorAnimation (Obj.obj arguments)))


