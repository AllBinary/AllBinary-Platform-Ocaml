(*
 
  AllBinary Open License Version 1 
  Copyright (c) 2006 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
*)
(* Generated Code Do Not Modify *)
(* package org.allbinary.game.layer.geological.resources *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "GeologicalResourceInfoHudPaintableSingleton.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "GeologicalResourceInfoHudPaintableSingleton.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class geologicalResourceInfoHudPaintableSingleton () =
  object

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.game.layer.geological.resources.GeologicalResourceInfoHudPaintableSingleton"
  end
let () = java_register_constructor "GeologicalResourceInfoHudPaintableSingleton" (fun arguments -> Obj.repr (new geologicalResourceInfoHudPaintableSingleton (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.obj (get_instance ()) : GeologicalResourceInfoHudPaintable.geologicalResourceInfoHudPaintable)))
        end
let () = java_register_static "GeologicalResourceInfoHudPaintableSingleton.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new GeologicalResourceInfoHudPaintable.geologicalResourceInfoHudPaintable ())))


