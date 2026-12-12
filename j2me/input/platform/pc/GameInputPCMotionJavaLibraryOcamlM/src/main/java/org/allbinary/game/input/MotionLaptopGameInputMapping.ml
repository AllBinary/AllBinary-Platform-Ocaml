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
(* package org.allbinary.game.input *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.game.input.mapping.InputToGameKeyMapping *)

class motionLaptopGameInputMapping () =
  object
    inherit PCGameInputMapping.pCGameInputMapping ()
    

    method getDefault : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic (((new MotionLaptopDefaultGameInputMapping.motionLaptopDefaultGameInputMapping ())#getInputMapping ())))
        end [@@warning "-7"]

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.game.input.MotionLaptopGameInputMapping"
  end
let () = java_register_constructor "MotionLaptopGameInputMapping" (fun arguments -> Obj.repr (new motionLaptopGameInputMapping (Obj.obj arguments)))


