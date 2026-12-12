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
(* package org.allbinary.game.layer.building *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.game.combat.damage.DamageFloaters *)
(* import org.allbinary.game.tracking.TrackingEvent *)
(* import org.allbinary.game.tracking.TrackingEventHandler *)
(* import org.allbinary.graphics.paint.NullPaintable *)
(* import org.allbinary.graphics.paint.Paintable *)
(* import org.allbinary.logic.StdUtil *)
(* import org.allbinary.util.ABHashtable *)

let instanceC_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instanceC : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instanceC_cell with Lazy.Undefined -> java_null)
let set_instanceC value' = instanceC_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "SimulatedBuildingPropertiesFactory.get_instanceC" (fun _ -> Obj.repr (get_instanceC ()))
let () = java_register_static "SimulatedBuildingPropertiesFactory.set_instanceC" (fun value' -> set_instanceC value'; Obj.repr ())
class simulatedBuildingPropertiesFactory () =
  object (self)
    inherit BuildingPropertiesFactory.buildingPropertiesFactory ()
    

    method getEfficiencyPerLevel : 'any1. 'any1 -> int = fun (_buildingLayer) ->
        begin
        0
        end [@@warning "-7-20"]
    

    method getDamageFloaters : 'any1 'return. 'any1 -> 'return = fun (_buildingLayer) ->
        begin
        let damageFloaters : DamageFloaters.damageFloaters ref = ref (((DamageFloaters.getInstance ()) :> DamageFloaters.damageFloaters)) in ();
        (self#set_damageFloatersPaintableInterface) (Obj.magic (!damageFloaters));
        (Obj.magic (!damageFloaters))
        end [@@warning "-7-20"]
    

    method getHealthBar : 'any1 'return. 'any1 -> 'return = fun (_buildingLayer) ->
        begin
        (Obj.magic ((NullPaintable.getInstance ())))
        end [@@warning "-7-20"]
    

    method getHashtable : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (java_call_static "StdUtil.getInstance" (Obj.repr ())))#nULL_TABLE))
        end [@@warning "-7"]
    

    method getTrackingEvent : 'any1 'return. 'any1 -> 'return = fun (_buildingLayer) ->
        begin
        (Obj.magic ((new TrackingEvent.trackingEvent ((Obj.repr ((TrackingEventHandler.getInstance ())))))))
        end [@@warning "-7-20"]

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.game.layer.building.SimulatedBuildingPropertiesFactory"
  end
let () = java_register_constructor "SimulatedBuildingPropertiesFactory" (fun arguments -> Obj.repr (new simulatedBuildingPropertiesFactory (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instanceC ()))))
        end
let () = java_register_static "SimulatedBuildingPropertiesFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instanceC_cell := lazy (Obj.repr ((new simulatedBuildingPropertiesFactory ())))


