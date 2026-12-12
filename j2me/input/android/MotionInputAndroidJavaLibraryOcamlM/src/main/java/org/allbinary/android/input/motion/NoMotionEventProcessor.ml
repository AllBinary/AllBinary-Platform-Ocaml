(*

  AllBinary Open License Version 1
  Copyright (c) 2009 AllBinary
  
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
  
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
  
  Created By: Travis Berthelot
   
*)
(* Generated Code Do Not Modify *)
(* package org.allbinary.android.input.motion *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]

let sINGLETON_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_sINGLETON : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !sINGLETON_cell with Lazy.Undefined -> java_null)
let set_sINGLETON value' = sINGLETON_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "NoMotionEventProcessor.get_sINGLETON" (fun _ -> Obj.repr (get_sINGLETON ()))
let () = java_register_static "NoMotionEventProcessor.set_sINGLETON" (fun value' -> set_sINGLETON value'; Obj.repr ())
class noMotionEventProcessor () =
  object
    inherit MotionEventProcessor.motionEventProcessor ()

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.android.input.motion.NoMotionEventProcessor"
  end
let () = java_register_constructor "NoMotionEventProcessor" (fun arguments -> Obj.repr (new noMotionEventProcessor (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.obj (get_sINGLETON ()) : MotionEventProcessor.motionEventProcessor)))
        end
let () = java_register_static "NoMotionEventProcessor.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = sINGLETON_cell := lazy (Obj.repr ((new MotionEventProcessor.motionEventProcessor ())))


