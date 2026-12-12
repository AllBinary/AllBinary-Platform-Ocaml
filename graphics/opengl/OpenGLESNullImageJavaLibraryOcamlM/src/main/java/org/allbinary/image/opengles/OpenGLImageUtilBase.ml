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
(* package org.allbinary.image.opengles *)

open Allbinary_java [@@warning "-33"]
(* import java.io.IOException *)
(* import java.io.InputStream *)
(* import org.allbinary.graphics.OpenGLBitmap *)
(* import org.allbinary.graphics.color.BasicColor *)

class openGLImageUtilBase () =
  object
    

    method paint : 'any1 'any2 'return. 'any1 * 'any2 * int -> 'return = fun (_alphaBitmap, _originalBitmap, (_index : int)) ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end [@@warning "-20"]

    method paint_j3 : 'any1 'any2 'return. 'any1 * 'any2 * int -> 'return = fun (_alphaBitmap, _originalBitmap, (_index : int)) ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end [@@warning "-20"]
    

    method paint_j4 : 'any1 'any2 'any4 'return. 'any1 * 'any2 * int * 'any4 -> 'return = fun (_colorBitmap, _originalBitmap, (_alpha : int), _basicColor) ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end [@@warning "-20"]
    

    method createImage : 'return. string -> 'return = fun ((_name : string)) ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method createImageFromInputStream : 'any1 'return. 'any1 -> 'return = fun (_inputStream) ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end [@@warning "-20"]

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.image.opengles.OpenGLImageUtilBase"
  end
let () = java_register_constructor "OpenGLImageUtilBase" (fun arguments -> Obj.repr (new openGLImageUtilBase (Obj.obj arguments)))


