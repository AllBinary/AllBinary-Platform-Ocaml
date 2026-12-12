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
(* import javax.microedition.lcdui.Graphics *)
(* import javax.microedition.lcdui.Image *)
(* import javax.microedition.lcdui.game.Sprite *)
(* import org.allbinary.animation.AnimationBehavior *)
(* import org.allbinary.graphics.Anchor *)

class leftToRightImageAnimation (image_arg, (sequenceArray_arg : int array), (animationBehavior : AnimationBehavior.animationBehavior)) =
  object (self)
    inherit ImageSegmentAnimation.imageSegmentAnimation (image_arg, sequenceArray_arg, animationBehavior) as super
    val mutable currentWidth : int = 0
    method currentWidth = currentWidth
    method set_currentWidth value' = currentWidth <- value'
    val mutable anchor : int = 0
    method anchor = anchor
    method set_anchor value' = anchor <- value'
    
    

    method nextFrame () : unit =
        begin
        if ((self#getSequence ()).(0) == (- 1)) then begin
            ignore (super#previousFrame ())
        end else begin
            ignore (super#nextFrame ())
        end;
        (self#update ())
        end [@@warning "-7"]
    

    method previousFrame () : unit =
        begin
        if ((self#getSequence ()).(0) == (- 1)) then begin
            ignore (super#nextFrame ())
        end else begin
            ignore (super#previousFrame ())
        end;
        (self#update ())
        end [@@warning "-7"]
    

    method setFrame ((index : int)) : unit =
        begin
        ignore (super#setFrame (index));
        (self#update ())
        end [@@warning "-7"]
    

    method update () : unit =
        begin
        currentWidth <- (((self#getDrawWidth ()) * (self#getFrame ())) / (self#getSize ()))
        end [@@warning "-7"]
    

    method paintXY : 'any1. 'any1 * int * int -> unit = fun (graphics, (x : int), (y : int)) ->
        let graphics = Obj.repr graphics in
        begin
        ignore ((Obj.magic graphics)#drawRegion ((self#getImage ()), (self#getStartX ()), (self#getStartY ()), currentWidth, (self#getDrawHeight ()), (Obj.magic (java_call_static "Sprite.get_tRANS_NONE" (Obj.repr ()))), x, y, anchor))
        end [@@warning "-7-20"]

    initializer
      begin
        anchor <- (Anchor.get_tOP_LEFT ());
        ();
        (* super(...) is the inherit clause *) ();
        currentWidth <- 0;
        if ((self#getSequence ()).(0) == (- 1)) then begin
            (self#setFrame (((self#getSize ()) - 1)))
        end
      end
    method jvmBinaryClassName () = "org.allbinary.animation.image.LeftToRightImageAnimation"
  end
let () = java_register_constructor "LeftToRightImageAnimation" (fun arguments -> Obj.repr (new leftToRightImageAnimation (Obj.obj arguments)))


