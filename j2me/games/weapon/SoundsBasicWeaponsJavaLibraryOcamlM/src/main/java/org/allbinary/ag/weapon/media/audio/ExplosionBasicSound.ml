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
(* package org.allbinary.ag.weapon.media.audio *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.media.audio.CompositeSound *)
(* import org.allbinary.media.audio.Sound *)

let soundInterface_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_soundInterface : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !soundInterface_cell with Lazy.Undefined -> java_null)
let set_soundInterface value' = soundInterface_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "ExplosionBasicSound.get_soundInterface" (fun _ -> Obj.repr (get_soundInterface ()))
let () = java_register_static "ExplosionBasicSound.set_soundInterface" (fun value' -> set_soundInterface value'; Obj.repr ())
class explosionBasicSound () =
  object
    inherit CompositeSound.compositeSound ("resource:/wav/explosion.wav")
    

    initializer
      begin
        ();
        (* super(...) is the inherit clause *) ()
      end
    method jvmBinaryClassName () = "org.allbinary.ag.weapon.media.audio.ExplosionBasicSound"
  end
let () = java_register_constructor "ExplosionBasicSound" (fun arguments -> Obj.repr (new explosionBasicSound (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.obj (get_soundInterface ()) : Sound.sound)))
        end
let () = java_register_static "ExplosionBasicSound.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = soundInterface_cell := lazy (Obj.repr ((new explosionBasicSound ())))


