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
(* package org.allbinary.animation.image *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import javax.microedition.lcdui.Image *)
(* import org.allbinary.media.image.ImageModifierUtil *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "AlphaBaseProcessor.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "AlphaBaseProcessor.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class alphaBaseProcessor () =
  object
    

    method setAlpha : 'any1 'any2 'any3. 'any1 * 'any2 * 'any3 * int -> unit = fun (_imageModifierUtil, _originalImage, _imageToShow, (_alpha : int)) ->
        begin
        ()
        end [@@warning "-20"]

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.animation.image.AlphaBaseProcessor"
  end
let () = java_register_constructor "AlphaBaseProcessor" (fun arguments -> Obj.repr (new alphaBaseProcessor (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "AlphaBaseProcessor.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new alphaBaseProcessor ())))


