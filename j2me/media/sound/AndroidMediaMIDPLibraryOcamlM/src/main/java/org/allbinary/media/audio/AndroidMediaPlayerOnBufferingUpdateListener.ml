(* Generated Code Do Not Modify *)
(* package org.allbinary.media.audio *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import javax.microedition.media.PlayerListener *)
(* import android.media.MediaPlayer *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.string.StringMaker *)
(* import org.allbinary.string.CommonLabels *)
(* import org.allbinary.string.CommonStrings *)

class androidMediaPlayerOnBufferingUpdateListener (jouter : Obj.t) (androidMediaPlayerWrapperListener_arg) =
  object (self)
    inherit MediaPlayerOnBufferingUpdateListener.mediaPlayerOnBufferingUpdateListener jouter ()
    val mutable oN_BUFFERING_UPDATE : string = ""
    method oN_BUFFERING_UPDATE = oN_BUFFERING_UPDATE
    method set_oN_BUFFERING_UPDATE value' = oN_BUFFERING_UPDATE <- value'
    val mutable androidMediaPlayerWrapperListener : Obj.t = Obj.repr 0
    method androidMediaPlayerWrapperListener : 'r. 'r = Obj.magic androidMediaPlayerWrapperListener
    method set_androidMediaPlayerWrapperListener : 'v. 'v -> unit = fun value' -> androidMediaPlayerWrapperListener <- Obj.repr value'
    
    

    method onBufferingUpdate : 'any1. 'any1 * int -> unit = fun (_mediaPlayer, (i : int)) ->
        begin
        let logUtil : Obj.t ref = ref ((Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))))) in ();
        ignore ((Obj.magic (!logUtil))#putF ((java_string_of (Obj.repr ((((new StringMaker.stringMaker ())#append ("Update buffer: "))#appendint (i))#append ("%")))), (Obj.magic self), oN_BUFFERING_UPDATE));
        ignore ((Obj.magic androidMediaPlayerWrapperListener)#androidMediaPlayerWrapper#update ((Obj.magic (java_call_static "PlayerListener.get_dEVICE_UNAVAILABLE" (Obj.repr ())))))
        end [@@warning "-7-20"]

    initializer
      begin
        oN_BUFFERING_UPDATE <- "onBufferingUpdate()";
        ();
        androidMediaPlayerWrapperListener <- Obj.repr (androidMediaPlayerWrapperListener_arg)
      end
    method jvmBinaryClassName () = "org.allbinary.media.audio.AndroidMediaPlayerWrapperListener$AndroidMediaPlayerOnBufferingUpdateListener"
  end [@@warning "-20"]
let () = java_register_constructor "AndroidMediaPlayerOnBufferingUpdateListener" (fun arguments -> Obj.repr (new androidMediaPlayerOnBufferingUpdateListener (Obj.repr 0) (Obj.obj arguments)))


