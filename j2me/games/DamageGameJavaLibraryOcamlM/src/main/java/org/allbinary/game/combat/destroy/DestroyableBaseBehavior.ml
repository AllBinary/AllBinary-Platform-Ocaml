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
(* package org.allbinary.game.combat.destroy *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.string.CommonStrings *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "DestroyableBaseBehavior.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "DestroyableBaseBehavior.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class destroyableBaseBehavior () =
  object (self)
    

    method getName () : string =
        begin
        (java_get_class (Obj.repr self))
        end
    

    method isDestroyed () : bool =
        begin
        raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr ((CommonStrings.getInstance ())#nOT_IMPLEMENTED)))
        end
    

    method setDestroyed ((_destroyed : bool)) : unit =
        begin
        ()
        end

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.game.combat.destroy.DestroyableBaseBehavior"
  end
let () = java_register_constructor "DestroyableBaseBehavior" (fun arguments -> Obj.repr (new destroyableBaseBehavior (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "DestroyableBaseBehavior.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new destroyableBaseBehavior ())))


