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
(* package org.allbinary.game.input *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.logic.string.StringMaker *)
(* import org.allbinary.logic.string.StringUtil *)

let nULL_GAME_KEY_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_nULL_GAME_KEY : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !nULL_GAME_KEY_cell with Lazy.Undefined -> java_null)
let set_nULL_GAME_KEY value' = nULL_GAME_KEY_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "GameKey.get_nULL_GAME_KEY" (fun _ -> Obj.repr (get_nULL_GAME_KEY ()))
let () = java_register_static "GameKey.set_nULL_GAME_KEY" (fun value' -> set_nULL_GAME_KEY value'; Obj.repr ())
class gameKey ((key : int), (name_arg : string)) =
  object
    inherit AllBinaryInput.allBinaryInput (key, name_arg) as super
    
    

    method toString () : string =
        begin
        (java_string_of (Obj.repr (((new StringMaker.stringMaker ())#append ("GameKey "))#append ((super#toString ())))))
        end [@@warning "-7"]

    initializer
      begin
        ();
        (* super(...) is the inherit clause *) ()
      end
    method jvmBinaryClassName () = "org.allbinary.game.input.GameKey"
  end
let () = java_register_constructor "GameKey" (fun arguments -> Obj.repr (new gameKey (Obj.obj arguments)))

let () = nULL_GAME_KEY_cell := lazy (Obj.repr ((new gameKey ((- 1), (StringUtil.getInstance ())#nULL_STRING))))


