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
(* package org.allbinary.game.layer.weapon *)

open Allbinary_java [@@warning "-33"]
(* import org.allbinary.animation.Animation *)
(* import org.allbinary.game.multiplayer.layer.RemoteInfo *)
(* import org.allbinary.graphics.Rectangle *)
(* import org.allbinary.physics.movement.Movement *)
(* import org.allbinary.view.ViewPositionBase *)

class damageWeaponLayer ((name_arg : string), remoteInfo, (movement_arg : Movement.movement), (animationInterface_arg : Animation.animation), (destroyedAnimationInterface_arg : Animation.animation), (rectangle : Rectangle.rectangle), (viewPosition_arg : ViewPositionBase.viewPositionBase), (_username : string), (_actorSessionId : int), (_id : int), (multiPlayerType_arg : int)) =
  object (self)
    inherit WeaponLayer.weaponLayer (name_arg, remoteInfo, multiPlayerType_arg, movement_arg, animationInterface_arg, destroyedAnimationInterface_arg, rectangle, viewPosition_arg)
    

    initializer
      begin
        ();
        (* super(...) is the inherit clause *) ();
        ignore (self#setCollidableInferface ((new CollidableDamageWeaponBehavior.collidableDamageWeaponBehavior (true))))
      end
    method jvmBinaryClassName () = "org.allbinary.game.layer.weapon.DamageWeaponLayer"
  end
let () = java_register_constructor "DamageWeaponLayer" (fun arguments -> Obj.repr (new damageWeaponLayer (Obj.obj arguments)))


