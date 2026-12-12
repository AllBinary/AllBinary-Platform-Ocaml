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
(* package org.allbinary.game.multiplayer.layer *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.logic.string.StringUtil *)

let nULL_MULTIPLAYER_BEHAVIOR_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_nULL_MULTIPLAYER_BEHAVIOR : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !nULL_MULTIPLAYER_BEHAVIOR_cell with Lazy.Undefined -> java_null)
let set_nULL_MULTIPLAYER_BEHAVIOR value' = nULL_MULTIPLAYER_BEHAVIOR_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "MultiplayerBehavior.get_nULL_MULTIPLAYER_BEHAVIOR" (fun _ -> Obj.repr (get_nULL_MULTIPLAYER_BEHAVIOR ()))
let () = java_register_static "MultiplayerBehavior.set_nULL_MULTIPLAYER_BEHAVIOR" (fun value' -> set_nULL_MULTIPLAYER_BEHAVIOR value'; Obj.repr ())
class multiplayerBehavior ((_username : string)) =
  object
    
    

    method startTick () : unit =
        begin
        ()
        end
    

    method endTick () : unit =
        begin
        ()
        end
    

    method getApproximateElapsed () : int =
        begin
        0
        end

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.game.multiplayer.layer.MultiplayerBehavior"
  end
let () = java_register_constructor "MultiplayerBehavior" (fun arguments -> Obj.repr (new multiplayerBehavior (Obj.obj arguments)))

let () = nULL_MULTIPLAYER_BEHAVIOR_cell := lazy (Obj.repr ((new multiplayerBehavior ((StringUtil.getInstance ())#eMPTY_STRING))))


