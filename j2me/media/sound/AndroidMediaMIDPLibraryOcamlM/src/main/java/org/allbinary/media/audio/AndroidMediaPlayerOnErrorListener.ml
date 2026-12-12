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

class androidMediaPlayerOnErrorListener (jouter : Obj.t) (androidMediaPlayerWrapperListener_arg) =
  object (self)
    inherit MediaPlayerOnErrorListener.mediaPlayerOnErrorListener jouter ()
    val mutable oN_ERROR : string = ""
    method oN_ERROR = oN_ERROR
    method set_oN_ERROR value' = oN_ERROR <- value'
    val mutable androidMediaPlayerWrapperListener : Obj.t = Obj.repr 0
    method androidMediaPlayerWrapperListener : 'r. 'r = Obj.magic androidMediaPlayerWrapperListener
    method set_androidMediaPlayerWrapperListener : 'v. 'v -> unit = fun value' -> androidMediaPlayerWrapperListener <- Obj.repr value'
    
    

    method onError : 'any1. 'any1 * int * int -> bool = fun (_mp, (what : int), (extra : int)) ->
        begin
        let logUtil : Obj.t ref = ref ((Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))))) in ();
        ignore ((Obj.magic (!logUtil))#putF ((java_string_of (Obj.repr ((((((new StringMaker.stringMaker ())#append ((CommonLabels.getInstance ())#sTART_LABEL))#append ("What: "))#appendint (what))#append (" Extra: "))#appendint (extra)))), (Obj.magic self), oN_ERROR));
        ignore ((Obj.magic androidMediaPlayerWrapperListener)#androidMediaPlayerWrapper#update ((Obj.magic (java_call_static "PlayerListener.get_eRROR" (Obj.repr ())))));
        true
        end [@@warning "-7-20"]

    initializer
      begin
        oN_ERROR <- "onError()";
        ();
        androidMediaPlayerWrapperListener <- Obj.repr (androidMediaPlayerWrapperListener_arg)
      end
    method jvmBinaryClassName () = "org.allbinary.media.audio.AndroidMediaPlayerWrapperListener$AndroidMediaPlayerOnErrorListener"
  end [@@warning "-20"]
let () = java_register_constructor "AndroidMediaPlayerOnErrorListener" (fun arguments -> Obj.repr (new androidMediaPlayerOnErrorListener (Obj.repr 0) (Obj.obj arguments)))


