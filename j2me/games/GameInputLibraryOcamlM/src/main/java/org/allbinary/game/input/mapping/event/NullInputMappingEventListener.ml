(*
 
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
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

let nULL_INPUT_MAPPING_EVENT_LISTENER_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_nULL_INPUT_MAPPING_EVENT_LISTENER : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !nULL_INPUT_MAPPING_EVENT_LISTENER_cell with Lazy.Undefined -> java_null)
let set_nULL_INPUT_MAPPING_EVENT_LISTENER value' = nULL_INPUT_MAPPING_EVENT_LISTENER_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "NullInputMappingEventListener.get_nULL_INPUT_MAPPING_EVENT_LISTENER" (fun _ -> Obj.repr (get_nULL_INPUT_MAPPING_EVENT_LISTENER ()))
let () = java_register_static "NullInputMappingEventListener.set_nULL_INPUT_MAPPING_EVENT_LISTENER" (fun value' -> set_nULL_INPUT_MAPPING_EVENT_LISTENER value'; Obj.repr ())
class nullInputMappingEventListener () =
  object
    

    method onInputMappingEvent : 'any1. 'any1 -> unit = fun (_inputMappingEvent) ->
        begin
        ()
        end [@@warning "-20"]
    

    method onEvent : 'any1. 'any1 -> unit = fun (_eventObject) ->
        begin
        ()
        end [@@warning "-20"]

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.game.input.mapping.event.NullInputMappingEventListener"
  end
let () = java_register_constructor "NullInputMappingEventListener" (fun arguments -> Obj.repr (new nullInputMappingEventListener (Obj.obj arguments)))

let () = nULL_INPUT_MAPPING_EVENT_LISTENER_cell := lazy (Obj.repr ((new nullInputMappingEventListener ())))


