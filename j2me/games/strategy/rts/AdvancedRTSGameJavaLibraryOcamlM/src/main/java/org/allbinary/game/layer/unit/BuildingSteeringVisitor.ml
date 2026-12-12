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
(* package org.allbinary.game.layer.unit *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.J2MEUtil *)
(* import org.allbinary.game.configuration.feature.Features *)
(* import org.allbinary.game.layer.SteeringVisitor *)
(* import org.allbinary.game.layer.AdvancedRTSGameLayer *)
(* import org.allbinary.game.layer.MultipassWaypointPathRunnable *)
(* import org.allbinary.game.layer.RTSLayer *)
(* import org.allbinary.game.layer.WaypointPathRunnable *)
(* import org.allbinary.util.BasicArrayList *)
(* import org.allbinary.util.BasicArrayListD *)
(* import org.allbinary.string.CommonStrings *)
(* import org.allbinary.logic.string.StringMaker *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.game.layer.PathFindingLayerInterface *)
(* import org.allbinary.game.layer.WaypointPathRunnableBase *)
(* import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer *)
(* import org.allbinary.game.layer.waypoint.WaypointBase *)
(* import org.allbinary.game.tracking.TrackingEventHandler *)
(* import org.allbinary.graphics.GPoint *)
(* import org.allbinary.graphics.color.BasicColorFactory *)
(* import org.allbinary.layer.AllBinaryLayer *)
(* import org.allbinary.layer.AllBinaryLayerManager *)
(* import org.allbinary.logic.NullUtil *)
(* import org.allbinary.logic.java.bool.BooleanFactory *)
(* import org.allbinary.math.LayerDistanceUtil *)
(* import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition *)
(* import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory *)
(* import org.allbinary.thread.PathFindingThreadPool *)
(* import org.allbinary.thread.ThreadPool *)
(* import org.allbinary.time.TimeDelayHelper *)

class buildingSteeringVisitor (jouter : Obj.t) () =
  object (self)
    inherit SteeringVisitor.steeringVisitor ()
    val mutable positionList : BasicArrayList.basicArrayList = (Obj.magic 0)
    method positionList = positionList
    method set_positionList value' = positionList <- value'
    

    method visit : 'any1. 'any1 -> Obj.t = fun (_anyType) ->
        try
        begin
        let logUtil : Obj.t ref = ref ((Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))))) in ();
        (try
            if (((self#getList ())#size ()) > 0) then begin
                let allbinaryLayer : AllBinaryLayer.allBinaryLayer ref = ref (((Obj.magic ((self#getList ())#get (0))) :> AllBinaryLayer.allBinaryLayer)) in ();
                let cellPosition : GeographicMapCellPosition.geographicMapCellPosition ref = ref (((Obj.magic ((self#getPositionList ())#get (0))) :> GeographicMapCellPosition.geographicMapCellPosition)) in ();
                let clear : bool ref = ref (((Obj.magic jouter)#buildingChase (!allbinaryLayer, !cellPosition))) in ();
                if !clear then begin
                    ignore ((self#getList ())#clear ());
                    ignore (positionList#clear ());
                    raise (Java_return (Obj.repr ((NullUtil.getInstance ())#nULL_OBJECT)))
                end;
                raise (Java_return (Obj.repr ((BooleanFactory.getInstance ())#fALSE)))
            end;
            (Obj.repr ((NullUtil.getInstance ())#nULL_OBJECT))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            let commonStrings : CommonStrings.commonStrings ref = ref (((CommonStrings.getInstance ()) :> CommonStrings.commonStrings)) in ();
            ignore ((Obj.magic (!logUtil))#put ((!commonStrings)#eXCEPTION, (Obj.magic self), "visit", e));
            (Obj.repr ((NullUtil.getInstance ())#nULL_OBJECT))
        end)
        end
        with Java_return value -> Obj.obj value [@@warning "-7"]
    

    method getPositionList : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic (positionList))
        end [@@warning "-7"]

    initializer
      begin
        positionList <- ((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList);
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.game.layer.unit.UnitWaypointBehavior2$BuildingSteeringVisitor"
  end
let () = java_register_constructor "BuildingSteeringVisitor" (fun arguments -> Obj.repr (new buildingSteeringVisitor (Obj.repr 0) (Obj.obj arguments)))


