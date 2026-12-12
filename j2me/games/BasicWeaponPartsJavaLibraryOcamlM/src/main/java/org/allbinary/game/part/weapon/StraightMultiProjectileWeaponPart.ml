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
(* import org.allbinary.math.NoDecimalTrigTable *)

class straightMultiProjectileWeaponPart ((animationInterface_arg : Animation.animation), (sourceLayerInterface : AllBinaryLayer.allBinaryLayer), (weaponLayerCircularStaticPool_arg : WeaponLayerCircularPool.weaponLayerCircularPool), (total_arg : int), (weaponProperties_arg : WeaponProperties.weaponProperties), (scoreableInterface_arg : ScoreableInterface.scoreableInterface), (relativeRelationship_arg : RelativeRelationship.relativeRelationship)) =
  object (self)
    inherit BasicWeaponPart.basicWeaponPart (animationInterface_arg, sourceLayerInterface, weaponProperties_arg, scoreableInterface_arg, relativeRelationship_arg)
    val mutable weaponLayerCircularStaticPool : WeaponLayerCircularPool.weaponLayerCircularPool = (Obj.magic 0)
    method weaponLayerCircularStaticPool = weaponLayerCircularStaticPool
    method set_weaponLayerCircularStaticPool value' = weaponLayerCircularStaticPool <- value'
    val mutable total : int = 0
    method total = total
    method set_total value' = total <- value'
    val mutable noDecimalTrigTable : NoDecimalTrigTable.noDecimalTrigTable = (Obj.magic 0)
    method noDecimalTrigTable = noDecimalTrigTable
    method set_noDecimalTrigTable value' = noDecimalTrigTable <- value'
    
    

    method processScore : 'any1 'any4 'any5. 'any1 * int * int * 'any4 * 'any5 -> unit = fun (allbinaryLayerManager, (angle : int), (otherAngle : int), weaponProperties, scoreableInterface) ->
        let allbinaryLayerManager = Obj.repr allbinaryLayerManager in
        let weaponProperties = Obj.repr weaponProperties in
        let scoreableInterface = Obj.repr scoreableInterface in
        begin
        let sourceLayerInterface : AllBinaryLayer.allBinaryLayer ref = ref (((self#getOwnerLayerInterface ()) :> AllBinaryLayer.allBinaryLayer)) in ();
        let reducedWidth : int ref = ref ((((((!sourceLayerInterface)#getWidth ()) * 8) / 10))) in ();
        let halfWidth : int ref = ref (((!reducedWidth asr 1))) in ();
        let x : int ref = ref (((self#relativeRelationship)#getX ())) in ();
        let y : int ref = ref (((self#relativeRelationship)#getY ())) in ();
        let sine : int ref = ref (0) in ();
        let beamX : int ref = ref (0) in ();
        let cosine : int ref = ref (0) in ();
        let beamY : int ref = ref (0) in ();
        let weaponLayer : WeaponLayer.weaponLayer ref = ref (((Obj.magic 0) :> WeaponLayer.weaponLayer)) in ();
        let increment : int ref = ref ((!reducedWidth / ((total - 1)))) in ();
        let next : int ref = ref ((- !halfWidth)) in ();
        for _index = 0 to total - 1 do
            sine := ((!next * (noDecimalTrigTable#sin (angle))));
            beamX := (java_int32 (((!sine / noDecimalTrigTable#sCALE))));
            cosine := ((!next * (noDecimalTrigTable#cos (angle))));
            beamY := (- (java_int32 (((!cosine / noDecimalTrigTable#sCALE)))));
            weaponLayer := (weaponLayerCircularStaticPool#getInstanceWeaponLayer (!sourceLayerInterface, (!x + !beamX), (!y + !beamY), 0, angle, otherAngle, (Obj.magic weaponProperties), (Obj.magic scoreableInterface)));
            ignore ((Obj.magic allbinaryLayerManager)#append (!weaponLayer));
            next := (!next + !increment)
        done
        end [@@warning "-7-20"]

    initializer
      begin
        noDecimalTrigTable <- ((NoDecimalTrigTable.getInstance ()) :> NoDecimalTrigTable.noDecimalTrigTable);
        ();
        (* super(...) is the inherit clause *) ();
        total <- total_arg;
        weaponLayerCircularStaticPool <- weaponLayerCircularStaticPool_arg
      end
    method jvmBinaryClassName () = "org.allbinary.game.part.weapon.StraightMultiProjectileWeaponPart"
  end
let () = java_register_constructor "StraightMultiProjectileWeaponPart" (fun arguments -> Obj.repr (new straightMultiProjectileWeaponPart (Obj.obj arguments)))

let createStraightMultiProjectileWeaponPart : 'any1 'any2 'return. 'any1 * 'any2 -> 'return = fun (animationInterface, weaponLayerCircularStaticPool_arg) ->
        let animationInterface = Obj.repr animationInterface in
        let weaponLayerCircularStaticPool_arg = Obj.repr weaponLayerCircularStaticPool_arg in
        begin
        (Obj.magic ((new straightMultiProjectileWeaponPart ((Obj.magic animationInterface), (AllBinaryLayer.get_nULL_ALLBINARY_LAYER ()), (Obj.magic weaponLayerCircularStaticPool_arg), 2, (WeaponProperties.get_nULL_WEAPON_PROPERTIES ()), (NoScoreable.getInstance ()), (RelativeRelationship.get_nULL_RELATIVE_RELATIONSHIP ())))))
        end [@@warning "-20"]
let () = java_register_static "StraightMultiProjectileWeaponPart.createStraightMultiProjectileWeaponPart" (fun arguments -> Obj.repr (createStraightMultiProjectileWeaponPart (Obj.obj arguments)))


