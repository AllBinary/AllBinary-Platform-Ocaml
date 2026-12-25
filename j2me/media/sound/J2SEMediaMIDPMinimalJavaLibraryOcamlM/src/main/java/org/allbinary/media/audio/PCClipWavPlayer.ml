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
(* import org.allbinary.thread.ARunnable *)
(* import java.io.ByteArrayInputStream *)
(* import java.io.ByteArrayOutputStream *)
(* import java.io.InputStream *)
(* import javax.sound.sampled.AudioFormat *)
(* import javax.microedition.media.control.RateControl *)
(* import javax.microedition.media.MidpMediaControl *)
(* import javax.microedition.media.MediaException *)
(* import javax.microedition.media.Player *)
(* import javax.microedition.media.PlayerListener *)
(* import javax.sound.sampled.AudioInputStream *)
(* import javax.sound.sampled.AudioSystem *)
(* import javax.sound.sampled.Clip *)
(* import javax.sound.sampled.BooleanControl *)
(* import javax.sound.sampled.FloatControl *)
(* import javax.sound.sampled.LineEvent *)
(* import javax.sound.sampled.LineListener *)
(* import org.allbinary.logic.NullUtil *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.communication.log.PreLogUtil *)
(* import org.allbinary.logic.string.StringUtil *)
(* import org.allbinary.thread.MusicThreadPool *)

let nORMAL_RATE : int = 100000
let get_nORMAL_RATE () = nORMAL_RATE
let () = java_register_static "PCClipWavPlayer.get_nORMAL_RATE" (fun _ -> Obj.repr (get_nORMAL_RATE ()))
class pCClipWavPlayer (inputStream) =
  object (self)
    inherit BasicPlayer.basicPlayer () as super
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable clip : Obj.t = Obj.repr 0
    method clip : 'r. 'r = Obj.magic clip
    method set_clip : 'v. 'v -> unit = fun value' -> clip <- Obj.repr value'
    val mutable sourceFormat : Obj.t = Obj.repr 0
    method sourceFormat : 'r. 'r = Obj.magic sourceFormat
    method set_sourceFormat : 'v. 'v -> unit = fun value' -> sourceFormat <- Obj.repr value'
    val mutable samples : int array = (Obj.magic 0)
    method samples = samples
    method set_samples value' = samples <- value'
    val mutable rate : int = 0
    method rate = rate
    method set_rate value' = rate <- value'
    val mutable nextStartMicros : int = 0
    method nextStartMicros = nextStartMicros
    method set_nextStartMicros value' = nextStartMicros <- value'
    val mutable request : int = 0
    method request = request
    method set_request value' = request <- value'
    

    method getMediaTime () : int =
        begin
    (java_synchronized (Obj.repr self) (fun () -> begin
        let position : int ref = ref (((Obj.magic clip)#getMicrosecondPosition ())) in ();
        let duration : int ref = ref (((Obj.magic clip)#getMicrosecondLength ())) in ();
        let offset : int ref = ref ((if (((self#getLoopCount ()) < 0) && (!duration > 0)) then (!position mod !duration) else !position)) in ();
        (Float.to_int (Float.round ((((float_of_int (!offset)) *. (float_of_int (rate))) /. (float_of_int (nORMAL_RATE))))))
    end))
        end [@@warning "-7"]
    

    method setMediaTime ((micros : int)) : int =
        begin
    (java_synchronized (Obj.repr self) (fun () -> begin
        let position : int ref = ref ((Stdlib.max (0) ((Stdlib.min ((Float.to_int (Float.round ((((float_of_int (micros)) *. (float_of_int (nORMAL_RATE))) /. (float_of_int (rate))))))) (((Obj.magic clip)#getMicrosecondLength ())))))) in ();
        ignore ((Obj.magic clip)#setMicrosecondPosition (!position));
        if (not ((Obj.magic clip)#isRunning ())) then begin
            nextStartMicros <- !position
        end;
        (self#getMediaTime ())
    end))
        end [@@warning "-7"]
    
    

    method open_ : 'return. int -> 'return = fun ((newRate : int)) ->
        begin
        let frequency : float ref = ref (((((Obj.magic sourceFormat)#getSampleRate ()) *. (float_of_int (newRate))) /. (float_of_int (nORMAL_RATE)))) in ();
        let playback : Obj.t ref = ref ((Obj.repr (new AudioFormat.audioFormat (((Obj.magic sourceFormat)#getEncoding ()), !frequency, ((Obj.magic sourceFormat)#getSampleSizeInBits ()), ((Obj.magic sourceFormat)#getChannels ()), ((Obj.magic sourceFormat)#getFrameSize ()), !frequency, ((Obj.magic sourceFormat)#isBigEndian ()))))) in ();
        let raw : Obj.t ref = ref ((Obj.repr (new AudioInputStream.audioInputStream ((new java_byte_array_input_stream (samples)), (Obj.magic !playback), ((Array.length samples) / ((Obj.magic (!playback))#getFrameSize ())))))) in ();
        let output : Obj.t ref = ref ((Obj.repr (if ((((Obj.magic sourceFormat)#getChannels ()) == 1) && (((Obj.magic sourceFormat)#getSampleSizeInBits ()) == 16)) then (new AudioFormat.audioFormat (((Obj.magic sourceFormat)#getEncoding ()), ((Obj.magic sourceFormat)#getSampleRate ()), 16, 2, 4, ((Obj.magic sourceFormat)#getFrameRate ()), ((Obj.magic sourceFormat)#isBigEndian ()))) else (Obj.magic sourceFormat)))) in ();
        let opened : Obj.t ref = ref ((Obj.repr (AudioSystem.getClip ()))) in ();
        (try
        let stream : Obj.t ref = ref ((Obj.repr (if ((newRate = nORMAL_RATE) && ((Obj.repr (Obj.magic !output)) == (Obj.repr (Obj.magic sourceFormat)))) then (Obj.magic !raw) else (AudioSystem.getAudioInputStream ((Obj.magic !output), (Obj.magic !raw)))))) in ();
        Fun.protect ~finally:(fun () -> if not (Obj.is_int (Obj.repr !stream)) then ignore ((Obj.magic !stream)#close ()); ()) (fun () -> begin
            ignore ((Obj.magic (!opened))#open_ ((Obj.magic !stream)));
            if (Obj.magic (java_call_static "Boolean.getBoolean" (Obj.repr ("allbinary.test.mute")))) then begin
                if (not ((Obj.magic (!opened))#isControlSupported ((BooleanControl.get_type_ ())#mUTE))) then begin
                    raise (Allbinary_java_exception.java_exception "IllegalStateException" (Obj.repr ("The test requires a mute-capable mixer")))
                end;
                ignore (((Obj.magic ((Obj.magic (!opened))#getControl ((BooleanControl.get_type_ ())#mUTE))))#setValue (true))
            end;
            ignore ((Obj.magic (!opened))#addLineListener ((Obj.magic self)));
            (Obj.magic ((Obj.magic !opened)))
        end)
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | failure -> begin
            ignore ((Obj.magic (!opened))#close ());
            raise failure
        end)
        end [@@warning "-7"]
    

    method getRate () : int =
        begin
    (java_synchronized (Obj.repr self) (fun () -> begin
        rate
    end))
        end [@@warning "-7"]
    

    method getMinRate () : int =
        begin
        (nORMAL_RATE / 2)
        end [@@warning "-7"]
    

    method getMaxRate () : int =
        begin
        (nORMAL_RATE * 4)
        end [@@warning "-7"]
    

    method setRate ((requested : int)) : int =
        try
        begin
    (java_synchronized (Obj.repr self) (fun () -> begin
        let next : int ref = ref ((Stdlib.min ((self#getMaxRate ())) ((Stdlib.max ((self#getMinRate ())) (requested))))) in ();
        if ((!next = rate) || (not ((Obj.magic clip)#isOpen ()))) then begin
            raise (Java_return (Obj.repr (rate)))
        end;
        (try
            let replacement : Obj.t ref = ref ((Obj.repr (self#open_ (!next)))) in ();
            let previous : Obj.t ref = ref ((Obj.repr (Obj.magic clip))) in ();
            let volume : float ref = ref ((self#getVolume ())) in ();
            let active : bool ref = ref (((Obj.magic (!previous))#isRunning ())) in ();
            let position : int ref = ref ((self#getMediaTime ())) in ();
            ignore ((Obj.magic (!previous))#removeLineListener ((Obj.magic self)));
            ignore ((Obj.magic (!previous))#stop ());
            clip <- Obj.repr ((Obj.magic !replacement));
            rate <- !next;
            ignore ((Obj.magic (!previous))#close ());
            (self#setVolumeF ((Stdlib.min (1.) (!volume))));
            ignore (self#setMediaTime (!position));
            if !active then begin
                nextStartMicros <- 0;
                ignore ((Obj.magic (!replacement))#loop ((self#clipRepeatCount ())));
                ignore ((Obj.magic (!replacement))#start ())
            end
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | failure -> begin
            ignore ((Obj.magic logUtil)#put ((self#commonStrings)#eXCEPTION, (Obj.magic self), (self#commonStrings)#pROCESS, failure))
        end);
        rate
    end))
        end
        with Java_return value -> Obj.obj value [@@warning "-7"]
    

    method close () : unit =
        begin
    (java_synchronized (Obj.repr self) (fun () -> begin
        request <- request + 1;
        ignore ((Obj.magic clip)#removeLineListener ((Obj.magic self)));
        ignore ((Obj.magic clip)#stop ());
        ignore ((Obj.magic clip)#close ());
        samples <- (NullUtil.getInstance ())#nULL_BYTE_ARRAY;
        ignore (self#setState ((Obj.magic (java_call_static "Player.get_cLOSED" (Obj.repr ())))))
    end))
        end [@@warning "-7"]
    

    method getContentType () : string =
        begin
        (StringUtil.getInstance ())#eMPTY_STRING
        end [@@warning "-7"]
    

    method start () : unit =
        begin
    (java_synchronized (Obj.repr self) (fun () -> begin
        ignore (self#setState ((Obj.magic (java_call_static "Player.get_sTARTED" (Obj.repr ())))));
        let token : int ref = ref ((request <- request + 1; request)) in ();
        ignore ((MusicThreadPool.getInstance ())#runTask ((Obj.magic (let outer_self = self in object (self)
            inherit ARunnable.aRunnable () as super
            

            method run () : unit =
                begin
                (try
                    (outer_self#start2 (!token))
                with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
                    ignore (Obj.magic (java_call_static "PreLogUtil.putOE" (Obj.repr ((Obj.magic commonStrings)#eXCEPTION, (Obj.magic self), (Obj.magic commonStrings)#pROCESS, e))))
                end)
                end
        end))))
    end))
        end [@@warning "-7"]
    

    method clipRepeatCount () : int =
        begin
        let count : int ref = ref ((self#getLoopCount ())) in ();
        (if (!count < 0) then (Clip.get_lOOP_CONTINUOUSLY ()) else (Stdlib.max (0) ((!count - 1))))
        end [@@warning "-7"]
    

    method start2 ((token : int)) : unit =
        try
        begin
    (java_synchronized (Obj.repr self) (fun () -> begin
        if ((token <> request) || ((self#getState ()) == (Obj.magic (java_call_static "Player.get_cLOSED" (Obj.repr ()))))) then begin
            raise (Java_return (Obj.repr (())))
        end;
        ignore ((Obj.magic clip)#setMicrosecondPosition (nextStartMicros));
        nextStartMicros <- 0;
        ignore ((Obj.magic clip)#loop ((self#clipRepeatCount ())));
        ignore ((Obj.magic clip)#start ());
        ignore (super#start ())
    end))
        end
        with Java_return value -> Obj.obj value [@@warning "-7"]
    

    method stop () : unit =
        begin
    (java_synchronized (Obj.repr self) (fun () -> begin
        request <- request + 1;
        ignore ((Obj.magic clip)#stop ());
        ignore (super#stop ())
    end))
        end [@@warning "-7"]
    

    method getControl : 'return. string -> 'return = fun ((controlType : string)) ->
        try
        begin
        if (("RateControl" = controlType) || ("javax.microedition.media.control.RateControl" = controlType)) then begin
            raise (Java_return (Obj.repr ((Obj.magic self))))
        end;
        (Obj.magic ((new NullControl.nullControl ())))
        end
        with Java_return value -> Obj.obj value [@@warning "-7"]
    

    method getControls : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ([| (Obj.magic self) |]))
        end [@@warning "-7"]
    

    method setVolume ((leftVolume : int), (rightVolume : int)) : unit =
        begin
        let louder : int ref = ref ((Stdlib.max (leftVolume) (rightVolume))) in ();
        (self#setVolumeF (((float_of_int (!louder)) /. 100.0)));
        if ((Obj.magic clip)#isControlSupported ((FloatControl.get_type_ ())#bALANCE)) then begin
            let balance : Obj.t ref = ref ((Obj.repr (Obj.magic ((Obj.magic clip)#getControl ((FloatControl.get_type_ ())#bALANCE))))) in ();
            ignore ((Obj.magic (!balance))#setValue ((if (!louder = 0) then 0. else ((float_of_int (((rightVolume - leftVolume)))) /. (float_of_int (!louder))))))
        end
        end [@@warning "-7"]
    

    method getVolume () : float =
        begin
        let masterGainFloatControl : Obj.t ref = ref ((Obj.repr (Obj.magic ((Obj.magic clip)#getControl ((FloatControl.get_type_ ())#mASTER_GAIN))))) in ();
        (Float.pow (10.) (((java_to_float (Obj.repr (((Obj.magic (!masterGainFloatControl))#getValue ()))) /. 20.))))
        end [@@warning "-7"]
    

    method setVolumeF ((volume : float)) : unit =
        begin
        if ((volume < 0.) || (volume > 1.)) then begin
            raise (Allbinary_java_exception.java_exception "IllegalArgumentException" (Obj.repr (("Volume: " ^ java_string_of (Obj.repr (volume))))))
        end;
        let masterGainFloatControl : Obj.t ref = ref ((Obj.repr (Obj.magic ((Obj.magic clip)#getControl ((FloatControl.get_type_ ())#mASTER_GAIN))))) in ();
        let gain : float ref = ref ((if (volume = 0.) then ((Obj.magic (!masterGainFloatControl))#getMinimum ()) else (20. *. (Float.log10 (volume))))) in ();
        ignore ((Obj.magic (!masterGainFloatControl))#setValue ((Stdlib.max (((Obj.magic (!masterGainFloatControl))#getMinimum ())) ((Stdlib.min (!gain) (((Obj.magic (!masterGainFloatControl))#getMaximum ())))))))
        end [@@warning "-7"]
    

    method getDuration () : int =
        begin
        (((Obj.magic clip)#getMicrosecondLength ()) / 1000)
        end [@@warning "-7"]
    

    method update : 'any1. 'any1 -> unit = fun (event) ->
        let event = Obj.repr event in
        try
        begin
    (java_synchronized (Obj.repr self) (fun () -> begin
        if (((Obj.repr ((Obj.magic event)#getLine ())) != (Obj.repr (Obj.magic clip))) || ((self#getState ()) == (Obj.magic (java_call_static "Player.get_cLOSED" (Obj.repr ()))))) then begin
            raise (Java_return (Obj.repr (())))
        end;
        if (((Obj.magic event)#getType ())#equals ((LineEvent.get_type_ ())#sTOP)) then begin
            if (((Obj.magic clip)#isRunning ()) || (((Obj.magic clip)#getFramePosition ()) < ((Obj.magic clip)#getFrameLength ()))) then begin
                raise (Java_return (Obj.repr (())))
            end;
            ignore (self#setState ((Obj.magic (java_call_static "Player.get_pREFETCHED" (Obj.repr ())))));
            let size : int ref = ref (((self#listenersList)#size ())) in ();
            for index = 0 to !size - 1 do
                let listener : Obj.t ref = ref ((Obj.repr (Obj.magic ((self#listenersList)#get (index))))) in ();
                ignore ((Obj.magic (!listener))#playerUpdate ((Obj.magic self), (Obj.magic (java_call_static "PlayerListener.get_eND_OF_MEDIA" (Obj.repr ()))), (Obj.magic 0)))
            done
        end
    end))
        end
        with Java_return value -> Obj.obj value [@@warning "-7-20"]

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        clip <- (Obj.repr (new NullClip.nullClip ()));
        sourceFormat <- (Obj.repr (NullAudioFormat.get_nULL_AUDIO_FORMAT ()));
        samples <- (NullUtil.getInstance ())#nULL_BYTE_ARRAY;
        rate <- nORMAL_RATE;
        ();
        (try
        let audio : Obj.t ref = ref ((Obj.repr (AudioSystem.getAudioInputStream (inputStream)))) in ();
        Fun.protect ~finally:(fun () -> if not (Obj.is_int (Obj.repr !audio)) then ignore ((Obj.magic !audio)#close ()); ()) (fun () -> begin
            sourceFormat <- Obj.repr (((Obj.magic (!audio))#getFormat ()));
            let bytes : java_byte_array_output_stream ref = ref ((new java_byte_array_output_stream ())) in ();
            let buffer : int array ref = ref ((Array.make (8192) 0)) in ();
            let count : int ref = ref (0) in ();
            while (((count := ((Obj.magic (!audio))#read (!buffer)); !count)) <> (- 1)) do
                ignore ((!bytes)#write (!buffer, 0, !count))
            done;
            samples <- ((!bytes)#toByteArray ());
            clip <- Obj.repr ((self#open_ (nORMAL_RATE)))
        end)
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | failure -> begin
            ignore ((Obj.magic logUtil)#put ((self#commonStrings)#eXCEPTION, (Obj.magic self), (self#commonStrings)#cONSTRUCTOR, failure))
        end)
      end
    method jvmBinaryClassName () = "org.allbinary.media.audio.PCClipWavPlayer"
  end [@@warning "-20"]
let () = java_register_constructor "PCClipWavPlayer" (fun arguments -> Obj.repr (new pCClipWavPlayer (Obj.obj arguments)))


