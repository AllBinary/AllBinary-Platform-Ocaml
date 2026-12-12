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
(* package org.allbinary.game.input *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.game.input.event.GameKeyEvent *)
(* import org.allbinary.layer.AllBinaryLayerManager *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "GameInputProcessor.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "GameInputProcessor.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class gameInputProcessor () =
  object
    
    

    method processEvent : 'any1 'any2. 'any1 * 'any2 -> unit = fun (_allbinaryLayerManager, _gameKeyEvent) ->
        begin
        ()
        end [@@warning "-20"]
    

    method processReleasedEvent : 'any1 'any2. 'any1 * 'any2 -> unit = fun (_allbinaryLayerManager, _gameKeyEvent) ->
        begin
        ()
        end [@@warning "-20"]
    

    method processAnalog : 'any1 'any2. 'any1 * 'any2 * int -> unit = fun (_allbinaryLayerManager, _gameKeyEvent, (_analogValue : int)) ->
        begin
        ()
        end [@@warning "-20"]
    

    method process : 'any1. 'any1 * int -> unit = fun (_allbinaryLayerManager, (_keyAsInteger : int)) ->
        begin
        ()
        end [@@warning "-20"]
    

    method processReleased : 'any1. 'any1 * int -> unit = fun (_allbinaryLayerManager, (_keyAsInteger : int)) ->
        begin
        ()
        end [@@warning "-20"]

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.game.input.GameInputProcessor"
  end
let () = java_register_constructor "GameInputProcessor" (fun arguments -> Obj.repr (new gameInputProcessor (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "GameInputProcessor.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new gameInputProcessor ())))


