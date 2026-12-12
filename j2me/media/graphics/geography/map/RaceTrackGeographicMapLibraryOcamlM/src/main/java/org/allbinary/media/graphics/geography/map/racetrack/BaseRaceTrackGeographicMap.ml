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
(* import org.allbinary.string.CommonStrings *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.game.layer.AllBinaryTiledLayer *)
(* import org.allbinary.logic.string.StringMaker *)
(* import org.allbinary.media.graphics.geography.map.BasicGeographicMap *)
(* import org.allbinary.media.graphics.geography.map.GeographicMapCellPositionBaseFactory *)
(* import org.allbinary.media.graphics.geography.map.GeographicMapCellPositionFactoryInterface *)
(* import org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory *)
(* import org.allbinary.graphics.color.BasicColor *)
(* import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition *)
(* import org.allbinary.media.graphics.geography.map.GeographicMapCellType *)

class baseRaceTrackGeographicMap ((raceTrackInfo_arg : RaceTrackInfo.raceTrackInfo), (raceTrackData_arg : RaceTrackData.raceTrackData), (tiledLayer_arg : AllBinaryTiledLayer.allBinaryTiledLayer), (miniGeographicMap_arg : BasicGeographicMap.basicGeographicMap), (geographicMapCellPositionFactoryInterface_arg : GeographicMapCellPositionFactoryInterface.geographicMapCellPositionFactoryInterface), (geographicMapCellPositionBaseFactory : GeographicMapCellPositionBaseFactory.geographicMapCellPositionBaseFactory), (geographicMapCellTypeFactory_arg : GeographicMapCellTypeFactory.geographicMapCellTypeFactory)) =
  object (self)
    inherit BasicGeographicMap.basicGeographicMap (((Obj.magic raceTrackInfo_arg)#getId ()), ((Obj.magic raceTrackInfo_arg)#getName ()), ((Obj.magic raceTrackData_arg)#getCellTypeIdToGeographicMapCellTypeArray ()), tiledLayer_arg, ((Obj.magic raceTrackInfo_arg)#getForegroundBasicColor ()), ((Obj.magic raceTrackInfo_arg)#getBackgroundBasicColor ()), geographicMapCellPositionFactoryInterface_arg, geographicMapCellPositionBaseFactory, geographicMapCellTypeFactory_arg) as super
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable raceTrackInfo : RaceTrackInfo.raceTrackInfo = (Obj.magic 0)
    method raceTrackInfo = raceTrackInfo
    method set_raceTrackInfo value' = raceTrackInfo <- value'
    val mutable raceTrackData : RaceTrackData.raceTrackData = (Obj.magic 0)
    method raceTrackData = raceTrackData
    method set_raceTrackData value' = raceTrackData <- value'
    val mutable miniGeographicMap : BasicGeographicMap.basicGeographicMap = (Obj.magic 0)
    method miniGeographicMap = miniGeographicMap
    method set_miniGeographicMap value' = miniGeographicMap <- value'
    
    

    method getRaceTrackInfo : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic (raceTrackInfo))
        end [@@warning "-7"]
    

    method setRaceTrackInfo : 'any1. 'any1 -> unit = fun (aRaceTrackInfo) ->
        let aRaceTrackInfo = Obj.repr aRaceTrackInfo in
        begin
        raceTrackInfo <- (Obj.magic aRaceTrackInfo)
        end [@@warning "-7-20"]
    

    method setMiniBasicGeographicMap : 'any1. 'any1 -> unit = fun (miniBasicGeographicMap) ->
        let miniBasicGeographicMap = Obj.repr miniBasicGeographicMap in
        begin
        miniGeographicMap <- (Obj.magic miniBasicGeographicMap)
        end [@@warning "-7-20"]
    

    method getMiniBasicGeographicMap : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic (miniGeographicMap))
        end [@@warning "-7"]
    

    method getRaceTrackData : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic (raceTrackData))
        end [@@warning "-7"]
    

    method setRaceTrackData : 'any1. 'any1 -> unit = fun (raceTrackData_arg) ->
        let raceTrackData_arg = Obj.repr raceTrackData_arg in
        begin
        raceTrackData <- (Obj.magic raceTrackData_arg)
        end [@@warning "-7-20"]
    

    method getId () : int =
        begin
        (super#getId ())
        end [@@warning "-7"]
    

    method getName () : string =
        begin
        (super#getName ())
        end [@@warning "-7"]
    

    method reset () : unit =
        begin
        ignore (super#reset ())
        end [@@warning "-7"]
    

    method getAllBinaryTiledLayer : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((super#getAllBinaryTiledLayer ())))
        end [@@warning "-7"]
    

    method getCellTypeFromMapCellTypeInt ((cellTypeId : int)) : int =
        begin
        (super#getCellTypeFromMapCellTypeInt (cellTypeId))
        end [@@warning "-7"]
    

    method getCellTypeAt : 'any1 'return. 'any1 -> 'return = fun (cellPosition) ->
        let cellPosition = Obj.repr cellPosition in
        begin
        (Obj.magic ((super#getCellTypeAt ((Obj.magic cellPosition)))))
        end [@@warning "-7-20"]
    

    method getForegroundBasicColor : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((super#getForegroundBasicColor ())))
        end [@@warning "-7"]
    

    method getBackgroundBasicColor : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((super#getBackgroundBasicColor ())))
        end [@@warning "-7"]

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        ();
        (* super(...) is the inherit clause *) ();
        raceTrackInfo <- raceTrackInfo_arg;
        raceTrackData <- raceTrackData_arg;
        miniGeographicMap <- miniGeographicMap_arg;
        let miniTiledLayer : AllBinaryTiledLayer.allBinaryTiledLayer ref = ref (((miniGeographicMap#getAllBinaryTiledLayer ()) :> AllBinaryTiledLayer.allBinaryTiledLayer)) in ();
        if (((!miniTiledLayer)#getColumns ()) <> ((self#getGeographicMapCellPositionFactory ())#getColumns ())) then begin
            let error : string ref = ref ((java_string_of (Obj.repr (((((new StringMaker.stringMaker ())#append ("RaceTrackMap has incorrect Mini Map columns: "))#appendint (((!miniTiledLayer)#getColumns ())))#append (" != "))#appendint ((java_to_int (Obj.repr (((self#getGeographicMapCellPositionFactory ())#getColumns ()))))))))) in ();
            let commonStrings : CommonStrings.commonStrings ref = ref (((CommonStrings.getInstance ()) :> CommonStrings.commonStrings)) in ();
            ignore ((Obj.magic logUtil)#putF ((!commonStrings)#eXCEPTION, (Obj.magic self), (!commonStrings)#cONSTRUCTOR));
            raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr (!error)))
        end;
        if (((!miniTiledLayer)#getRows ()) <> ((self#getGeographicMapCellPositionFactory ())#getRows ())) then begin
            let error : string ref = ref ("RaceTrackMap has incorrect Mini Map rows") in ();
            let commonStrings : CommonStrings.commonStrings ref = ref (((CommonStrings.getInstance ()) :> CommonStrings.commonStrings)) in ();
            ignore ((Obj.magic logUtil)#putF ((!commonStrings)#eXCEPTION, (Obj.magic self), (!commonStrings)#cONSTRUCTOR));
            raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr (!error)))
        end
      end
    method jvmBinaryClassName () = "org.allbinary.media.graphics.geography.map.racetrack.BaseRaceTrackGeographicMap"
  end [@@warning "-20"]
let () = java_register_constructor "BaseRaceTrackGeographicMap" (fun arguments -> Obj.repr (new baseRaceTrackGeographicMap (Obj.obj arguments)))


