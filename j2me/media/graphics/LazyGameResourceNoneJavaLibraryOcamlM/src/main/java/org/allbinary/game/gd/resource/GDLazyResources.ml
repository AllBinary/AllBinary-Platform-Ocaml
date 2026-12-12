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
let () = java_register_static "GDLazyResources.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "GDLazyResources.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class gDLazyResources () =
  object
    val mutable imageResourceWidthArray : int array = (Obj.magic 0)
    method imageResourceWidthArray = imageResourceWidthArray
    method set_imageResourceWidthArray value' = imageResourceWidthArray <- value'
    val mutable imageResourceHeightArray : int array = (Obj.magic 0)
    method imageResourceHeightArray = imageResourceHeightArray
    method set_imageResourceHeightArray value' = imageResourceHeightArray <- value'
    val mutable requiredResourcesBeforeLoadingArray : string array = (Obj.magic 0)
    method requiredResourcesBeforeLoadingArray = requiredResourcesBeforeLoadingArray
    method set_requiredResourcesBeforeLoadingArray value' = requiredResourcesBeforeLoadingArray <- value'

    initializer
      begin
        imageResourceWidthArray <- [|  |];
        imageResourceHeightArray <- [|  |];
        requiredResourcesBeforeLoadingArray <- [|  |];
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.game.gd.resource.GDLazyResources"
  end
let () = java_register_constructor "GDLazyResources" (fun arguments -> Obj.repr (new gDLazyResources (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "GDLazyResources.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new gDLazyResources ())))


