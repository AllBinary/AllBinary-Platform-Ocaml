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
(* package org.allbinary.media.graphics.geography.map.racetrack *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.game.layer.AllBinaryTiledLayer *)
(* import org.allbinary.graphics.color.BasicColor *)
(* import org.allbinary.layer.Layer *)
(* import org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory *)
(* import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition *)
(* import org.allbinary.media.graphics.geography.map.GeographicMapCellPositionFactoryInterface *)
(* import org.allbinary.media.graphics.geography.map.GeographicMapCellType *)

let nULL_RACE_TRACK_GEOGRAPHIC_MAP_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_nULL_RACE_TRACK_GEOGRAPHIC_MAP : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !nULL_RACE_TRACK_GEOGRAPHIC_MAP_cell with Lazy.Undefined -> java_null)
let set_nULL_RACE_TRACK_GEOGRAPHIC_MAP value' = nULL_RACE_TRACK_GEOGRAPHIC_MAP_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "NullRaceTrackGeographicMap.get_nULL_RACE_TRACK_GEOGRAPHIC_MAP" (fun _ -> Obj.repr (get_nULL_RACE_TRACK_GEOGRAPHIC_MAP ()))
let () = java_register_static "NullRaceTrackGeographicMap.set_nULL_RACE_TRACK_GEOGRAPHIC_MAP" (fun value' -> set_nULL_RACE_TRACK_GEOGRAPHIC_MAP value'; Obj.repr ())
class nullRaceTrackGeographicMap () =
  object
    

    method getId () : int =
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method getName () : string =
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method reset () : unit =
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method getAllBinaryTiledLayer : 'return. unit -> 'return = fun () ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method getCellPositionsAt : 'any1. 'any1 * GeographicMapCellPosition.geographicMapCellPosition array array * GeographicMapCellPosition.geographicMapCellPosition array array -> bool = fun (_layer, (_currentCellPositionArray : GeographicMapCellPosition.geographicMapCellPosition array array), (_cellPositionArray : GeographicMapCellPosition.geographicMapCellPosition array array)) ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end [@@warning "-20"]
    

    method getCellPositionAtXY : 'return. int * int -> 'return = fun ((_x : int), (_y : int)) ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method getCellPositionAtXYNoThrow : 'return. int * int -> 'return = fun ((_x : int), (_y : int)) ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method getCellTypeFromMapCellTypeInt ((_cellTypeId : int)) : int =
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method getCellTypeAtXY : 'return. int * int -> 'return = fun ((_x : int), (_y : int)) ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method getCellTypeAt : 'any1 'return. 'any1 -> 'return = fun (_geographicMapCellPosition) ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end [@@warning "-20"]
    

    method getGeographicMapCellPositionFactory : 'return. unit -> 'return = fun () ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method getGeographicMapCellPositionFactoryInterface : 'return. unit -> 'return = fun () ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method getForegroundBasicColor : 'return. unit -> 'return = fun () ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method getBackgroundBasicColor : 'return. unit -> 'return = fun () ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method getRaceTrackInfo : 'return. unit -> 'return = fun () ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method setRaceTrackInfo : 'any1. 'any1 -> unit = fun (_aRaceTrackInfo) ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end [@@warning "-20"]
    

    method getRaceTrackData : 'return. unit -> 'return = fun () ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method setRaceTrackData : 'any1. 'any1 -> unit = fun (_raceTrackData) ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end [@@warning "-20"]

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.media.graphics.geography.map.racetrack.NullRaceTrackGeographicMap"
  end
let () = java_register_constructor "NullRaceTrackGeographicMap" (fun arguments -> Obj.repr (new nullRaceTrackGeographicMap (Obj.obj arguments)))

let () = nULL_RACE_TRACK_GEOGRAPHIC_MAP_cell := lazy (Obj.repr ((new nullRaceTrackGeographicMap ())))


