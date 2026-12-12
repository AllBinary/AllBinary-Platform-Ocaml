(*
 
  AllBinary Open License Version 1 
  Copyright (c) 2003 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
*)
(* Generated Code Do Not Modify *)
(* package org.allbinary.game.layer *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer *)
(* import org.allbinary.game.layer.waypoint.WaypointBase *)
(* import org.allbinary.util.BasicArrayList *)
(* import org.allbinary.util.BasicArrayListD *)
(* import org.allbinary.game.tick.TickableInterface *)
(* import org.allbinary.layer.AllBinaryLayerManager *)
(* import org.allbinary.media.graphics.geography.map.GeographicMapCellHistory *)
(* import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition *)
(* import org.allbinary.util.BasicArrayListS *)

class waypointBehaviorBase () =
  object (self)
    val mutable ownedWaypointList : BasicArrayList.basicArrayList = (Obj.magic 0)
    method ownedWaypointList = ownedWaypointList
    method set_ownedWaypointList value' = ownedWaypointList <- value'
    val mutable waypointOverridesAttacking : bool = false
    method waypointOverridesAttacking = waypointOverridesAttacking
    method set_waypointOverridesAttacking value' = waypointOverridesAttacking <- value'
    val mutable waypoint : Obj.t = Obj.repr 0
    method waypoint : 'r. 'r = Obj.magic waypoint
    method set_waypoint : 'v. 'v -> unit = fun value' -> waypoint <- Obj.repr value'
    val mutable steeringVisitorList : BasicArrayList.basicArrayList = (Obj.magic 0)
    method steeringVisitorList = steeringVisitorList
    method set_steeringVisitorList value' = steeringVisitorList <- value'
    
    

    method getName () : string =
        begin
        (java_get_class (Obj.repr self))
        end
    

    method isRunning () : bool =
        begin
        false
        end
    

    method processTick : 'any1. 'any1 -> unit = fun (_allBinaryLayerManager) ->
        begin
        ()
        end [@@warning "-20"]
    

    method getOwnedWaypointList : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic (ownedWaypointList))
        end
    

    method getWaypoint : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic waypoint)))
        end
    

    method setWaypoint : 'any1. 'any1 -> unit = fun (waypoint_arg) ->
        let waypoint_arg = Obj.repr waypoint_arg in
        begin
        waypoint <- Obj.repr ((Obj.magic waypoint_arg))
        end [@@warning "-20"]
    

    method getSteeringVisitorList : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic (steeringVisitorList))
        end
    

    method getMovementLogicAsString () : string =
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method isWaypointListEmptyOrOnlyTargets () : bool =
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method isInSensorRange : 'any1. 'any1 * int -> bool = fun (_layerInterface, (_targetDistance : int)) ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end [@@warning "-20"]
    

    method getCurrentTargetLayerInterface : 'return. unit -> 'return = fun () ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method getCurrentTargetingStateString () : string =
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method isTrackingWaypoint () : bool =
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method getCurrentPathGeographicMapCellPosition : 'return. unit -> 'return = fun () ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method getCurrentGeographicMapCellHistory : 'return. unit -> 'return = fun () ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method isWaypointOverridesAttacking () : bool =
        begin
        waypointOverridesAttacking
        end
    

    method getNextUnvisitedPathGeographicMapCellPosition : 'return. unit -> 'return = fun () ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method needToMove () : bool =
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method setWaypointPathsList : 'any1. 'any1 -> unit = fun (_waypointPathsList) ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end [@@warning "-20"]
    

    method getWaypointPathsList : 'return. unit -> 'return = fun () ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method setTarget : 'any1. 'any1 -> unit = fun (_layerInterface) ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end [@@warning "-20"]
    

    method setTargetWithDistance : 'any1. 'any1 * int -> unit = fun (_layerInterface, (_anotherTargetDistance : int)) ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end [@@warning "-20"]
    

    method clearTarget () : unit =
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method updatePathOnTargetMove ((_reason : string)) : unit =
        begin
        ()
        end

    initializer
      begin
        waypointOverridesAttacking <- true;
        waypoint <- (Obj.repr (Obj.magic (java_call_static "WaypointBase.get_nULL_WAYPOINT_BASE" (Obj.repr ()))));
        steeringVisitorList <- ((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList);
        ();
        ownedWaypointList <- ((new BasicArrayListS.basicArrayListS (1)) :> BasicArrayList.basicArrayList)
      end
    method jvmBinaryClassName () = "org.allbinary.game.layer.WaypointBehaviorBase"
  end [@@warning "-20"]
let () = java_register_constructor "WaypointBehaviorBase" (fun arguments -> Obj.repr (new waypointBehaviorBase (Obj.obj arguments)))


