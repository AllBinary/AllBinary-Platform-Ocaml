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
(* package org.allbinary.game.layer.pickup *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.animation.Animation *)
(* import org.allbinary.animation.NullAnimationFactory *)
(* import org.allbinary.layer.AllBinaryLayer *)
(* import org.allbinary.string.CommonStrings *)
(* import org.allbinary.util.ABHashtable *)
(* import org.allbinary.util.BasicArrayList *)

let nULL_COUNTED_PICKUP_LAYER_FACTORY_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_nULL_COUNTED_PICKUP_LAYER_FACTORY : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !nULL_COUNTED_PICKUP_LAYER_FACTORY_cell with Lazy.Undefined -> java_null)
let set_nULL_COUNTED_PICKUP_LAYER_FACTORY value' = nULL_COUNTED_PICKUP_LAYER_FACTORY_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "CountedPickedUpLayerInterfaceFactory.get_nULL_COUNTED_PICKUP_LAYER_FACTORY" (fun _ -> Obj.repr (get_nULL_COUNTED_PICKUP_LAYER_FACTORY ()))
let () = java_register_static "CountedPickedUpLayerInterfaceFactory.set_nULL_COUNTED_PICKUP_LAYER_FACTORY" (fun value' -> set_nULL_COUNTED_PICKUP_LAYER_FACTORY value'; Obj.repr ())
class countedPickedUpLayerInterfaceFactory ((pickeUpLayerType : PickedUpLayerType.pickedUpLayerType), (iconLayer_arg : IconLayer.iconLayer), (animationInterface_arg : Animation.animation)) =
  object (self)
    inherit PickedUpLayerInterfaceFactory.pickedUpLayerInterfaceFactory (pickeUpLayerType, iconLayer_arg, animationInterface_arg)
    val mutable id : int = 0
    method id = id
    method set_id value' = id <- value'
    
    

    method getNextInstance : 'any1 'return. 'any1 * int * int * int -> 'return = fun (_hashtable, (_x : int), (_y : int), (_z : int)) ->
        begin
        raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr ((CommonStrings.getInstance ())#nOT_IMPLEMENTED)))
        end [@@warning "-7-20"]
    

    method getTotal () : int =
        begin
        (- 1)
        end [@@warning "-7"]
    

    method getId () : int =
        begin
        id
        end [@@warning "-7"]

    initializer
      begin
        ();
        (* super(...) is the inherit clause *) ();
        let list : BasicArrayList.basicArrayList ref = ref ((((CountedPickedUpLayerInterfaceFactoryPool.getInstance ())#getList ()) :> BasicArrayList.basicArrayList)) in ();
        id <- ((!list)#size ());
        ignore ((!list)#add ((Obj.magic self)))
      end
    method jvmBinaryClassName () = "org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactory"
  end
let () = java_register_constructor "CountedPickedUpLayerInterfaceFactory" (fun arguments -> Obj.repr (new countedPickedUpLayerInterfaceFactory (Obj.obj arguments)))

let () = nULL_COUNTED_PICKUP_LAYER_FACTORY_cell := lazy (Obj.repr ((new countedPickedUpLayerInterfaceFactory ((PickedUpLayerTypeFactory.getInstance ())#nONE, (IconLayer.get_nULL_ICON_LAYER ()), ((NullAnimationFactory.getFactoryInstance ())#getInstance (0))))))


