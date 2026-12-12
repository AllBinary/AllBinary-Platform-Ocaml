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
(* package org.allbinary.game.collision *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.layer.AllBinaryLayer *)

class collidableAlwaysPickupNeverCollideBehavior () =
  object
    inherit CollidableNeverCollideBehavior.collidableNeverCollideBehavior (true)
    
    

    method getCollisionTypeWith : 'any1 'return. 'any1 -> 'return = fun (_layerInterface) ->
        begin
        (Obj.magic ((CollisionTypeFactory.getInstance ())#pICKUP))
        end [@@warning "-7-20"]

    initializer
      begin
        ();
        (* super(...) is the inherit clause *) ()
      end
    method jvmBinaryClassName () = "org.allbinary.game.collision.CollidableAlwaysPickupNeverCollideBehavior"
  end
let () = java_register_constructor "CollidableAlwaysPickupNeverCollideBehavior" (fun arguments -> Obj.repr (new collidableAlwaysPickupNeverCollideBehavior (Obj.obj arguments)))


