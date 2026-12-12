(* Generated Code Do Not Modify *)
(* package org.allbinary.media.audio.music *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.thread.ARunnable *)
(* import javax.microedition.media.Player *)
(* import javax.microedition.media.PlayerListener *)
(* import org.allbinary.AvianUtil *)
(* import org.allbinary.logic.communication.log.PreLogUtil *)
(* import org.allbinary.logic.string.StringMaker *)
(* import org.allbinary.logic.string.StringUtil *)
(* import org.allbinary.media.audio.NoSound *)
(* import org.allbinary.media.audio.PlayerStateUtil *)
(* import org.allbinary.media.audio.Sound *)
(* import org.allbinary.string.CommonLabels *)
(* import org.allbinary.string.CommonSeps *)
(* import org.allbinary.string.CommonStrings *)
(* import org.allbinary.time.GameTickTimeDelayHelper *)
(* import org.allbinary.time.GameTickTimeDelayHelperFactory *)
(* import org.allbinary.time.TimeDelayHelper *)
(* import org.allbinary.util.BasicArrayList *)
(* import org.allbinary.util.BasicArrayListUtil *)

class musicManagerPlayerListener (jouter : Obj.t) (musicManager_arg) =
  object (self)
    val mutable musicManager : Obj.t = Obj.repr 0
    method musicManager : 'r. 'r = Obj.magic musicManager
    method set_musicManager : 'v. 'v -> unit = fun value' -> musicManager <- Obj.repr value'
    
    

    method playerUpdate : 'any1 'any3. 'any1 * string * 'any3 -> unit = fun (_player, (event : string), _eventData) ->
        begin
        ignore (Obj.magic (java_call_static "PreLogUtil.put" (Obj.repr (event, (Obj.magic self), (Obj.magic musicManager)#commonStrings#pROCESS))));
        if (((event = (Obj.magic (java_call_static "PlayerListener.get_eND_OF_MEDIA" (Obj.repr ())))) || (event = (Obj.magic (java_call_static "PlayerListener.get_sTOPPED" (Obj.repr ()))))) || (event = (Obj.magic (java_call_static "PlayerListener.get_cLOSED" (Obj.repr ()))))) then begin
            ignore ((Obj.magic musicManager)#reset ())
        end
        end [@@warning "-20"]

    initializer
      begin
        ();
        musicManager <- Obj.repr (musicManager_arg)
      end
    method jvmBinaryClassName () = "org.allbinary.media.audio.music.MusicManager$MusicManagerPlayerListener"
  end [@@warning "-20"]
let () = java_register_constructor "MusicManagerPlayerListener" (fun arguments -> Obj.repr (new musicManagerPlayerListener (Obj.repr 0) (Obj.obj arguments)))


