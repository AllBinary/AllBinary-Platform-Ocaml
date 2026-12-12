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
(* package org.allbinary.input.motion.button *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.animation.Animation *)
(* import org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory *)
(* import org.allbinary.graphics.CellPosition *)
(* import org.allbinary.graphics.GPoint *)
(* import org.allbinary.graphics.PointFactory *)
(* import org.allbinary.graphics.Rectangle *)

class fullTouchButton ((touchButtonInput_arg : TouchButtonInput.touchButtonInput), (animationInterface_arg : Animation.animation), (hintAnimationInterface_arg : Animation.animation), (rawRectangle_arg : Rectangle.rectangle), (cellPosition : CellPosition.cellPosition), (xBorder_arg : int), (yBorder_arg : int)) =
  object (self)
    inherit TouchButton.touchButton (touchButtonInput_arg, animationInterface_arg, hintAnimationInterface_arg, rawRectangle_arg, cellPosition, xBorder_arg, yBorder_arg)
    
    

    method updateRectangle () : unit =
        begin
        (try
            let pointFactory : PointFactory.pointFactory ref = ref (((PointFactory.getInstance ()) :> PointFactory.pointFactory)) in ();
            let x : int ref = ref ((((self#rawRectangle)#getWidth ()) * ((self#cellPositionP)#getColumn ()))) in ();
            let y : int ref = ref ((((self#rawRectangle)#getHeight ()) * ((self#cellPositionP)#getRow ()))) in ();
            (self#set_rectangleP) (Obj.magic ((new Rectangle.rectangle (((!pointFactory)#createXY (!x, !y)), (((self#rawRectangle)#getWidth ()) + ((2 * (self#xBorder)))), (((self#rawRectangle)#getHeight ()) + ((2 * (self#yBorder))))))));
            let point : GPoint.gPoint ref = ref ((((self#rectangleP)#getPoint ()) :> GPoint.gPoint)) in ();
            (self#set_animationX) ((((!point)#getX ()) + (self#xBorder)));
            (self#set_animationY) ((((!point)#getY ()) + (self#yBorder)));
            (self#set_hintAnimationY) ((((self#animationY) - ((self#rectangleP)#getHeight ())) asr 1))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            ignore ((self#logUtil)#put ((self#commonStrings)#eXCEPTION, (Obj.magic self), "updateRectangle", e))
        end)
        end [@@warning "-7"]

    initializer
      begin
        ();
        (* super(...) is the inherit clause *) ()
      end
    method jvmBinaryClassName () = "org.allbinary.input.motion.button.FullTouchButton"
  end
let () = java_register_constructor "FullTouchButton" (fun arguments -> Obj.repr (new fullTouchButton (Obj.obj arguments)))

let createButton : 'any1 'any2 'any3 'any4 'return. 'any1 * 'any2 * 'any3 * 'any4 * int * int -> 'return = fun (touchButtonInput, touchButtonResource, rawRectangle, cellPosition, (xBorder : int), (yBorder : int)) ->
        let touchButtonInput = Obj.repr touchButtonInput in
        let touchButtonResource = Obj.repr touchButtonResource in
        let rawRectangle = Obj.repr rawRectangle in
        let cellPosition = Obj.repr cellPosition in
        begin
        (Obj.magic ((new fullTouchButton ((Obj.magic touchButtonInput), (((FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance ())#get ((Obj.magic touchButtonResource)#rESOURCE))#getInstance (0)), (((FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance ())#get ((Obj.magic touchButtonResource)#hINT))#getInstance (0)), (Obj.magic rawRectangle), (Obj.magic cellPosition), xBorder, yBorder))))
        end [@@warning "-20"]
let () = java_register_static "FullTouchButton.createButton" (fun arguments -> Obj.repr (createButton (Obj.obj arguments)))


