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
(* package org.allbinary.game.configuration.persistance *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]

let gAME_PERSISTANCE_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_gAME_PERSISTANCE : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !gAME_PERSISTANCE_cell with Lazy.Undefined -> java_null)
let set_gAME_PERSISTANCE value' = gAME_PERSISTANCE_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "GamePersistanceSingleton.get_gAME_PERSISTANCE" (fun _ -> Obj.repr (get_gAME_PERSISTANCE ()))
let () = java_register_static "GamePersistanceSingleton.set_gAME_PERSISTANCE" (fun value' -> set_gAME_PERSISTANCE value'; Obj.repr ())
class gamePersistanceSingleton () =
  object
    inherit KeyValuePersistance.keyValuePersistance ((GamePersistanceStrings.getInstance ())#sAVED_GAME_RECORD_ID)
    

    initializer
      begin
        ();
        (* super(...) is the inherit clause *) ()
      end
    method jvmBinaryClassName () = "org.allbinary.game.configuration.persistance.GamePersistanceSingleton"
  end
let () = java_register_constructor "GamePersistanceSingleton" (fun arguments -> Obj.repr (new gamePersistanceSingleton (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_gAME_PERSISTANCE ()))))
        end
let () = java_register_static "GamePersistanceSingleton.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = gAME_PERSISTANCE_cell := lazy (Obj.repr ((new gamePersistanceSingleton ())))


