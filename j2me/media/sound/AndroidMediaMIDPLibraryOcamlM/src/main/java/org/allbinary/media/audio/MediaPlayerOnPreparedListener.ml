(* Generated Code Do Not Modify *)
(* package org.allbinary.media.audio *)

open Allbinary_java [@@warning "-33"]
(* import javax.microedition.media.PlayerListener *)
(* import android.media.MediaPlayer *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.string.StringMaker *)
(* import org.allbinary.string.CommonLabels *)
(* import org.allbinary.string.CommonStrings *)

class mediaPlayerOnPreparedListener (jouter : Obj.t) () =
  object
    

    method onPrepared : 'any1. 'any1 -> unit = fun (_mp) ->
        begin
        ()
        end [@@warning "-20"]

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.media.audio.AndroidMediaPlayerWrapperListener$MediaPlayerOnPreparedListener"
  end
let () = java_register_constructor "MediaPlayerOnPreparedListener" (fun arguments -> Obj.repr (new mediaPlayerOnPreparedListener (Obj.repr 0) (Obj.obj arguments)))


