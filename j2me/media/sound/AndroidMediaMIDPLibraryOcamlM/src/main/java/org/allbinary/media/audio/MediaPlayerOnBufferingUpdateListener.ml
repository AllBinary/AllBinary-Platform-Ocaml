(* Generated Code Do Not Modify *)
(* package org.allbinary.media.audio *)

open Allbinary_java [@@warning "-33"]
(* import javax.microedition.media.PlayerListener *)
(* import android.media.MediaPlayer *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.string.StringMaker *)
(* import org.allbinary.string.CommonLabels *)
(* import org.allbinary.string.CommonStrings *)

class mediaPlayerOnBufferingUpdateListener (jouter : Obj.t) () =
  object
    

    method onBufferingUpdate : 'any1. 'any1 * int -> unit = fun (_mediaPlayer, (_i : int)) ->
        begin
        ()
        end [@@warning "-20"]

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.media.audio.AndroidMediaPlayerWrapperListener$MediaPlayerOnBufferingUpdateListener"
  end
let () = java_register_constructor "MediaPlayerOnBufferingUpdateListener" (fun arguments -> Obj.repr (new mediaPlayerOnBufferingUpdateListener (Obj.repr 0) (Obj.obj arguments)))


