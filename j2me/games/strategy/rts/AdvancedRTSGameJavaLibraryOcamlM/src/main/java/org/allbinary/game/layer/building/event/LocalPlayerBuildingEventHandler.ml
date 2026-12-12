(*
 
  AllBinary Open License Version 1 
  Copyright (c) 2002 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot  
*)
(* Generated Code Do Not Modify *)
(* package org.allbinary.game.layer.building.event *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.game.layer.RTSLayerEvent *)
(* import org.allbinary.logic.util.event.AllBinaryEventObject *)
(* import org.allbinary.logic.util.event.EventListenerInterface *)
(* import org.allbinary.logic.util.event.handler.BasicEventHandler *)

let eventHandler_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_eventHandler : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !eventHandler_cell with Lazy.Undefined -> java_null)
let set_eventHandler value' = eventHandler_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "LocalPlayerBuildingEventHandler.get_eventHandler" (fun _ -> Obj.repr (get_eventHandler ()))
let () = java_register_static "LocalPlayerBuildingEventHandler.set_eventHandler" (fun value' -> set_eventHandler value'; Obj.repr ())
class localPlayerBuildingEventHandler () =
  object
    inherit BasicEventHandler.basicEventHandler ()
    
    

    method process : 'any1 'any2. 'any1 * 'any2 -> unit = fun (eventObject, eventListenerInterface) ->
        let eventObject = Obj.repr eventObject in
        let eventListenerInterface = Obj.repr eventListenerInterface in
        begin
        let buildingEventListenerInterface : BuildingEventListenerInterface.buildingEventListenerInterface ref = ref ((((Obj.magic (Obj.magic eventListenerInterface))) :> BuildingEventListenerInterface.buildingEventListenerInterface)) in ();
        ignore ((!buildingEventListenerInterface)#onBuildingEvent ((Obj.magic (Obj.magic eventObject))))
        end [@@warning "-7-20"]

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.game.layer.building.event.LocalPlayerBuildingEventHandler"
  end
let () = java_register_constructor "LocalPlayerBuildingEventHandler" (fun arguments -> Obj.repr (new localPlayerBuildingEventHandler (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_eventHandler ()))))
        end
let () = java_register_static "LocalPlayerBuildingEventHandler.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = eventHandler_cell := lazy (Obj.repr ((new localPlayerBuildingEventHandler ())))


