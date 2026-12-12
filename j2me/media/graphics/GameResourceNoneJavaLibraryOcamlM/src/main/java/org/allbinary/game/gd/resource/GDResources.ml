(*

  AllBinary Open License Version 1
  Copyright (c) 2011 AllBinary
  
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
  
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
  
  Created By: Travis Berthelot
    
*)
(* Generated Code Do Not Modify *)
(* package org.allbinary.game.gd.resource *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "GDResources.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "GDResources.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class gDResources () =
  object
    val mutable resourceStringArray : string array = (Obj.magic 0)
    method resourceStringArray = resourceStringArray
    method set_resourceStringArray value' = resourceStringArray <- value'
    val mutable currentLayoutRequiredTotal : int = 0
    method currentLayoutRequiredTotal = currentLayoutRequiredTotal
    method set_currentLayoutRequiredTotal value' = currentLayoutRequiredTotal <- value'

    initializer
      begin
        resourceStringArray <- [|  |];
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.game.gd.resource.GDResources"
  end
let () = java_register_constructor "GDResources" (fun arguments -> Obj.repr (new gDResources (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "GDResources.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new gDResources ())))


