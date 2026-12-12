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
(* package org.allbinary.media.audio *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import javax.microedition.media.MidpMediaControl *)
(* import org.allbinary.logic.string.StringUtil *)

let nO_PLAYER_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_nO_PLAYER : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !nO_PLAYER_cell with Lazy.Undefined -> java_null)
let set_nO_PLAYER value' = nO_PLAYER_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "NoPlayer.get_nO_PLAYER" (fun _ -> Obj.repr (get_nO_PLAYER ()))
let () = java_register_static "NoPlayer.set_nO_PLAYER" (fun value' -> set_nO_PLAYER value'; Obj.repr ())
class noPlayer () =
  object
    inherit BasicPlayer.basicPlayer ()
    
    

    method close () : unit =
        begin
        ()
        end [@@warning "-7"]
    

    method getContentType () : string =
        begin
        (StringUtil.getInstance ())#nULL_STRING
        end [@@warning "-7"]
    

    method getControl : 'return. string -> 'return = fun ((_controlType : string)) ->
        begin
        (Obj.magic ((new NullControl.nullControl ())))
        end [@@warning "-7"]
    

    method getControls : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Array.make (0) (Obj.magic 0))))
        end [@@warning "-7"]

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.media.audio.NoPlayer"
  end
let () = java_register_constructor "NoPlayer" (fun arguments -> Obj.repr (new noPlayer (Obj.obj arguments)))

let () = nO_PLAYER_cell := lazy (Obj.repr ((new noPlayer ())))


