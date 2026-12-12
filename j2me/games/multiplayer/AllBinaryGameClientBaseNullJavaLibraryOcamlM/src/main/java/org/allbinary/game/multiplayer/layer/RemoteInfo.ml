(*
 
  To change this license header, choose License Headers in Project Properties. 
  To change this template file, choose Tools | Templates 
  and open the template in the editor.  
*)
(* Generated Code Do Not Modify *)
(* package org.allbinary.game.multiplayer.layer *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.logic.string.StringUtil *)

let nEW_PLAYER_ID : int = 0
let get_nEW_PLAYER_ID () = nEW_PLAYER_ID
let () = java_register_static "RemoteInfo.get_nEW_PLAYER_ID" (fun _ -> Obj.repr (get_nEW_PLAYER_ID ()))
let rEMOTE_INFO_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_rEMOTE_INFO : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !rEMOTE_INFO_cell with Lazy.Undefined -> java_null)
let set_rEMOTE_INFO value' = rEMOTE_INFO_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "RemoteInfo.get_rEMOTE_INFO" (fun _ -> Obj.repr (get_rEMOTE_INFO ()))
let () = java_register_static "RemoteInfo.set_rEMOTE_INFO" (fun value' -> set_rEMOTE_INFO value'; Obj.repr ())
class remoteInfo ((_username : string), (_actorSessionId : int), (_playerInputId : int), (_id : int)) =
  object
    

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.game.multiplayer.layer.RemoteInfo"
  end
let () = java_register_constructor "RemoteInfo" (fun arguments -> Obj.repr (new remoteInfo (Obj.obj arguments)))

let () = rEMOTE_INFO_cell := lazy (Obj.repr ((new remoteInfo ((StringUtil.getInstance ())#eMPTY_STRING, (- 1), (- 1), nEW_PLAYER_ID))))


