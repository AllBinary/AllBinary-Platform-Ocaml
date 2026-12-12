(*
 
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
*)
(* Generated Code Do Not Modify *)
(* package org.allbinary.game.physics.velocity *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "NoDragVelocityBehavior.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "NoDragVelocityBehavior.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class noDragVelocityBehavior () =
  object
    inherit VelocityBehaviorBase.velocityBehaviorBase ()

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.game.physics.velocity.NoDragVelocityBehavior"
  end
let () = java_register_constructor "NoDragVelocityBehavior" (fun arguments -> Obj.repr (new noDragVelocityBehavior (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new noDragVelocityBehavior ())))


