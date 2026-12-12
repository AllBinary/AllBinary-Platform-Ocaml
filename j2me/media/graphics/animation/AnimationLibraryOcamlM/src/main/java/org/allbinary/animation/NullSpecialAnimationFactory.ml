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
(* package org.allbinary.animation *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.animation.special.SpecialAnimation *)
(* import org.allbinary.media.ScaleProperties *)

let nULL_SPECIAL_ANIMATION_FACTORY_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_nULL_SPECIAL_ANIMATION_FACTORY : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !nULL_SPECIAL_ANIMATION_FACTORY_cell with Lazy.Undefined -> java_null)
let set_nULL_SPECIAL_ANIMATION_FACTORY value' = nULL_SPECIAL_ANIMATION_FACTORY_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "NullSpecialAnimationFactory.get_nULL_SPECIAL_ANIMATION_FACTORY" (fun _ -> Obj.repr (get_nULL_SPECIAL_ANIMATION_FACTORY ()))
let () = java_register_static "NullSpecialAnimationFactory.set_nULL_SPECIAL_ANIMATION_FACTORY" (fun value' -> set_nULL_SPECIAL_ANIMATION_FACTORY value'; Obj.repr ())
class nullSpecialAnimationFactory () =
  object
    
    

    method getInstance : 'return. int -> 'return = fun ((_instanceId : int)) ->
        begin
        (Obj.magic ((SpecialAnimation.getInstance ())))
        end
    

    method getInstanceAnimation : 'any1 'return. 'any1 -> 'return = fun (_animationInterface) ->
        begin
        (Obj.magic ((SpecialAnimation.getInstance ())))
        end [@@warning "-20"]
    

    method setInitialScale : 'any1. 'any1 -> unit = fun (_scaleProperties) ->
        begin
        ()
        end [@@warning "-20"]

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.animation.NullSpecialAnimationFactory"
  end
let () = java_register_constructor "NullSpecialAnimationFactory" (fun arguments -> Obj.repr (new nullSpecialAnimationFactory (Obj.obj arguments)))

let getFactoryInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_nULL_SPECIAL_ANIMATION_FACTORY ()))))
        end
let () = java_register_static "NullSpecialAnimationFactory.getFactoryInstance" (fun arguments -> Obj.repr (getFactoryInstance (Obj.obj arguments)))

let () = nULL_SPECIAL_ANIMATION_FACTORY_cell := lazy (Obj.repr ((new nullSpecialAnimationFactory ())))


