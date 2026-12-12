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
(* package org.allbinary.graphics.color *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.awt *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "ColorUtil.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "ColorUtil.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class colorUtil () =
  object
    

    method isGreyishOrWhiteLike : 'any1. 'any1 -> bool = fun (color) ->
        let color = Obj.repr color in
        try
        begin
        if ((((abs ((((Obj.magic color)#getRed ()) - ((Obj.magic color)#getGreen ())))) > 20) || ((abs ((((Obj.magic color)#getRed ()) - ((Obj.magic color)#getBlue ())))) > 20)) || ((abs ((((Obj.magic color)#getGreen ()) - ((Obj.magic color)#getBlue ())))) > 20)) then begin
            raise (Java_return (Obj.repr (false)))
        end;
        true
        end
        with Java_return value -> Obj.obj value [@@warning "-20"]
    

    method isDark : 'any1. 'any1 -> bool = fun (color) ->
        let color = Obj.repr color in
        try
        begin
        if (((((Obj.magic color)#getRed ()) < 0x77) && (((Obj.magic color)#getRed ()) < 0x77)) && (((Obj.magic color)#getRed ()) < 0x77)) then begin
            raise (Java_return (Obj.repr (true)))
        end;
        false
        end
        with Java_return value -> Obj.obj value [@@warning "-20"]

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.graphics.color.ColorUtil"
  end
let () = java_register_constructor "ColorUtil" (fun arguments -> Obj.repr (new colorUtil (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "ColorUtil.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new colorUtil ())))


