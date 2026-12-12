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
(* package org.allbinary.platform.graphics *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import javax.microedition.lcdui.Image *)
(* import javax.microedition.lcdui.NullImage *)
(* import org.allbinary.graphics.color.BasicColor *)
(* import org.allbinary.graphics.color.BasicColorFactory *)

let nULL_PLATFORM_BITMAP_BASE_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_nULL_PLATFORM_BITMAP_BASE : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !nULL_PLATFORM_BITMAP_BASE_cell with Lazy.Undefined -> java_null)
let set_nULL_PLATFORM_BITMAP_BASE value' = nULL_PLATFORM_BITMAP_BASE_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "PlatformBitmapBase.get_nULL_PLATFORM_BITMAP_BASE" (fun _ -> Obj.repr (get_nULL_PLATFORM_BITMAP_BASE ()))
let () = java_register_static "PlatformBitmapBase.set_nULL_PLATFORM_BITMAP_BASE" (fun value' -> set_nULL_PLATFORM_BITMAP_BASE value'; Obj.repr ())
class platformBitmapBase () =
  object
    val mutable alpha : int = 0
    method alpha = alpha
    method set_alpha value' = alpha <- value'
    val mutable basicColor : BasicColor.basicColor = (Obj.magic 0)
    method basicColor = basicColor
    method set_basicColor value' = basicColor <- value'
    

    method getWidth () : int =
        begin
        0
        end
    

    method getHeight () : int =
        begin
        0
        end
    

    method getImage : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((NullImage.get_nULL_IMAGE ())))
        end

    initializer
      begin
        alpha <- 255;
        basicColor <- ((BasicColorFactory.getInstance ())#nULL_COLOR :> BasicColor.basicColor);
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.platform.graphics.PlatformBitmapBase"
  end
let () = java_register_constructor "PlatformBitmapBase" (fun arguments -> Obj.repr (new platformBitmapBase (Obj.obj arguments)))

let () = nULL_PLATFORM_BITMAP_BASE_cell := lazy (Obj.repr ((new platformBitmapBase ())))


