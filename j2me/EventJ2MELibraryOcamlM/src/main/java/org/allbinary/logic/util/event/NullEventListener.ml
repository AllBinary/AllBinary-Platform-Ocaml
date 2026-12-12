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
(* package org.allbinary.logic.util.event *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]

let nULL_EVENT_LISTENER_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_nULL_EVENT_LISTENER : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !nULL_EVENT_LISTENER_cell with Lazy.Undefined -> java_null)
let set_nULL_EVENT_LISTENER value' = nULL_EVENT_LISTENER_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "NullEventListener.get_nULL_EVENT_LISTENER" (fun _ -> Obj.repr (get_nULL_EVENT_LISTENER ()))
let () = java_register_static "NullEventListener.set_nULL_EVENT_LISTENER" (fun value' -> set_nULL_EVENT_LISTENER value'; Obj.repr ())
class nullEventListener () =
  object
    

    method onEvent : 'any1. 'any1 -> unit = fun (_eventObject) ->
        begin
        ()
        end [@@warning "-20"]

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.util.event.NullEventListener"
  end
let () = java_register_constructor "NullEventListener" (fun arguments -> Obj.repr (new nullEventListener (Obj.obj arguments)))

let () = nULL_EVENT_LISTENER_cell := lazy (Obj.repr ((new nullEventListener ())))


