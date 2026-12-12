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
(* package org.allbinary.game.layer.special *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]

let nO_SPECIAL_GAME_INPUT_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_nO_SPECIAL_GAME_INPUT : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !nO_SPECIAL_GAME_INPUT_cell with Lazy.Undefined -> java_null)
let set_nO_SPECIAL_GAME_INPUT value' = nO_SPECIAL_GAME_INPUT_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "SpecialGameInputFactory.get_nO_SPECIAL_GAME_INPUT" (fun _ -> Obj.repr (get_nO_SPECIAL_GAME_INPUT ()))
let () = java_register_static "SpecialGameInputFactory.set_nO_SPECIAL_GAME_INPUT" (fun value' -> set_nO_SPECIAL_GAME_INPUT value'; Obj.repr ())
class specialGameInputFactory () =
  object

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.game.layer.special.SpecialGameInputFactory"
  end
let () = java_register_constructor "SpecialGameInputFactory" (fun arguments -> Obj.repr (new specialGameInputFactory (Obj.obj arguments)))

let () = nO_SPECIAL_GAME_INPUT_cell := lazy (Obj.repr ((new SpecialGameInput.specialGameInput ())))


