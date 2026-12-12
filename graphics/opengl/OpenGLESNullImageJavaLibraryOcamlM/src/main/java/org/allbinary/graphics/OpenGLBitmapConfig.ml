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

class openGLBitmapConfig ((bitmapConfig_arg : Obj.t)) =
  object
    val mutable bitmapConfig : Obj.t = (Obj.magic 0)
    method bitmapConfig = bitmapConfig
    method set_bitmapConfig value' = bitmapConfig <- value'
    

    initializer
      begin
        ();
        bitmapConfig <- (Obj.repr (bitmapConfig_arg))
      end
    method jvmBinaryClassName () = "org.allbinary.graphics.OpenGLBitmapConfig"
  end
let () = java_register_constructor "OpenGLBitmapConfig" (fun arguments -> Obj.repr (new openGLBitmapConfig (Obj.obj arguments)))


