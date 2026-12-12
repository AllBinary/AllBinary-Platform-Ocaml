(*
 
  AllBinary Open License Version 1 
  Copyright (c) 2006 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
*)
(* Generated Code Do Not Modify *)
(* package org.allbinary.game.layer.geological.resources *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.game.layer.SelectionHudPaintable *)
(* import org.allbinary.game.layer.waypoint.WaypointLayer *)
(* import org.allbinary.animation.AnimationInterfaceFactoryInterface *)
(* import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface *)
(* import org.allbinary.game.identification.Group *)
(* import org.allbinary.game.layer.PathFindingLayerInterface *)
(* import org.allbinary.graphics.Rectangle *)
(* import org.allbinary.game.multiplayer.layer.RemoteInfo *)

class resourceWaypointLayer (remoteInfo, (parentLayer_arg : PathFindingLayerInterface.pathFindingLayerInterface), (groupInterface_arg : Group.group array), (rootName_arg : string), (name_arg : string), (animationInterfaceFactoryInterface : AnimationInterfaceFactoryInterface.animationInterfaceFactoryInterface), (proceduralAnimationInterfaceFactoryInterface : ProceduralAnimationInterfaceFactoryInterface.proceduralAnimationInterfaceFactoryInterface), (rectangle : Rectangle.rectangle), (x_arg : int), (y_arg : int)) =
  object (self)
    inherit WaypointLayer.waypointLayer (remoteInfo, parentLayer_arg, groupInterface_arg, rootName_arg, name_arg, animationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x_arg, y_arg)
    
    

    method createHudPaintable : 'return. unit -> 'return = fun () ->
        begin
        let rtsLayerHudPaintable : GeologicalResourceInfoHudPaintable.geologicalResourceInfoHudPaintable ref = ref (((GeologicalResourceInfoHudPaintableSingleton.getInstance ()) :> GeologicalResourceInfoHudPaintable.geologicalResourceInfoHudPaintable)) in ();
        ignore ((!rtsLayerHudPaintable)#setBasicColorP (((self#allBinaryGameLayerManagerP)#getForegroundBasicColor ())));
        ignore ((!rtsLayerHudPaintable)#setRtsLayer ((Obj.magic self)));
        (Obj.magic (!rtsLayerHudPaintable))
        end [@@warning "-7"]
    

    method getHudPaintable : 'return. unit -> 'return = fun () ->
        begin
        let rtsLayerHudPaintable : GeologicalResourceInfoHudPaintable.geologicalResourceInfoHudPaintable ref = ref (((GeologicalResourceInfoHudPaintableSingleton.getInstance ()) :> GeologicalResourceInfoHudPaintable.geologicalResourceInfoHudPaintable)) in ();
        (Obj.magic (!rtsLayerHudPaintable))
        end [@@warning "-7"]

    initializer
      begin
        ();
        (* super(...) is the inherit clause *) ()
      end
    method jvmBinaryClassName () = "org.allbinary.game.layer.geological.resources.ResourceWaypointLayer"
  end
let () = java_register_constructor "ResourceWaypointLayer" (fun arguments -> Obj.repr (new resourceWaypointLayer (Obj.obj arguments)))


