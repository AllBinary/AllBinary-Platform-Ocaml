(*
 
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
*)
(* Generated Code Do Not Modify *)
(* package org.allbinary.game.layer.pickup *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.animation.Animation *)
(* import org.allbinary.layer.AllBinaryLayer *)

let nULL_PICKED_UP_LAYER_FACTORY_BASE_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_nULL_PICKED_UP_LAYER_FACTORY_BASE : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !nULL_PICKED_UP_LAYER_FACTORY_BASE_cell with Lazy.Undefined -> java_null)
let set_nULL_PICKED_UP_LAYER_FACTORY_BASE value' = nULL_PICKED_UP_LAYER_FACTORY_BASE_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "PickedUpLayerInterfaceFactoryBase.get_nULL_PICKED_UP_LAYER_FACTORY_BASE" (fun _ -> Obj.repr (get_nULL_PICKED_UP_LAYER_FACTORY_BASE ()))
let () = java_register_static "PickedUpLayerInterfaceFactoryBase.set_nULL_PICKED_UP_LAYER_FACTORY_BASE" (fun value' -> set_nULL_PICKED_UP_LAYER_FACTORY_BASE value'; Obj.repr ())
class pickedUpLayerInterfaceFactoryBase () =
  object
    

    method getIconLayer : 'return. unit -> 'return = fun () ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method getAnimationInterface : 'return. unit -> 'return = fun () ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method getPickedUpLayerType : 'return. unit -> 'return = fun () ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactoryBase"
  end
let () = java_register_constructor "PickedUpLayerInterfaceFactoryBase" (fun arguments -> Obj.repr (new pickedUpLayerInterfaceFactoryBase (Obj.obj arguments)))

let () = nULL_PICKED_UP_LAYER_FACTORY_BASE_cell := lazy (Obj.repr ((new pickedUpLayerInterfaceFactoryBase ())))


