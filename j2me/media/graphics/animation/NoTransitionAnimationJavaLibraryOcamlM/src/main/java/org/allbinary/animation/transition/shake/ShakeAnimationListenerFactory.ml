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


let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((new NoShakeAnimationListener.noShakeAnimationListener ())))
        end

let () = java_register_static "ShakeAnimationListenerFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))
class shakeAnimationListenerFactory () =
  object

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.animation.transition.shake.ShakeAnimationListenerFactory"
  end
let () = java_register_constructor "ShakeAnimationListenerFactory" (fun arguments -> Obj.repr (new shakeAnimationListenerFactory (Obj.obj arguments)))


