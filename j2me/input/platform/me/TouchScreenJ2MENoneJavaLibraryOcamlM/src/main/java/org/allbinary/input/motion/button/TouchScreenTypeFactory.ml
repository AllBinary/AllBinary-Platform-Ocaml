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
(* package org.allbinary.input.motion.button *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "TouchScreenTypeFactory.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "TouchScreenTypeFactory.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class touchScreenTypeFactory () =
  object
    

    initializer
      begin
        ();
        let touchScreenFactory : Obj.t ref = ref ((Obj.repr (Obj.magic (java_call_static "TouchScreenFactory.getInstance" (Obj.repr ()))))) in ();
        ignore ((Obj.magic (!touchScreenFactory))#setTouch (false))
      end
    method jvmBinaryClassName () = "org.allbinary.input.motion.button.TouchScreenTypeFactory"
  end
let () = java_register_constructor "TouchScreenTypeFactory" (fun arguments -> Obj.repr (new touchScreenTypeFactory (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "TouchScreenTypeFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new touchScreenTypeFactory ())))


