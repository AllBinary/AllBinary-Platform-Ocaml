(* Generated Code Do Not Modify *)
(* package org.allbinary.media.audio.music *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import android.app.Service *)
(* import android.content.Intent *)
(* import android.media.MediaPlayer *)
(* import android.os.IBinder *)
(* import org.allbinary.android.NullAndroidCanvas *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.string.CommonLabels *)
(* import org.allbinary.string.CommonStateStrings *)
(* import org.allbinary.string.CommonStrings *)
(* import org.allbinary.thread.ARunnable *)

class musicRunnable (baseMusicService_arg, player_arg, intent_arg) =
  object (self)
    inherit ARunnable.aRunnable ()
    val mutable baseMusicService : Obj.t = Obj.repr 0
    method baseMusicService : 'r. 'r = Obj.magic baseMusicService
    method set_baseMusicService : 'v. 'v -> unit = fun value' -> baseMusicService <- Obj.repr value'
    val mutable player : Obj.t = Obj.repr 0
    method player : 'r. 'r = Obj.magic player
    method set_player : 'v. 'v -> unit = fun value' -> player <- Obj.repr value'
    val mutable intent : Obj.t = Obj.repr 0
    method intent : 'r. 'r = Obj.magic intent
    method set_intent : 'v. 'v -> unit = fun value' -> intent <- Obj.repr value'
    
    

    method run () : unit =
        begin
        let logUtil : Obj.t ref = ref ((Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))))) in ();
        let commonStrings : CommonStrings.commonStrings ref = ref (((CommonStrings.getInstance ()) :> CommonStrings.commonStrings)) in ();
        let commonStateStrings : CommonStateStrings.commonStateStrings ref = ref (((CommonStateStrings.getInstance ()) :> CommonStateStrings.commonStateStrings)) in ();
        (try
            while ((Obj.magic player)#isPlaying ()) do
                ignore ((Obj.magic (!logUtil))#putF ((Obj.magic baseMusicService)#wAITING_FOR_MUSIC_TO_END, (Obj.magic self), (!commonStateStrings)#oN_START_COMMAND));
                ignore (Unix.sleepf (Float.of_int (1200) /. 1000.0))
            done;
            ignore ((Obj.magic baseMusicService)#onStartCommandIntent ((Obj.magic intent)))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            ignore ((Obj.magic (!logUtil))#put ((!commonStrings)#eXCEPTION, (Obj.magic self), (!commonStateStrings)#oN_START_COMMAND, e))
        end)
        end [@@warning "-7"]

    initializer
      begin
        ();
        baseMusicService <- Obj.repr (baseMusicService_arg);
        player <- Obj.repr (player_arg);
        intent <- Obj.repr (intent_arg)
      end
    method jvmBinaryClassName () = "org.allbinary.media.audio.music.BaseMusicService$MusicRunnable"
  end [@@warning "-20"]
let () = java_register_constructor "MusicRunnable" (fun arguments -> Obj.repr (new musicRunnable (Obj.obj arguments)))


