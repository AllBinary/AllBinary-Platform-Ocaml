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
(* package org.allbinary.game.layer.pickup *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import javax.microedition.lcdui.Graphics *)
(* import org.allbinary.animation.Animation *)
(* import org.allbinary.animation.NullAnimationFactory *)
(* import org.allbinary.graphics.PointFactory *)
(* import org.allbinary.graphics.Rectangle *)
(* import org.allbinary.layer.AllBinaryLayer *)
(* import org.allbinary.logic.string.StringUtil *)
(* import org.allbinary.view.ViewPosition *)

let nULL_ICON_LAYER_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_nULL_ICON_LAYER : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !nULL_ICON_LAYER_cell with Lazy.Undefined -> java_null)
let set_nULL_ICON_LAYER value' = nULL_ICON_LAYER_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "IconLayer.get_nULL_ICON_LAYER" (fun _ -> Obj.repr (get_nULL_ICON_LAYER ()))
let () = java_register_static "IconLayer.set_nULL_ICON_LAYER" (fun value' -> set_nULL_ICON_LAYER value'; Obj.repr ())
class iconLayer ((animationInterface_arg : Animation.animation), (width_arg : int), (height_arg : int)) =
  object (self)
    inherit AllBinaryLayer.allBinaryLayer ((StringUtil.getInstance ())#eMPTY_STRING, (new Rectangle.rectangle ((PointFactory.getInstance ())#zERO_ZERO, width_arg, height_arg)), (ViewPosition.getInstanceD ()))
    val mutable animationInterface : Animation.animation = (Obj.magic 0)
    method animationInterface = animationInterface
    method set_animationInterface value' = animationInterface <- value'
    
    

    method paint : 'any1. 'any1 -> unit = fun (graphics) ->
        let graphics = Obj.repr graphics in
        begin
        ignore (animationInterface#paintXY ((Obj.magic graphics), (self#x), (self#y)))
        end [@@warning "-7-20"]
    

    method paintThreed : 'any1. 'any1 -> unit = fun (graphics) ->
        let graphics = Obj.repr graphics in
        begin
        ignore (animationInterface#paintThreedXYZ ((Obj.magic graphics), (self#x), (self#y), (self#z)))
        end [@@warning "-7-20"]
    

    method getAnimationInterface : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic (animationInterface))
        end [@@warning "-7"]

    initializer
      begin
        ();
        (* super(...) is the inherit clause *) ();
        animationInterface <- animationInterface_arg
      end
    method jvmBinaryClassName () = "org.allbinary.game.layer.pickup.IconLayer"
  end
let () = java_register_constructor "IconLayer" (fun arguments -> Obj.repr (new iconLayer (Obj.obj arguments)))

let () = nULL_ICON_LAYER_cell := lazy (Obj.repr ((new iconLayer (((NullAnimationFactory.getFactoryInstance ())#getInstance (0)), 0, 0))))


