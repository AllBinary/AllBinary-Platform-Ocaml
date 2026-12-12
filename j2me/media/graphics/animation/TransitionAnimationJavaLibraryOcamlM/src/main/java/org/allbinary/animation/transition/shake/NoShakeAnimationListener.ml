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
(* package org.allbinary.animation.transition.shake *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]

let nO_SHAKE_ANIMATION_LISTENER_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_nO_SHAKE_ANIMATION_LISTENER : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !nO_SHAKE_ANIMATION_LISTENER_cell with Lazy.Undefined -> java_null)
let set_nO_SHAKE_ANIMATION_LISTENER value' = nO_SHAKE_ANIMATION_LISTENER_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "NoShakeAnimationListener.get_nO_SHAKE_ANIMATION_LISTENER" (fun _ -> Obj.repr (get_nO_SHAKE_ANIMATION_LISTENER ()))
let () = java_register_static "NoShakeAnimationListener.set_nO_SHAKE_ANIMATION_LISTENER" (fun value' -> set_nO_SHAKE_ANIMATION_LISTENER value'; Obj.repr ())
class noShakeAnimationListener () =
  object
    inherit ShakeAnimationListener.shakeAnimationListener ()

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.animation.transition.shake.NoShakeAnimationListener"
  end
let () = java_register_constructor "NoShakeAnimationListener" (fun arguments -> Obj.repr (new noShakeAnimationListener (Obj.obj arguments)))

let () = nO_SHAKE_ANIMATION_LISTENER_cell := lazy (Obj.repr ((new noShakeAnimationListener ())))


