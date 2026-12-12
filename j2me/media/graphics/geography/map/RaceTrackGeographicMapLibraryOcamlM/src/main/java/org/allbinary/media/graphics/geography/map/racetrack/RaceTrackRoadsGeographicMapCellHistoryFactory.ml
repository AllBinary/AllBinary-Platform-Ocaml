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
(* import org.allbinary.media.graphics.geography.map.GeographicMapCellHistory *)

let geographicMapCellHistory_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_geographicMapCellHistory : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !geographicMapCellHistory_cell with Lazy.Undefined -> java_null)
let set_geographicMapCellHistory value' = geographicMapCellHistory_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "RaceTrackRoadsGeographicMapCellHistoryFactory.get_geographicMapCellHistory" (fun _ -> Obj.repr (get_geographicMapCellHistory ()))
let () = java_register_static "RaceTrackRoadsGeographicMapCellHistoryFactory.set_geographicMapCellHistory" (fun value' -> set_geographicMapCellHistory value'; Obj.repr ())
class raceTrackRoadsGeographicMapCellHistoryFactory () =
  object
    

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackRoadsGeographicMapCellHistoryFactory"
  end
let () = java_register_constructor "RaceTrackRoadsGeographicMapCellHistoryFactory" (fun arguments -> Obj.repr (new raceTrackRoadsGeographicMapCellHistoryFactory (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.obj (get_geographicMapCellHistory ()) : GeographicMapCellHistory.geographicMapCellHistory)))
        end
let () = java_register_static "RaceTrackRoadsGeographicMapCellHistoryFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = geographicMapCellHistory_cell := lazy (Obj.repr ((new GeographicMapCellHistory.geographicMapCellHistory ())))


