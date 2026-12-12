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
(* package org.allbinary.animation.caption *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import javax.microedition.lcdui.Graphics *)
(* import org.allbinary.animation.Animation *)
(* import org.allbinary.graphics.color.BasicColor *)

let iNSTANCE_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_iNSTANCE : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !iNSTANCE_cell with Lazy.Undefined -> java_null)
let set_iNSTANCE value' = iNSTANCE_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "CaptionAnimationHelperBase.get_iNSTANCE" (fun _ -> Obj.repr (get_iNSTANCE ()))
let () = java_register_static "CaptionAnimationHelperBase.set_iNSTANCE" (fun value' -> set_iNSTANCE value'; Obj.repr ())
class captionAnimationHelperBase () =
  object
    inherit Animation.animation ()
    

    method isShowing () : bool =
        begin
        false
        end [@@warning "-7"]
    

    method tick () : unit =
        begin
        ()
        end [@@warning "-7"]
    

    method update : 'any2. string * 'any2 -> unit = fun ((_message : string), _basicColor) ->
        begin
        ()
        end [@@warning "-7-20"]
    

    method paintXY : 'any1. 'any1 * int * int -> unit = fun (_graphics, (_x : int), (_y : int)) ->
        begin
        ()
        end [@@warning "-7-20"]

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.animation.caption.CaptionAnimationHelperBase"
  end
let () = java_register_constructor "CaptionAnimationHelperBase" (fun arguments -> Obj.repr (new captionAnimationHelperBase (Obj.obj arguments)))

let () = iNSTANCE_cell := lazy (Obj.repr ((new captionAnimationHelperBase ())))


