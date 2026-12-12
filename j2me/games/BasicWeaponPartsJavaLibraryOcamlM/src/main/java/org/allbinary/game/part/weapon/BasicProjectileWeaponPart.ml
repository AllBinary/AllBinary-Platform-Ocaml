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
(* package org.allbinary.game.part.weapon *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.animation.Animation *)
(* import org.allbinary.game.combat.weapon.WeaponProperties *)
(* import org.allbinary.game.layer.weapon.WeaponLayer *)
(* import org.allbinary.game.layer.weapon.WeaponLayerCircularPool *)
(* import org.allbinary.game.score.NoScoreable *)
(* import org.allbinary.game.score.ScoreableInterface *)
(* import org.allbinary.graphics.RelativeRelationship *)
(* import org.allbinary.layer.AllBinaryLayer *)
(* import org.allbinary.layer.AllBinaryLayerManager *)

class basicProjectileWeaponPart ((animationInterface_arg : Animation.animation), (sourceLayerInterface : AllBinaryLayer.allBinaryLayer), (weaponLayerCircularStaticPool_arg : WeaponLayerCircularPool.weaponLayerCircularPool), (weaponProperties_arg : WeaponProperties.weaponProperties), (scoreableInterface_arg : ScoreableInterface.scoreableInterface), (relativeRelationship_arg : RelativeRelationship.relativeRelationship)) =
  object (self)
    inherit BasicWeaponPart.basicWeaponPart (animationInterface_arg, sourceLayerInterface, weaponProperties_arg, scoreableInterface_arg, relativeRelationship_arg)
    val mutable weaponLayerCircularStaticPool : WeaponLayerCircularPool.weaponLayerCircularPool = (Obj.magic 0)
    method weaponLayerCircularStaticPool = weaponLayerCircularStaticPool
    method set_weaponLayerCircularStaticPool value' = weaponLayerCircularStaticPool <- value'
    
    

    method processScore : 'any1 'any4 'any5. 'any1 * int * int * 'any4 * 'any5 -> unit = fun (allbinaryLayerManager, (angle : int), (otherAngle : int), weaponProperties, scoreableInterface) ->
        let allbinaryLayerManager = Obj.repr allbinaryLayerManager in
        let weaponProperties = Obj.repr weaponProperties in
        let scoreableInterface = Obj.repr scoreableInterface in
        begin
        let weaponLayer : WeaponLayer.weaponLayer ref = ref (((weaponLayerCircularStaticPool#getInstanceWeaponLayer ((self#getOwnerLayerInterface ()), ((self#relativeRelationship)#getX ()), ((self#relativeRelationship)#getY ()), ((self#relativeRelationship)#getZ ()), angle, otherAngle, (Obj.magic weaponProperties), (Obj.magic scoreableInterface))) :> WeaponLayer.weaponLayer)) in ();
        ignore ((Obj.magic allbinaryLayerManager)#append (!weaponLayer))
        end [@@warning "-7-20"]

    initializer
      begin
        ();
        (* super(...) is the inherit clause *) ();
        weaponLayerCircularStaticPool <- weaponLayerCircularStaticPool_arg
      end
    method jvmBinaryClassName () = "org.allbinary.game.part.weapon.BasicProjectileWeaponPart"
  end
let () = java_register_constructor "BasicProjectileWeaponPart" (fun arguments -> Obj.repr (new basicProjectileWeaponPart (Obj.obj arguments)))

let createBasicProjectileWeaponPart : 'any1 'any2 'return. 'any1 * 'any2 -> 'return = fun (animationInterface, weaponLayerCircularStaticPool_arg) ->
        let animationInterface = Obj.repr animationInterface in
        let weaponLayerCircularStaticPool_arg = Obj.repr weaponLayerCircularStaticPool_arg in
        begin
        (Obj.magic ((new basicProjectileWeaponPart ((Obj.magic animationInterface), (AllBinaryLayer.get_nULL_ALLBINARY_LAYER ()), (Obj.magic weaponLayerCircularStaticPool_arg), (WeaponProperties.get_nULL_WEAPON_PROPERTIES ()), (NoScoreable.getInstance ()), (RelativeRelationship.get_nULL_RELATIVE_RELATIONSHIP ())))))
        end [@@warning "-20"]
let () = java_register_static "BasicProjectileWeaponPart.createBasicProjectileWeaponPart" (fun arguments -> Obj.repr (createBasicProjectileWeaponPart (Obj.obj arguments)))


