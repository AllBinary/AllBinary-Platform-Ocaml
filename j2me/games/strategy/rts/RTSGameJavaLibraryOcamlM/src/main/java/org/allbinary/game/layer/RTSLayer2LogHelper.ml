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
(* package org.allbinary.game.layer *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "RTSLayer2LogHelper.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "RTSLayer2LogHelper.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class rTSLayer2LogHelper () =
  object
    

    method steeringUp : 'any1. 'any1 -> unit = fun (_pathFindingLayerInterface) ->
        begin
        ()
        end [@@warning "-20"]
    

    method steeringFireOrStop : 'any1. 'any1 -> unit = fun (_pathFindingLayerInterface) ->
        begin
        ()
        end [@@warning "-20"]
    

    method buildingAbove : 'any1. 'any1 -> unit = fun (_pathFindingLayerInterface) ->
        begin
        ()
        end [@@warning "-20"]
    

    method buildingChaseLeft : 'any1. 'any1 * int -> unit = fun (_pathFindingLayerInterface, (_angle : int)) ->
        begin
        ()
        end [@@warning "-20"]
    

    method buildingChaseRight : 'any1. 'any1 * int -> unit = fun (_pathFindingLayerInterface, (_angle : int)) ->
        begin
        ()
        end [@@warning "-20"]
    

    method buildingDown : 'any1. 'any1 -> unit = fun (_pathFindingLayerInterface) ->
        begin
        ()
        end [@@warning "-20"]
    

    method buildingChaseDown : 'any1. 'any1 * int -> unit = fun (_pathFindingLayerInterface, (_angle : int)) ->
        begin
        ()
        end [@@warning "-20"]
    

    method buildingChaseUp : 'any1. 'any1 * int -> unit = fun (_pathFindingLayerInterface, (_angle : int)) ->
        begin
        ()
        end [@@warning "-20"]
    

    method buildingLeft () : unit =
        begin
        ()
        end
    

    method buildingRight () : unit =
        begin
        ()
        end

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.game.layer.RTSLayer2LogHelper"
  end
let () = java_register_constructor "RTSLayer2LogHelper" (fun arguments -> Obj.repr (new rTSLayer2LogHelper (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "RTSLayer2LogHelper.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new rTSLayer2LogHelper ())))


