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
(* package org.allbinary.game.input.mapping.event *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.logic.util.event.AllBinaryEventObject *)
(* import org.allbinary.logic.util.event.EventListenerInterface *)
(* import org.allbinary.logic.util.event.handler.BasicEventHandler *)

let gameKeyEventHandler_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_gameKeyEventHandler : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !gameKeyEventHandler_cell with Lazy.Undefined -> java_null)
let set_gameKeyEventHandler value' = gameKeyEventHandler_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "InputMappingEventHandler.get_gameKeyEventHandler" (fun _ -> Obj.repr (get_gameKeyEventHandler ()))
let () = java_register_static "InputMappingEventHandler.set_gameKeyEventHandler" (fun value' -> set_gameKeyEventHandler value'; Obj.repr ())
class inputMappingEventHandler () =
  object
    inherit BasicEventHandler.basicEventHandler ()
    
    

    method process : 'any1 'any2. 'any1 * 'any2 -> unit = fun (eventObject, eventListenerInterface) ->
        let eventObject = Obj.repr eventObject in
        let eventListenerInterface = Obj.repr eventListenerInterface in
        begin
        let inputMappingEventListenerInterface : InputMappingEventListenerInterface.inputMappingEventListenerInterface ref = ref (((Obj.magic (Obj.magic eventListenerInterface)) :> InputMappingEventListenerInterface.inputMappingEventListenerInterface)) in ();
        ignore ((!inputMappingEventListenerInterface)#onInputMappingEvent ((Obj.magic (Obj.magic eventObject))))
        end [@@warning "-7-20"]

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.game.input.mapping.event.InputMappingEventHandler"
  end
let () = java_register_constructor "InputMappingEventHandler" (fun arguments -> Obj.repr (new inputMappingEventHandler (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_gameKeyEventHandler ()))))
        end
let () = java_register_static "InputMappingEventHandler.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = gameKeyEventHandler_cell := lazy (Obj.repr ((new inputMappingEventHandler ())))


