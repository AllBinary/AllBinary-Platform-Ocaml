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
(* import org.allbinary.game.configuration.feature.GameFeature *)

let mINI_MAP_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_mINI_MAP : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !mINI_MAP_cell with Lazy.Undefined -> java_null)
let set_mINI_MAP value' = mINI_MAP_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "RaceTrackGameFeature.get_mINI_MAP" (fun _ -> Obj.repr (get_mINI_MAP ()))
let () = java_register_static "RaceTrackGameFeature.set_mINI_MAP" (fun value' -> set_mINI_MAP value'; Obj.repr ())
let aUTO_FINISH_AI_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_aUTO_FINISH_AI : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !aUTO_FINISH_AI_cell with Lazy.Undefined -> java_null)
let set_aUTO_FINISH_AI value' = aUTO_FINISH_AI_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "RaceTrackGameFeature.get_aUTO_FINISH_AI" (fun _ -> Obj.repr (get_aUTO_FINISH_AI ()))
let () = java_register_static "RaceTrackGameFeature.set_aUTO_FINISH_AI" (fun value' -> set_aUTO_FINISH_AI value'; Obj.repr ())
class raceTrackGameFeature ((name_arg : string)) =
  object
    inherit GameFeature.gameFeature (name_arg)
    

    initializer
      begin
        ();
        (* super(...) is the inherit clause *) ()
      end
    method jvmBinaryClassName () = "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGameFeature"
  end
let () = java_register_constructor "RaceTrackGameFeature" (fun arguments -> Obj.repr (new raceTrackGameFeature (Obj.obj arguments)))

let () = mINI_MAP_cell := lazy (Obj.repr ((new raceTrackGameFeature ("Mini Map"))))

let () = aUTO_FINISH_AI_cell := lazy (Obj.repr ((new raceTrackGameFeature ("Auto Finish AI"))))


