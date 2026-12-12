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
(* package org.allbinary.game.combat.damage *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "DamageableBaseBehavior.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "DamageableBaseBehavior.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class damageableBaseBehavior () =
  object (self)
    

    method getName () : string =
        begin
        (java_get_class (Obj.repr self))
        end
    

    method damage ((_damage : int), (_damageType : int)) : unit =
        begin
        ()
        end
    

    method getDamage ((_damageType : int)) : int =
        begin
        6000
        end

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.game.combat.damage.DamageableBaseBehavior"
  end
let () = java_register_constructor "DamageableBaseBehavior" (fun arguments -> Obj.repr (new damageableBaseBehavior (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "DamageableBaseBehavior.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new damageableBaseBehavior ())))


