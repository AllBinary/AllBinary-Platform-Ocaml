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
(* package org.allbinary.game.collision *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]

let instanceC_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instanceC : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instanceC_cell with Lazy.Undefined -> java_null)
let set_instanceC value' = instanceC_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "CollidableAlwaysPickupNeverCollideBehaviorFactory.get_instanceC" (fun _ -> Obj.repr (get_instanceC ()))
let () = java_register_static "CollidableAlwaysPickupNeverCollideBehaviorFactory.set_instanceC" (fun value' -> set_instanceC value'; Obj.repr ())
class collidableAlwaysPickupNeverCollideBehaviorFactory () =
  object
    inherit CollidableBaseBehaviorFactory.collidableBaseBehaviorFactory ()
    val mutable instance : CollidableAlwaysPickupNeverCollideBehavior.collidableAlwaysPickupNeverCollideBehavior = (Obj.magic 0)
    method instance = instance
    method set_instance value' = instance <- value'
    

    method createBehavior : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic (instance))
        end [@@warning "-7"]

    initializer
      begin
        instance <- ((new CollidableAlwaysPickupNeverCollideBehavior.collidableAlwaysPickupNeverCollideBehavior ()) :> CollidableAlwaysPickupNeverCollideBehavior.collidableAlwaysPickupNeverCollideBehavior);
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.game.collision.CollidableAlwaysPickupNeverCollideBehaviorFactory"
  end
let () = java_register_constructor "CollidableAlwaysPickupNeverCollideBehaviorFactory" (fun arguments -> Obj.repr (new collidableAlwaysPickupNeverCollideBehaviorFactory (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instanceC ()))))
        end
let () = java_register_static "CollidableAlwaysPickupNeverCollideBehaviorFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instanceC_cell := lazy (Obj.repr ((new collidableAlwaysPickupNeverCollideBehaviorFactory ())))


