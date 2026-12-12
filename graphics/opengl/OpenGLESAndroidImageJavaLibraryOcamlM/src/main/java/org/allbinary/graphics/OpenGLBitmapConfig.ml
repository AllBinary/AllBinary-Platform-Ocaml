(*
 
  AllBinary Open License Version 1 
  Copyright (c) 2026 AllBinary 
  
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
  
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
  
  Created By: Travis Berthelot 
   
*)
(* Generated Code Do Not Modify *)
(* package org.allbinary.graphics *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import android.graphics.Bitmap *)

class openGLBitmapConfig (bitmapConfig_arg) =
  object
    val mutable bitmapConfig : Obj.t = Obj.repr 0
    method bitmapConfig : 'r. 'r = Obj.magic bitmapConfig
    method set_bitmapConfig : 'v. 'v -> unit = fun value' -> bitmapConfig <- Obj.repr value'
    

    initializer
      begin
        ();
        bitmapConfig <- Obj.repr (bitmapConfig_arg)
      end
    method jvmBinaryClassName () = "org.allbinary.graphics.OpenGLBitmapConfig"
  end [@@warning "-20"]
let () = java_register_constructor "OpenGLBitmapConfig" (fun arguments -> Obj.repr (new openGLBitmapConfig (Obj.obj arguments)))


