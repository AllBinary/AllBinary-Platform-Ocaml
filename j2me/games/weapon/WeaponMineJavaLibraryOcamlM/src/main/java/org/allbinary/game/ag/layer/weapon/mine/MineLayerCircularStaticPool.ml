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
(* package org.allbinary.game.ag.layer.weapon.mine *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.game.layer.weapon.WeaponLayerCircularPool *)
(* import org.allbinary.view.ViewPositionFactoryInterface *)

let wEAPON_LAYER_CIRCULAR_STATIC_POOL_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_wEAPON_LAYER_CIRCULAR_STATIC_POOL : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !wEAPON_LAYER_CIRCULAR_STATIC_POOL_cell with Lazy.Undefined -> java_null)
let set_wEAPON_LAYER_CIRCULAR_STATIC_POOL value' = wEAPON_LAYER_CIRCULAR_STATIC_POOL_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "MineLayerCircularStaticPool.get_wEAPON_LAYER_CIRCULAR_STATIC_POOL" (fun _ -> Obj.repr (get_wEAPON_LAYER_CIRCULAR_STATIC_POOL ()))
let () = java_register_static "MineLayerCircularStaticPool.set_wEAPON_LAYER_CIRCULAR_STATIC_POOL" (fun value' -> set_wEAPON_LAYER_CIRCULAR_STATIC_POOL value'; Obj.repr ())
class mineLayerCircularStaticPool () =
  object

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.game.ag.layer.weapon.mine.MineLayerCircularStaticPool"
  end
let () = java_register_constructor "MineLayerCircularStaticPool" (fun arguments -> Obj.repr (new mineLayerCircularStaticPool (Obj.obj arguments)))

let init : 'any1. 'any1 -> unit = fun (viewPositionFactoryInterface) ->
        let viewPositionFactoryInterface = Obj.repr viewPositionFactoryInterface in
        begin
        ignore (Obj.magic (java_call_static "MineCountedPickedUpLayerInterfaceFactory.init" (Obj.repr ())));
        ignore ((Obj.obj (get_wEAPON_LAYER_CIRCULAR_STATIC_POOL ()) : WeaponLayerCircularPool.weaponLayerCircularPool)#initAllBinaryLayerCircularPool ((new MineLayerFactory.mineLayerFactory ((Obj.magic viewPositionFactoryInterface))), 20))
        end [@@warning "-20"]

and getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.obj (get_wEAPON_LAYER_CIRCULAR_STATIC_POOL ()) : WeaponLayerCircularPool.weaponLayerCircularPool)))
        end
let () = java_register_static "MineLayerCircularStaticPool.init" (fun arguments -> Obj.repr (init (Obj.obj arguments)))
let () = java_register_static "MineLayerCircularStaticPool.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = wEAPON_LAYER_CIRCULAR_STATIC_POOL_cell := lazy (Obj.repr ((new WeaponLayerCircularPool.weaponLayerCircularPool ())))


