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
(* import org.allbinary.game.combat.damage.PtsDamageFloaters *)
(* import org.allbinary.game.configuration.feature.Features *)
(* import org.allbinary.game.configuration.feature.GameFeatureFactory *)
(* import org.allbinary.game.graphics.hud.BasicHudFactory *)
(* import org.allbinary.game.health.HealthBar *)
(* import org.allbinary.game.health.HealthBarTwodAnimation *)
(* import org.allbinary.game.tracking.TrackingEvent *)
(* import org.allbinary.graphics.paint.NullPaintable *)
(* import org.allbinary.graphics.paint.Paintable *)
(* import org.allbinary.layer.AllBinaryLayer *)
(* import org.allbinary.logic.StdUtil *)
(* import org.allbinary.util.ABHashtable *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "BuildingPropertiesFactory.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "BuildingPropertiesFactory.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class buildingPropertiesFactory () =
  object
    val mutable damageFloatersPaintableInterface : Paintable.paintable = (Obj.magic 0)
    method damageFloatersPaintableInterface = damageFloatersPaintableInterface
    method set_damageFloatersPaintableInterface value' = damageFloatersPaintableInterface <- value'
    

    method getEfficiencyPerLevel : 'any1. 'any1 -> int = fun (buildingLayer) ->
        let buildingLayer = Obj.repr buildingLayer in
        begin
        ((10000 / ((Obj.magic buildingLayer)#getMaxLevel ())) + (10000 mod ((Obj.magic buildingLayer)#getMaxLevel ())))
        end [@@warning "-20"]
    

    method getDamageFloaters : 'any1 'return. 'any1 -> 'return = fun (buildingLayer) ->
        let buildingLayer = Obj.repr buildingLayer in
        begin
        let damageFloaters : DamageFloaters.damageFloaters ref = ref (((DamageFloaters.getInstance ()) :> DamageFloaters.damageFloaters)) in ();
        if ((Features.getInstance ())#isFeature ((GameFeatureFactory.getInstance ())#dAMAGE_FLOATERS)) then begin
            damageFloaters := ((new PtsDamageFloaters.ptsDamageFloaters ((Obj.magic buildingLayer))) :> DamageFloaters.damageFloaters);
            damageFloatersPaintableInterface <- (!damageFloaters :> Paintable.paintable)
        end else begin
            damageFloaters := (new DamageFloaters.damageFloaters ())
        end;
        (Obj.magic (!damageFloaters))
        end [@@warning "-20"]
    

    method getHealthBar : 'any1 'return. 'any1 -> 'return = fun (buildingLayer) ->
        let buildingLayer = Obj.repr buildingLayer in
        begin
        let healthBar : Paintable.paintable ref = ref (((NullPaintable.getInstance ()) :> Paintable.paintable)) in ();
        if ((Features.getInstance ())#isFeature ((GameFeatureFactory.getInstance ())#hEALTH_BARS)) then begin
            healthBar := ((new HealthBar.healthBar ((Obj.magic buildingLayer), ((Obj.magic buildingLayer)#getHealthInterface ()), ((new HealthBarTwodAnimation.healthBarTwodAnimation ((Obj.magic (Obj.magic buildingLayer)), (BasicHudFactory.getInstance ())#bOTTOMLEFT)) : HealthBarTwodAnimation.healthBarTwodAnimation :> HealthBarAnimation.healthBarAnimation), (- 1))) :> Paintable.paintable)
        end;
        (Obj.magic (!healthBar))
        end [@@warning "-20"]
    

    method getHashtable : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic (((Obj.magic (Allbinary_java_null.java_non_null "StdUtil.getInstance" (java_call_static "StdUtil.getInstance" (Obj.repr ()))))#createHashtable ())))
        end
    

    method getTrackingEvent : 'any1 'return. 'any1 -> 'return = fun (buildingLayer) ->
        let buildingLayer = Obj.repr buildingLayer in
        begin
        (Obj.magic ((new TrackingEvent.trackingEvent ((Obj.repr ((Obj.magic buildingLayer)))))))
        end [@@warning "-20"]

    initializer
      begin
        damageFloatersPaintableInterface <- ((NullPaintable.getInstance ()) :> Paintable.paintable);
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.game.layer.building.BuildingPropertiesFactory"
  end
let () = java_register_constructor "BuildingPropertiesFactory" (fun arguments -> Obj.repr (new buildingPropertiesFactory (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "BuildingPropertiesFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new buildingPropertiesFactory ())))


