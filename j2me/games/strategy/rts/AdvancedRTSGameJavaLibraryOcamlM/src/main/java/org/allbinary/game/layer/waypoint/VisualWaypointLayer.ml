(*
 
  AllBinary Open License Version 1 
  Copyright (c) 2002 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot  
*)
(* Generated Code Do Not Modify *)
(* package org.allbinary.game.layer.waypoint *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.game.layer.SelectionHudPaintable *)
(* import org.allbinary.animation.AnimationInterfaceFactoryInterface *)
(* import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface *)
(* import org.allbinary.game.identification.Group *)
(* import org.allbinary.game.layer.PathFindingLayerInterface *)
(* import org.allbinary.graphics.Rectangle *)
(* import org.allbinary.game.multiplayer.layer.RemoteInfo *)

class visualWaypointLayer (remoteInfo, (parentLayer_arg : PathFindingLayerInterface.pathFindingLayerInterface), (groupInterface_arg : Group.group array), (rootName_arg : string), (name_arg : string), (animationInterfaceFactoryInterface : AnimationInterfaceFactoryInterface.animationInterfaceFactoryInterface), (proceduralAnimationInterfaceFactoryInterface : ProceduralAnimationInterfaceFactoryInterface.proceduralAnimationInterfaceFactoryInterface), (rectangle : Rectangle.rectangle), (x_arg : int), (y_arg : int)) =
  object (self)
    inherit WaypointLayer.waypointLayer (remoteInfo, parentLayer_arg, groupInterface_arg, rootName_arg, name_arg, animationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x_arg, y_arg)
    
    

    method createHudPaintable : 'return. unit -> 'return = fun () ->
        begin
        let rtsLayerHudPaintable : WaypointInfoHudPaintable.waypointInfoHudPaintable ref = ref (((WaypointInfoHudPaintableSingleton.getInstance ()) :> WaypointInfoHudPaintable.waypointInfoHudPaintable)) in ();
        ignore ((!rtsLayerHudPaintable)#setBasicColorP (((self#allBinaryGameLayerManagerP)#getForegroundBasicColor ())));
        ignore ((!rtsLayerHudPaintable)#setRtsLayer ((Obj.magic self)));
        (Obj.magic (!rtsLayerHudPaintable))
        end [@@warning "-7"]
    

    method getHudPaintable : 'return. unit -> 'return = fun () ->
        begin
        let rtsLayerHudPaintable : WaypointInfoHudPaintable.waypointInfoHudPaintable ref = ref (((WaypointInfoHudPaintableSingleton.getInstance ()) :> WaypointInfoHudPaintable.waypointInfoHudPaintable)) in ();
        (Obj.magic (!rtsLayerHudPaintable))
        end [@@warning "-7"]

    initializer
      begin
        ();
        (* super(...) is the inherit clause *) ()
      end
    method jvmBinaryClassName () = "org.allbinary.game.layer.waypoint.VisualWaypointLayer"
  end
let () = java_register_constructor "VisualWaypointLayer" (fun arguments -> Obj.repr (new visualWaypointLayer (Obj.obj arguments)))


