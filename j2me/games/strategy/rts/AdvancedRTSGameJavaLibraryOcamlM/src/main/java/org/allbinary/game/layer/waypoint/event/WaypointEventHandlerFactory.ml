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
(* package org.allbinary.game.layer.waypoint.event *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.game.identification.Group *)

let eventHandlerArray_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_eventHandlerArray : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !eventHandlerArray_cell with Lazy.Undefined -> java_null)
let set_eventHandlerArray value' = eventHandlerArray_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "WaypointEventHandlerFactory.get_eventHandlerArray" (fun _ -> Obj.repr (get_eventHandlerArray ()))
let () = java_register_static "WaypointEventHandlerFactory.set_eventHandlerArray" (fun value' -> set_eventHandlerArray value'; Obj.repr ())
class waypointEventHandlerFactory () =
  object

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.game.layer.waypoint.event.WaypointEventHandlerFactory"
  end
let () = java_register_constructor "WaypointEventHandlerFactory" (fun arguments -> Obj.repr (new waypointEventHandlerFactory (Obj.obj arguments)))

let getInstance : 'any1 'return. 'any1 -> 'return = fun (groupInterface) ->
        let groupInterface = Obj.repr groupInterface in
        begin
        let groupId : int ref = ref (((Obj.magic groupInterface)#getGroupId ())) in ();
        (Obj.magic ((Obj.obj (get_eventHandlerArray ()) : WaypointEventHandler.waypointEventHandler array).(!groupId)))
        end [@@warning "-20"]

and removeAll () : unit =
        begin
        for index = ((Array.length (Obj.obj (get_eventHandlerArray ()) : WaypointEventHandler.waypointEventHandler array)) - 1) downto 0 do
            ignore ((Obj.obj (get_eventHandlerArray ()) : WaypointEventHandler.waypointEventHandler array).(index)#removeAllListeners ())
        done
        end
let () = java_register_static "WaypointEventHandlerFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))
let () = java_register_static "WaypointEventHandlerFactory.removeAll" (fun arguments -> Obj.repr (removeAll (Obj.obj arguments)))

let () = eventHandlerArray_cell := lazy (Obj.repr ([| (new WaypointEventHandler.waypointEventHandler ()); (new WaypointEventHandler.waypointEventHandler ()); (new WaypointEventHandler.waypointEventHandler ()); (new WaypointEventHandler.waypointEventHandler ()); (new WaypointEventHandler.waypointEventHandler ()); (new WaypointEventHandler.waypointEventHandler ()); (new WaypointEventHandler.waypointEventHandler ()); (new WaypointEventHandler.waypointEventHandler ()); (new WaypointEventHandler.waypointEventHandler ()); (new WaypointEventHandler.waypointEventHandler ()) |]))


