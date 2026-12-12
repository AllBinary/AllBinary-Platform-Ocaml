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
(* package org.allbinary.animation.special *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.animation.AnimationBehavior *)
(* import org.allbinary.animation.IndexedAnimation *)
(* import org.allbinary.animation.IndexedAnimationBehavior *)

let nULL_SPECIAL_ANIMATION_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_nULL_SPECIAL_ANIMATION : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !nULL_SPECIAL_ANIMATION_cell with Lazy.Undefined -> java_null)
let set_nULL_SPECIAL_ANIMATION value' = nULL_SPECIAL_ANIMATION_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "SpecialAnimation.get_nULL_SPECIAL_ANIMATION" (fun _ -> Obj.repr (get_nULL_SPECIAL_ANIMATION ()))
let () = java_register_static "SpecialAnimation.set_nULL_SPECIAL_ANIMATION" (fun value' -> set_nULL_SPECIAL_ANIMATION value'; Obj.repr ())
class specialAnimation ((animationBehavior : AnimationBehavior.animationBehavior)) =
  object (self)
    inherit IndexedAnimation.indexedAnimation (animationBehavior)
    
    

    method nextFrame () : unit =
        begin
        let indexedAnimationBehavior : IndexedAnimationBehavior.indexedAnimationBehavior ref = ref ((((Obj.magic (self#animationBehaviorP))) :> IndexedAnimationBehavior.indexedAnimationBehavior)) in ();
        (!indexedAnimationBehavior)#set_loopIndex ((!indexedAnimationBehavior)#loopIndex + 1)
        end [@@warning "-7"]
    

    method setLastFrame () : unit =
        begin
        ()
        end [@@warning "-7"]
    

    method isComplete () : bool =
        begin
        false
        end [@@warning "-7"]
    

    method open_ () : unit =
        begin
        ()
        end [@@warning "-7"]
    

    method close () : unit =
        begin
        ()
        end [@@warning "-7"]
    

    method process () : unit =
        begin
        ()
        end [@@warning "-7"]

    initializer
      begin
        ();
        (* super(...) is the inherit clause *) ()
      end
    method jvmBinaryClassName () = "org.allbinary.animation.special.SpecialAnimation"
  end
let () = java_register_constructor "SpecialAnimation" (fun arguments -> Obj.repr (new specialAnimation (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_nULL_SPECIAL_ANIMATION ()))))
        end
let () = java_register_static "SpecialAnimation.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = nULL_SPECIAL_ANIMATION_cell := lazy (Obj.repr ((new specialAnimation (((new IndexedAnimationBehavior.indexedAnimationBehavior (1, 250)) : IndexedAnimationBehavior.indexedAnimationBehavior :> AnimationBehavior.animationBehavior)))))


