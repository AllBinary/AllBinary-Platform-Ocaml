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
(* package org.allbinary.game.layer *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.game.layer.waypoint.WorkWaypoint *)
(* import org.allbinary.logic.math.SmallIntegerSingletonFactory *)
(* import org.allbinary.media.graphics.geography.map.racetrack.BaseRaceTrackGeographicMap *)
(* import org.allbinary.util.ABHashtable *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "AdvancedRTSLayerUtil.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "AdvancedRTSLayerUtil.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class advancedRTSLayerUtil () =
  object
    

    method createFakeRTSLayerHashtable : 'any1 'return. 'any1 -> 'return = fun (baseRaceTrackGeographicMap) ->
        let baseRaceTrackGeographicMap = Obj.repr baseRaceTrackGeographicMap in
        begin
        let hashtable : Obj.t ref = ref ((Obj.repr ((RTSLayerUtil.getInstance ())#createFakeRTSLayerHashtable ((Obj.magic baseRaceTrackGeographicMap))))) in ();
        ignore ((Obj.magic (!hashtable))#put ((WorkWaypoint.get_iD ()), ((SmallIntegerSingletonFactory.getInstance ())#getAt (50))));
        (Obj.magic ((Obj.magic !hashtable)))
        end [@@warning "-20"]

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.game.layer.AdvancedRTSLayerUtil"
  end
let () = java_register_constructor "AdvancedRTSLayerUtil" (fun arguments -> Obj.repr (new advancedRTSLayerUtil (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "AdvancedRTSLayerUtil.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new advancedRTSLayerUtil ())))


