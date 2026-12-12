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
(* package org.allbinary.input.motion.gesture *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.game.input.AllBinaryInput *)
(* import org.allbinary.game.input.InputFactory *)

class motionGestureInput ((id_arg : int), (name_arg : string)) =
  object (self)
    inherit AllBinaryInput.allBinaryInput (id_arg, name_arg)
    

    initializer
      begin
        ();
        (* super(...) is the inherit clause *) ();
        let inputFactory : InputFactory.inputFactory ref = ref (((InputFactory.getInstance ()) :> InputFactory.inputFactory)) in ();
        ignore ((!inputFactory)#add ((self#getId ()), (Obj.magic self)))
      end
    method jvmBinaryClassName () = "org.allbinary.input.motion.gesture.MotionGestureInput"
  end
let () = java_register_constructor "MotionGestureInput" (fun arguments -> Obj.repr (new motionGestureInput (Obj.obj arguments)))


