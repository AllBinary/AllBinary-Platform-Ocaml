(*
 
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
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
(* import javax.sound.sampled.AudioFormat *)

let nULL_AUDIO_FORMAT_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_nULL_AUDIO_FORMAT : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !nULL_AUDIO_FORMAT_cell with Lazy.Undefined -> java_null)
let set_nULL_AUDIO_FORMAT value' = nULL_AUDIO_FORMAT_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "NullAudioFormat.get_nULL_AUDIO_FORMAT" (fun _ -> Obj.repr (get_nULL_AUDIO_FORMAT ()))
let () = java_register_static "NullAudioFormat.set_nULL_AUDIO_FORMAT" (fun value' -> set_nULL_AUDIO_FORMAT value'; Obj.repr ())
class nullAudioFormat () =
  object

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.media.audio.NullAudioFormat"
  end
let () = java_register_constructor "NullAudioFormat" (fun arguments -> Obj.repr (new nullAudioFormat (Obj.obj arguments)))

let () = nULL_AUDIO_FORMAT_cell := lazy (Obj.repr ((new AudioFormat.audioFormat ((AudioFormat.get_encoding ())#pCM_UNSIGNED, 0.0, 0, 0, 0, 0.0, false))))


