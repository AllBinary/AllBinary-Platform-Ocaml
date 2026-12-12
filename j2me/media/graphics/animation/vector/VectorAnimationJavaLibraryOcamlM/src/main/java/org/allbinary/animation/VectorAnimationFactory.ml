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
(* import org.allbinary.graphics.color.BasicColor *)

class vectorAnimationFactory () =
  object
    

    method getInstance : 'any2 'return. int array array array * 'any2 -> 'return = fun ((points : int array array array), basicColor) ->
        let basicColor = Obj.repr basicColor in
        begin
        (Obj.magic ((new VectorAnimation.vectorAnimation (points, (Obj.magic basicColor), (AnimationBehavior.getInstance ())))))
        end [@@warning "-20"]

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.animation.VectorAnimationFactory"
  end
let () = java_register_constructor "VectorAnimationFactory" (fun arguments -> Obj.repr (new vectorAnimationFactory (Obj.obj arguments)))


