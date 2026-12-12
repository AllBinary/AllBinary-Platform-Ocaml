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
(* package org.allbinary.media.graphics.geography.map.racetrack *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.game.layer.AllBinaryTiledLayer *)
(* import org.allbinary.logic.NullUtil *)
(* import org.allbinary.logic.string.StringMaker *)
(* import org.allbinary.media.graphics.geography.map.BasicGeographicMap *)
(* import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition *)
(* import org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory *)
(* import org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo *)
(* import org.allbinary.media.graphics.geography.pathfinding.PathFindingNode *)
(* import org.allbinary.media.graphics.geography.map.GeographicMapCellPositionFactoryInitVisitorInterface *)
(* import org.allbinary.string.CommonSeps *)

class raceTrackGeographicMapCellPositionFactoryInitVisitor (jcaptured : (string * Obj.t) list) (pathFindingInfoFactory_arg, (geographicMapInterface_arg : BasicGeographicMap.basicGeographicMap), (pathFindingInfo_arg : PathFindingInfo.pathFindingInfo), (mapArray_arg : int array array)) =
  object (self)
    val mutable startLineId : int = 0
    method startLineId = startLineId
    method set_startLineId value' = startLineId <- value'
    val mutable finishLineId : int = 0
    method finishLineId = finishLineId
    method set_finishLineId value' = finishLineId <- value'
    val mutable pathFindingInfoFactory : Obj.t = Obj.repr 0
    method pathFindingInfoFactory : 'r. 'r = Obj.magic pathFindingInfoFactory
    method set_pathFindingInfoFactory : 'v. 'v -> unit = fun value' -> pathFindingInfoFactory <- Obj.repr value'
    val mutable geographicMapInterface : BasicGeographicMap.basicGeographicMap = (Obj.magic 0)
    method geographicMapInterface = geographicMapInterface
    method set_geographicMapInterface value' = geographicMapInterface <- value'
    val mutable pathFindingInfo : PathFindingInfo.pathFindingInfo = (Obj.magic 0)
    method pathFindingInfo = pathFindingInfo
    method set_pathFindingInfo value' = pathFindingInfo <- value'
    val mutable mapArray : int array array = (Obj.magic 0)
    method mapArray = mapArray
    method set_mapArray value' = mapArray <- value'
    
    

    method visit : 'any1 'any2. 'any1 * 'any2 -> unit = fun (tiledLayer, cellPosition) ->
        let tiledLayer = Obj.repr tiledLayer in
        let cellPosition = Obj.repr cellPosition in
        begin
        let row : int ref = ref (((Obj.magic cellPosition)#getRow ())) in ();
        let column : int ref = ref (((Obj.magic cellPosition)#getColumn ())) in ();
        (try
            let cellTypeId : int ref = ref (mapArray.(!row).(!column)) in ();
            let geographicCellType : int ref = ref ((geographicMapInterface#getCellTypeFromMapCellTypeInt (!cellTypeId))) in ();
            if (!geographicCellType = startLineId) then begin
                ignore ((Obj.magic pathFindingInfoFactory)#addStartPathFindingNode (pathFindingInfo, (Obj.magic cellPosition)))
            end;
            if (!geographicCellType = finishLineId) then begin
                if (!geographicCellType = startLineId) then begin
                    ignore ((Obj.magic pathFindingInfoFactory)#addEndPathFindingNode (pathFindingInfo, ((geographicMapInterface#getGeographicMapCellPositionFactoryInterface ())#getInstance (geographicMapInterface, ((Obj.magic cellPosition)#getColumn ()), ((Obj.magic cellPosition)#getRow ()), ((Obj.magic tiledLayer)#getColumns ()), ((Obj.magic tiledLayer)#getRows ()), ((Obj.magic tiledLayer)#getCellWidth ()), ((Obj.magic tiledLayer)#getCellHeight ())))))
                end else begin
                    ignore ((Obj.magic pathFindingInfoFactory)#addEndPathFindingNode (pathFindingInfo, (Obj.magic cellPosition)))
                end
            end;
            let raceTrackGeographicMapCellTypeFactory : GeographicMapCellTypeFactory.geographicMapCellTypeFactory ref = ref (((geographicMapInterface#getGeographicMapCellTypeFactory ()) :> GeographicMapCellTypeFactory.geographicMapCellTypeFactory)) in ();
            let geographicMapCellTypeFactory : GeographicMapCellTypeFactory.geographicMapCellTypeFactory ref = ref (((GeographicMapCellTypeFactory.getInstance ()) :> GeographicMapCellTypeFactory.geographicMapCellTypeFactory)) in ();
            if ((!raceTrackGeographicMapCellTypeFactory)#isPath (((!geographicMapCellTypeFactory)#get (!geographicCellType)))) then begin
                ignore ((RaceTrackRoadsGeographicMapCellHistoryFactory.getInstance ())#track ((Obj.magic cellPosition)))
            end else begin
                ()
            end
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            let commonSeps : CommonSeps.commonSeps ref = ref (((CommonSeps.getInstance ()) :> CommonSeps.commonSeps)) in ();
            ignore ((Obj.magic pathFindingInfoFactory)#logUtil#put ((java_string_of (Obj.repr ((((((((((((new StringMaker.stringMaker ())#append ((!commonSeps)#bRACKET_OPEN))#appendint (!row))#append ((!commonSeps)#bRACKET_CLOSE))#append ((!commonSeps)#bRACKET_OPEN))#appendint (!column))#append ("] in ["))#appendint ((Array.length mapArray)))#append ((!commonSeps)#bRACKET_CLOSE))#append ((!commonSeps)#bRACKET_OPEN))#appendint ((Array.length mapArray.(0))))#append ((!commonSeps)#bRACKET_CLOSE)))), (Obj.magic self), "visit", e));
            raise e
        end)
        end [@@warning "-20"]

    initializer
      begin
        ();
        pathFindingInfoFactory <- Obj.repr (pathFindingInfoFactory_arg);
        geographicMapInterface <- geographicMapInterface_arg;
        pathFindingInfo <- pathFindingInfo_arg;
        mapArray <- mapArray_arg;
        let raceTrackGeographicMapCellTypeFactory : GeographicMapCellTypeFactory.geographicMapCellTypeFactory ref = ref ((((Obj.magic geographicMapInterface_arg)#getGeographicMapCellTypeFactory ()) :> GeographicMapCellTypeFactory.geographicMapCellTypeFactory)) in ();
        startLineId <- ((!raceTrackGeographicMapCellTypeFactory)#getStartType ());
        finishLineId <- ((!raceTrackGeographicMapCellTypeFactory)#getEndType ())
      end
    method jvmBinaryClassName () = "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellPositionFactoryInitVisitor"
  end [@@warning "-20"]
let () = java_register_constructor "RaceTrackGeographicMapCellPositionFactoryInitVisitor" (fun arguments -> Obj.repr (new raceTrackGeographicMapCellPositionFactoryInitVisitor [] (Obj.obj arguments)))


