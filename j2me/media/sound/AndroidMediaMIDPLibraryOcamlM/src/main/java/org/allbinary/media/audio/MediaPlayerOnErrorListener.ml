(* Generated Code Do Not Modify *)
(* package org.allbinary.media.audio *)

open Allbinary_java [@@warning "-33"]
(* import javax.microedition.media.PlayerListener *)
(* import android.media.MediaPlayer *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.string.StringMaker *)
(* import org.allbinary.string.CommonLabels *)
(* import org.allbinary.string.CommonStrings *)

class mediaPlayerOnErrorListener (jouter : Obj.t) () =
  object
    

    method onError : 'any1. 'any1 * int * int -> bool = fun (_mp, (_what : int), (_extra : int)) ->
        begin
        false
        end [@@warning "-20"]

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.media.audio.AndroidMediaPlayerWrapperListener$MediaPlayerOnErrorListener"
  end
let () = java_register_constructor "MediaPlayerOnErrorListener" (fun arguments -> Obj.repr (new mediaPlayerOnErrorListener (Obj.repr 0) (Obj.obj arguments)))


