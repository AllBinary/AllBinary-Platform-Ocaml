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
(* import org.allbinary.game.configuration.feature.Features *)
(* import org.allbinary.game.configuration.feature.GameFeatureFactory *)
(* import org.allbinary.graphics.opengles.OpenGLFeatureUtil *)
(* import org.allbinary.layer.AllBinaryLayer *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "LayerCollisionUtil.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "LayerCollisionUtil.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class layerCollisionUtil () =
  object
    val mutable collisionProcessor : CollisionProcessor.collisionProcessor = (Obj.magic 0)
    method collisionProcessor = collisionProcessor
    method set_collisionProcessor value' = collisionProcessor <- value'
    
    

    method isCollision : 'any1 'any2. 'any1 * 'any2 -> bool = fun (myLayer, myLayer2) ->
        let myLayer = Obj.repr myLayer in
        let myLayer2 = Obj.repr myLayer2 in
        begin
        (collisionProcessor#isCollision ((Obj.magic myLayer), (Obj.magic myLayer2)))
        end [@@warning "-20"]

    initializer
      begin
        ();
        let features : Features.features ref = ref (((Features.getInstance ()) :> Features.features)) in ();
        let gameFeatureFactory : GameFeatureFactory.gameFeatureFactory ref = ref (((GameFeatureFactory.getInstance ()) :> GameFeatureFactory.gameFeatureFactory)) in ();
        if (((Obj.magic (Allbinary_java_null.java_non_null "OpenGLFeatureUtil.getInstance" (java_call_static "OpenGLFeatureUtil.getInstance" (Obj.repr ()))))#isAnyThreed ()) && (not ((!features)#isFeature ((!gameFeatureFactory)#cOLLISIONS_FORCED_TWO_DIMENSIONAL)))) then begin
            collisionProcessor <- ((new CollisionThreedProcessor.collisionThreedProcessor ()) :> CollisionProcessor.collisionProcessor)
        end else begin
            collisionProcessor <- ((new Collision2DProcessor.collision2DProcessor ()) :> CollisionProcessor.collisionProcessor)
        end
      end
    method jvmBinaryClassName () = "org.allbinary.game.collision.LayerCollisionUtil"
  end
let () = java_register_constructor "LayerCollisionUtil" (fun arguments -> Obj.repr (new layerCollisionUtil (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "LayerCollisionUtil.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new layerCollisionUtil ())))


