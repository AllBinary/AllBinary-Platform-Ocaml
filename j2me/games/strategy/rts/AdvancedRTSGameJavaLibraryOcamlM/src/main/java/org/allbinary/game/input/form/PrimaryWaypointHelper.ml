(*
 
  AllBinary Open License Version 1 
  Copyright (c) 2006 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
*)
(* Generated Code Do Not Modify *)
(* package org.allbinary.game.input.form *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.game.layer.NullPathFindingLayer *)
(* import org.allbinary.game.layer.PathFindingLayerInterface *)
(* import org.allbinary.game.layer.waypoint.WaypointLayer *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "PrimaryWaypointHelper.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "PrimaryWaypointHelper.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class primaryWaypointHelper () =
  object
    val mutable waypointLayer : PathFindingLayerInterface.pathFindingLayerInterface = (Obj.magic 0)
    method waypointLayer = waypointLayer
    method set_waypointLayer value' = waypointLayer <- value'
    
    

    method getWaypointLayer : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic (waypointLayer))
        end
    

    method setWaypointLayer : 'any1. 'any1 -> unit = fun (waypointLayer_arg) ->
        let waypointLayer_arg = Obj.repr waypointLayer_arg in
        begin
        waypointLayer <- ((Obj.magic waypointLayer_arg) :> PathFindingLayerInterface.pathFindingLayerInterface)
        end [@@warning "-20"]

    initializer
      begin
        waypointLayer <- ((NullPathFindingLayer.get_nULL_PATH_FINDING_LAYER ()) :> PathFindingLayerInterface.pathFindingLayerInterface);
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.game.input.form.PrimaryWaypointHelper"
  end
let () = java_register_constructor "PrimaryWaypointHelper" (fun arguments -> Obj.repr (new primaryWaypointHelper (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "PrimaryWaypointHelper.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new primaryWaypointHelper ())))


