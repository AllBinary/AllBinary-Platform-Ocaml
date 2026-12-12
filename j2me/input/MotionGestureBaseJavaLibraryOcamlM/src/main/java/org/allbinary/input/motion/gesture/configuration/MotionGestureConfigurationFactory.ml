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
(* package org.allbinary.input.motion.gesture.configuration *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]

let config_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_config : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !config_cell with Lazy.Undefined -> java_null)
let set_config value' = config_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "MotionGestureConfigurationFactory.get_config" (fun _ -> Obj.repr (get_config ()))
let () = java_register_static "MotionGestureConfigurationFactory.set_config" (fun value' -> set_config value'; Obj.repr ())
class motionGestureConfigurationFactory () =
  object
    

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.input.motion.gesture.configuration.MotionGestureConfigurationFactory"
  end
let () = java_register_constructor "MotionGestureConfigurationFactory" (fun arguments -> Obj.repr (new motionGestureConfigurationFactory (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.obj (get_config ()) : MotionGestureConfiguration.motionGestureConfiguration)))
        end
let () = java_register_static "MotionGestureConfigurationFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = config_cell := lazy (Obj.repr ((new MotionGestureConfiguration.motionGestureConfiguration ())))


