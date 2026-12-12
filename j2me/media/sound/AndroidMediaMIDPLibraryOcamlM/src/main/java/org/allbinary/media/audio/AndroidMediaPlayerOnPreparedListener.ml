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

class androidMediaPlayerOnPreparedListener (jouter : Obj.t) (androidMediaPlayerWrapperListener_arg) =
  object (self)
    inherit MediaPlayerOnPreparedListener.mediaPlayerOnPreparedListener jouter ()
    val mutable oN_PREPARE : string = ""
    method oN_PREPARE = oN_PREPARE
    method set_oN_PREPARE value' = oN_PREPARE <- value'
    val mutable androidMediaPlayerWrapperListener : Obj.t = Obj.repr 0
    method androidMediaPlayerWrapperListener : 'r. 'r = Obj.magic androidMediaPlayerWrapperListener
    method set_androidMediaPlayerWrapperListener : 'v. 'v -> unit = fun value' -> androidMediaPlayerWrapperListener <- Obj.repr value'
    
    

    method onPrepared : 'any1. 'any1 -> unit = fun (_mp) ->
        begin
        let logUtil : Obj.t ref = ref ((Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))))) in ();
        let commonStrings : CommonStrings.commonStrings ref = ref (((CommonStrings.getInstance ()) :> CommonStrings.commonStrings)) in ();
        ignore ((Obj.magic (!logUtil))#putF ((!commonStrings)#sTART, (Obj.magic self), oN_PREPARE));
        ignore ((Obj.magic androidMediaPlayerWrapperListener)#androidMediaPlayerWrapper#update ((Obj.magic (java_call_static "PlayerListener.get_dEVICE_AVAILABLE" (Obj.repr ())))))
        end [@@warning "-7-20"]

    initializer
      begin
        oN_PREPARE <- "onPrepare()";
        ();
        androidMediaPlayerWrapperListener <- Obj.repr (androidMediaPlayerWrapperListener_arg)
      end
    method jvmBinaryClassName () = "org.allbinary.media.audio.AndroidMediaPlayerWrapperListener$AndroidMediaPlayerOnPreparedListener"
  end [@@warning "-20"]
let () = java_register_constructor "AndroidMediaPlayerOnPreparedListener" (fun arguments -> Obj.repr (new androidMediaPlayerOnPreparedListener (Obj.repr 0) (Obj.obj arguments)))


