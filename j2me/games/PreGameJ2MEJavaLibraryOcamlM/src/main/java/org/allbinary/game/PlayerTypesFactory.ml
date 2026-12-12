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
(* package org.allbinary.game *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]

let sINGLETON_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_sINGLETON : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !sINGLETON_cell with Lazy.Undefined -> java_null)
let set_sINGLETON value' = sINGLETON_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "PlayerTypesFactory.get_sINGLETON" (fun _ -> Obj.repr (get_sINGLETON ()))
let () = java_register_static "PlayerTypesFactory.set_sINGLETON" (fun value' -> set_sINGLETON value'; Obj.repr ())
class playerTypesFactory () =
  object
    val mutable pLAYER_TYPE_ONE : PlayerType.playerType = (Obj.magic 0)
    method pLAYER_TYPE_ONE = pLAYER_TYPE_ONE
    method set_pLAYER_TYPE_ONE value' = pLAYER_TYPE_ONE <- value'
    val mutable pLAYER_TYPE_TWO : PlayerType.playerType = (Obj.magic 0)
    method pLAYER_TYPE_TWO = pLAYER_TYPE_TWO
    method set_pLAYER_TYPE_TWO value' = pLAYER_TYPE_TWO <- value'
    val mutable pLAYER_TYPE_THREE : PlayerType.playerType = (Obj.magic 0)
    method pLAYER_TYPE_THREE = pLAYER_TYPE_THREE
    method set_pLAYER_TYPE_THREE value' = pLAYER_TYPE_THREE <- value'

    initializer
      begin
        pLAYER_TYPE_ONE <- ((new PlayerType.playerType ("Player Type One", 0)) :> PlayerType.playerType);
        pLAYER_TYPE_TWO <- ((new PlayerType.playerType ("Player Type Two", 1)) :> PlayerType.playerType);
        pLAYER_TYPE_THREE <- ((new PlayerType.playerType ("Player Type Three", 2)) :> PlayerType.playerType);
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.game.PlayerTypesFactory"
  end
let () = java_register_constructor "PlayerTypesFactory" (fun arguments -> Obj.repr (new playerTypesFactory (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_sINGLETON ()))))
        end
let () = java_register_static "PlayerTypesFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = sINGLETON_cell := lazy (Obj.repr ((new playerTypesFactory ())))


