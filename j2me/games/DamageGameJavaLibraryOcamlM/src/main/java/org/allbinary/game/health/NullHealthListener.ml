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
(* package org.allbinary.game.health *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]

let nULL_HEALTH_LISTENER_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_nULL_HEALTH_LISTENER : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !nULL_HEALTH_LISTENER_cell with Lazy.Undefined -> java_null)
let set_nULL_HEALTH_LISTENER value' = nULL_HEALTH_LISTENER_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "NullHealthListener.get_nULL_HEALTH_LISTENER" (fun _ -> Obj.repr (get_nULL_HEALTH_LISTENER ()))
let () = java_register_static "NullHealthListener.set_nULL_HEALTH_LISTENER" (fun value' -> set_nULL_HEALTH_LISTENER value'; Obj.repr ())
class nullHealthListener () =
  object
    

    method onHealthChange () : unit =
        begin
        ()
        end

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.game.health.NullHealthListener"
  end
let () = java_register_constructor "NullHealthListener" (fun arguments -> Obj.repr (new nullHealthListener (Obj.obj arguments)))

let () = nULL_HEALTH_LISTENER_cell := lazy (Obj.repr ((new nullHealthListener ())))


