(*
 
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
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
(* import org.allbinary.animation.caption.CaptionAnimationHelperBase *)
(* import org.allbinary.game.identification.Group *)
(* import org.allbinary.game.layer.waypoint.Waypoint2LogHelper *)
(* import org.allbinary.game.layer.waypoint.WaypointLogHelper *)
(* import org.allbinary.game.layer.waypoint.WaypointRunnableLogHelper *)
(* import org.allbinary.game.tracking.TrackingEvent *)
(* import org.allbinary.layer.AllBinaryLayer *)
(* import org.allbinary.media.graphics.geography.map.GeographicMapCellHistory *)
(* import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition *)
(* import org.allbinary.util.BasicArrayList *)

let nULL_PATH_FINDING_LAYER_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_nULL_PATH_FINDING_LAYER : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !nULL_PATH_FINDING_LAYER_cell with Lazy.Undefined -> java_null)
let set_nULL_PATH_FINDING_LAYER value' = nULL_PATH_FINDING_LAYER_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "NullPathFindingLayer.get_nULL_PATH_FINDING_LAYER" (fun _ -> Obj.repr (get_nULL_PATH_FINDING_LAYER ()))
let () = java_register_static "NullPathFindingLayer.set_nULL_PATH_FINDING_LAYER" (fun value' -> set_nULL_PATH_FINDING_LAYER value'; Obj.repr ())
class nullPathFindingLayer () =
  object
    

    method getName () : string =
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method getEndGeographicMapCellPositionList : 'return. unit -> 'return = fun () ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method shouldHandleStartSameAsEnd () : bool =
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method getGeographicMapCellPositionArea : 'return. unit -> 'return = fun () ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method getHudPaintable : 'return. unit -> 'return = fun () ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method handleCost : 'any1. 'any1 -> unit = fun (_ownerLayer) ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end [@@warning "-20"]
    

    method getParentLayer : 'return. unit -> 'return = fun () ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method getRTSLayer2LogHelper : 'return. unit -> 'return = fun () ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method setTarget : 'any1. 'any1 -> unit = fun (_targetGameLayer) ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end [@@warning "-20"]
    

    method init : 'any1 'any2. 'any1 * 'any2 -> unit = fun (_geographicMapCellHistory, _geographicMapCellPositionBasicArrayList) ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end [@@warning "-20"]
    

    method getMoveOutOfBuildAreaPath : 'any1 'return. 'any1 -> 'return = fun (_geographicMapCellPosition) ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end [@@warning "-20"]
    

    method setClosestGeographicMapCellHistory : 'any1. 'any1 -> unit = fun (_pathsList) ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end [@@warning "-20"]
    

    method teleportTo : 'any1. 'any1 -> unit = fun (_geographicMapCellPosition) ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end [@@warning "-20"]
    

    method setLoad ((_resource : int)) : unit =
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method getSurroundingGeographicMapCellPositionList : 'return. unit -> 'return = fun () ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method isSelected () : bool =
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method shouldAddWaypointFromBuilding () : bool =
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method isShowMoreCaptionStates () : bool =
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method trackTo ((_reason : string)) : unit =
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method trackToDXY ((_dx : int), (_dy : int)) : unit =
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method buildingChase : 'any1 'any2. 'any1 * 'any2 -> bool = fun (_allbinaryLayer, _cellPosition) ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end [@@warning "-20"]
    

    method getTrackingEvent : 'return. unit -> 'return = fun () ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method allStop () : unit =
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method isWaypointListEmptyOrOnlyTargets () : bool =
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method getCurrentGeographicMapCellPosition : 'return. unit -> 'return = fun () ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method getTopLeftGeographicMapCellPosition : 'return. unit -> 'return = fun () ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method getCaptionAnimationHelper : 'return. unit -> 'return = fun () ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method getWaypointBehavior : 'return. unit -> 'return = fun () ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method getWaypointLogHelper : 'return. unit -> 'return = fun () ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method getWaypoint2LogHelper : 'return. unit -> 'return = fun () ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method getWaypointRunnableLogHelper : 'return. unit -> 'return = fun () ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method getGroupInterface : 'return. unit -> 'return = fun () ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method isDestroyed () : bool =
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method getSourceId () : int =
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.game.layer.NullPathFindingLayer"
  end
let () = java_register_constructor "NullPathFindingLayer" (fun arguments -> Obj.repr (new nullPathFindingLayer (Obj.obj arguments)))

let () = nULL_PATH_FINDING_LAYER_cell := lazy (Obj.repr ((new nullPathFindingLayer ())))


