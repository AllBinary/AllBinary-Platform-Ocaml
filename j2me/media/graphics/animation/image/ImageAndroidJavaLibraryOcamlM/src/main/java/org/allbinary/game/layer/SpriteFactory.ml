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
(* package org.allbinary.game.layer *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import javax.microedition.lcdui.Image *)
(* import javax.microedition.lcdui.game.Sprite *)
(* import org.allbinary.string.CommonSeps *)
(* import org.allbinary.string.CommonStrings *)
(* import org.allbinary.logic.string.StringMaker *)
(* import org.allbinary.logic.communication.log.LogUtil *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "SpriteFactory.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "SpriteFactory.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class spriteFactory () =
  object
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    

    method createSprite : 'any1 'return. 'any1 * int * int -> 'return = fun (image, (frameWidth : int), (frameHeight : int)) ->
        let image = Obj.repr image in
        begin
        (Obj.magic ((Obj.obj (java_new "Sprite" (Obj.repr ((Obj.magic image), frameWidth, frameHeight, (((Obj.magic image)#getWidth ()) / frameWidth), (((Obj.magic image)#getHeight ()) / frameHeight)))))))
        end [@@warning "-20"]

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.game.layer.SpriteFactory"
  end [@@warning "-20"]
let () = java_register_constructor "SpriteFactory" (fun arguments -> Obj.repr (new spriteFactory (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "SpriteFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new spriteFactory ())))


