(*
 
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
*)
(* Generated Code Do Not Modify *)
(* package org.allbinary.game.layer.waypoint *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.game.layer.PathFindingLayerInterface *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "WaypointRunnableLogHelper.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "WaypointRunnableLogHelper.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class waypointRunnableLogHelper () =
  object
    

    method start : 'any1. 'any1 -> unit = fun (_pathFindingLayerInterface) ->
        begin
        ()
        end [@@warning "-20"]
    

    method end_ : 'any1. 'any1 -> unit = fun (_pathFindingLayerInterface) ->
        begin
        ()
        end [@@warning "-20"]

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.game.layer.waypoint.WaypointRunnableLogHelper"
  end
let () = java_register_constructor "WaypointRunnableLogHelper" (fun arguments -> Obj.repr (new waypointRunnableLogHelper (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "WaypointRunnableLogHelper.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new waypointRunnableLogHelper ())))


