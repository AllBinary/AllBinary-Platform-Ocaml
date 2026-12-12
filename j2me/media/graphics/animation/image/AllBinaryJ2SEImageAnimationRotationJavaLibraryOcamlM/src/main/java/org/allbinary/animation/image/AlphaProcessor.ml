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

let instanceC_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instanceC : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instanceC_cell with Lazy.Undefined -> java_null)
let set_instanceC value' = instanceC_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "AlphaProcessor.get_instanceC" (fun _ -> Obj.repr (get_instanceC ()))
let () = java_register_static "AlphaProcessor.set_instanceC" (fun value' -> set_instanceC value'; Obj.repr ())
class alphaProcessor () =
  object
    inherit ModifierBaseProcessor.modifierBaseProcessor ()
    

    method updateAlpha : 'any1 'any2 'any3. 'any1 * 'any2 * 'any3 * int * int -> unit = fun (imageModifierUtil, originalImage, imageToShow, (index : int), (alpha : int)) ->
        let imageModifierUtil = Obj.repr imageModifierUtil in
        let originalImage = Obj.repr originalImage in
        let imageToShow = Obj.repr imageToShow in
        begin
        ignore ((Obj.magic imageModifierUtil)#setAlpha ((Obj.magic originalImage), (Obj.magic imageToShow), index, alpha))
        end [@@warning "-7-20"]

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.animation.image.AlphaProcessor"
  end
let () = java_register_constructor "AlphaProcessor" (fun arguments -> Obj.repr (new alphaProcessor (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instanceC ()))))
        end
let () = java_register_static "AlphaProcessor.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instanceC_cell := lazy (Obj.repr ((new alphaProcessor ())))


