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

let nO_TOUCH_BUTTON_BUILDER_FACTORY_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_nO_TOUCH_BUTTON_BUILDER_FACTORY : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !nO_TOUCH_BUTTON_BUILDER_FACTORY_cell with Lazy.Undefined -> java_null)
let set_nO_TOUCH_BUTTON_BUILDER_FACTORY value' = nO_TOUCH_BUTTON_BUILDER_FACTORY_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "TouchButtonsBuilderFactory.get_nO_TOUCH_BUTTON_BUILDER_FACTORY" (fun _ -> Obj.repr (get_nO_TOUCH_BUTTON_BUILDER_FACTORY ()))
let () = java_register_static "TouchButtonsBuilderFactory.set_nO_TOUCH_BUTTON_BUILDER_FACTORY" (fun value' -> set_nO_TOUCH_BUTTON_BUILDER_FACTORY value'; Obj.repr ())
class touchButtonsBuilderFactory () =
  object
    

    method getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((NoButtonsTouchInputFactory.getInstance ())))
        end

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.input.motion.button.TouchButtonsBuilderFactory"
  end
let () = java_register_constructor "TouchButtonsBuilderFactory" (fun arguments -> Obj.repr (new touchButtonsBuilderFactory (Obj.obj arguments)))

let () = nO_TOUCH_BUTTON_BUILDER_FACTORY_cell := lazy (Obj.repr ((new touchButtonsBuilderFactory ())))


