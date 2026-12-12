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
(* package org.allbinary.media.image *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "ImageStrings.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "ImageStrings.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class imageStrings () =
  object
    val mutable pNG : string = ""
    method pNG = pNG
    method set_pNG value' = pNG <- value'
    val mutable pNG_EXTENSION : string = ""
    method pNG_EXTENSION = pNG_EXTENSION
    method set_pNG_EXTENSION value' = pNG_EXTENSION <- value'

    initializer
      begin
        pNG <- "PNG";
        pNG_EXTENSION <- ".png";
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.media.image.ImageStrings"
  end
let () = java_register_constructor "ImageStrings" (fun arguments -> Obj.repr (new imageStrings (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "ImageStrings.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new imageStrings ())))


