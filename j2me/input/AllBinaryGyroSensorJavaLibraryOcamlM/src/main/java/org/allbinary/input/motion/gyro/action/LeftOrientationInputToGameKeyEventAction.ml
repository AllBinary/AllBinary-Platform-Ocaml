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
(* package org.allbinary.input.motion.gyro.action *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.game.input.PlatformInputMappingFactory *)
(* import org.allbinary.game.input.motion.action.GameKeyCompleteMotionGestureInputEvent *)
(* import org.allbinary.input.gyro.OrientationMotionGestureFactory *)
(* import org.allbinary.logic.NullUtil *)

let instance : Obj.t ref = ref ((Obj.repr (NullUtil.getInstance ())#nULL_OBJECT))
let get_instance () = !instance
let set_instance value' = instance := value'
let () = java_register_static "LeftOrientationInputToGameKeyEventAction.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "LeftOrientationInputToGameKeyEventAction.set_instance" (fun value' -> set_instance (Obj.obj value'); Obj.repr ())
class leftOrientationInputToGameKeyEventAction () =
  object
    inherit GameKeyCompleteMotionGestureInputEvent.gameKeyCompleteMotionGestureInputEvent ("Left Action", (OrientationMotionGestureFactory.getInstance ())#lEFT, (((Obj.magic (Allbinary_java_null.java_non_null "PlatformInputMappingFactory.getInstance" (java_call_static "PlatformInputMappingFactory.getInstance" (Obj.repr ()))))#getPersistentInputMappingInstance ())#getInputMapping ()))
    

    initializer
      begin
        ();
        (* super(...) is the inherit clause *) ()
      end
    method jvmBinaryClassName () = "org.allbinary.input.motion.gyro.action.LeftOrientationInputToGameKeyEventAction"
  end
let () = java_register_constructor "LeftOrientationInputToGameKeyEventAction" (fun arguments -> Obj.repr (new leftOrientationInputToGameKeyEventAction (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        if ((Obj.repr !instance) == (Obj.repr (NullUtil.getInstance ())#nULL_OBJECT)) then begin
            instance := (Obj.repr ((new leftOrientationInputToGameKeyEventAction ())))
        end;
        (Obj.magic ((Obj.magic !instance)))
        end
let () = java_register_static "LeftOrientationInputToGameKeyEventAction.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))


