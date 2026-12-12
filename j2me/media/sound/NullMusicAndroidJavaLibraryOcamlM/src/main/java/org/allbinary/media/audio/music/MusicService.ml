(*
 
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
*)
(* Generated Code Do Not Modify *)
(* package org.allbinary.media.audio.music *)

open Allbinary_java [@@warning "-33"]
(* import org.allbinary.media.audio.music.BaseMusicService *)

class musicService () =
  object
    inherit BaseMusicService.baseMusicService ()

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.media.audio.music.MusicService"
  end
let () = java_register_constructor "MusicService" (fun arguments -> Obj.repr (new musicService (Obj.obj arguments)))


