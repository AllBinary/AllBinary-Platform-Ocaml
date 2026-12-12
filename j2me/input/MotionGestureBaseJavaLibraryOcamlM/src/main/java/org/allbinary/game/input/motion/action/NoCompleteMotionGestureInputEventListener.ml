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
(* package org.allbinary.game.input.motion.action *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.game.input.CompleteMotionGestureInputEvent *)
(* import org.allbinary.game.input.CompleteMotionGestureInputEventListener *)
(* import org.allbinary.logic.communication.log.ForcedLogUtil *)
(* import org.allbinary.logic.util.event.AllBinaryEventObject *)
(* import org.allbinary.logic.util.event.EventStrings *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "NoCompleteMotionGestureInputEventListener.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "NoCompleteMotionGestureInputEventListener.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class noCompleteMotionGestureInputEventListener () =
  object (self)
    inherit CompleteMotionGestureInputEventListener.completeMotionGestureInputEventListener ()
    
    

    method onEvent : 'any1. 'any1 -> unit = fun (_eventObject) ->
        begin
        ignore (ForcedLogUtil.log ((EventStrings.getInstance ())#pERFORMANCE_MESSAGE, (Obj.magic self)))
        end [@@warning "-7-20"]
    

    method onCompleteMotionGestureInputEvent : 'any1. 'any1 -> unit = fun (_completeMotionGestureInputEvent) ->
        begin
        ()
        end [@@warning "-7-20"]

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.game.input.motion.action.NoCompleteMotionGestureInputEventListener"
  end
let () = java_register_constructor "NoCompleteMotionGestureInputEventListener" (fun arguments -> Obj.repr (new noCompleteMotionGestureInputEventListener (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "NoCompleteMotionGestureInputEventListener.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new noCompleteMotionGestureInputEventListener ())))


