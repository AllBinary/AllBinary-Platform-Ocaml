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
(* import org.allbinary.logic.util.event.handler.BasicEventHandler *)

let eventHandler_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_eventHandler : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !eventHandler_cell with Lazy.Undefined -> java_null)
let set_eventHandler value' = eventHandler_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "AnimationEventHandler.get_eventHandler" (fun _ -> Obj.repr (get_eventHandler ()))
let () = java_register_static "AnimationEventHandler.set_eventHandler" (fun value' -> set_eventHandler value'; Obj.repr ())
class animationEventHandler () =
  object
    inherit BasicEventHandler.basicEventHandler ()
    

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.animation.AnimationEventHandler"
  end
let () = java_register_constructor "AnimationEventHandler" (fun arguments -> Obj.repr (new animationEventHandler (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_eventHandler ()))))
        end
let () = java_register_static "AnimationEventHandler.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = eventHandler_cell := lazy (Obj.repr ((new animationEventHandler ())))


