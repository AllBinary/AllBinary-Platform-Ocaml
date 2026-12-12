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
(* package org.allbinary.media.audio *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "EarlySoundsFactory.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "EarlySoundsFactory.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class earlySoundsFactory () =
  object
    inherit BaseSoundsFactory.baseSoundsFactory ()
    

    method getSoundInterfaceArray : 'return. unit -> 'return = fun () ->
        begin
        let soundInterfaceArray : Sound.sound array ref = ref ((Array.make (2) (Obj.magic 0))) in ();
        let index : int ref = ref (0) in ();
        !soundInterfaceArray.((let value = !index in index := !index + 1; value)) <- ((SelectSound.getInstance ()) :> Sound.sound);
        !soundInterfaceArray.((let value = !index in index := !index + 1; value)) <- ((ErrorSound.getInstance ()) :> Sound.sound);
        (Obj.magic (!soundInterfaceArray))
        end [@@warning "-7"]

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.media.audio.EarlySoundsFactory"
  end
let () = java_register_constructor "EarlySoundsFactory" (fun arguments -> Obj.repr (new earlySoundsFactory (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "EarlySoundsFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new earlySoundsFactory ())))


