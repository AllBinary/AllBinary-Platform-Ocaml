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
(* package org.allbinary.game.input.event *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.game.input.LocalPlayerInputIdFactory *)
(* import org.allbinary.logic.util.event.EventListenerInterface *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "DownGameKeyEventHandler.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "DownGameKeyEventHandler.set_instance" (fun value' -> set_instance value'; Obj.repr ())
let instanceArray_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instanceArray : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instanceArray_cell with Lazy.Undefined -> java_null)
let set_instanceArray value' = instanceArray_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "DownGameKeyEventHandler.get_instanceArray" (fun _ -> Obj.repr (get_instanceArray ()))
let () = java_register_static "DownGameKeyEventHandler.set_instanceArray" (fun value' -> set_instanceArray value'; Obj.repr ())
class downGameKeyEventHandler () =
  object
    inherit DownGameKeyEventHandlerBase.downGameKeyEventHandlerBase () as super
    val mutable playerInputIdFactory : LocalPlayerInputIdFactory.localPlayerInputIdFactory = (Obj.magic 0)
    method playerInputIdFactory = playerInputIdFactory
    method set_playerInputIdFactory value' = playerInputIdFactory <- value'
    

    method getInstanceForDevice : 'return. int -> 'return = fun ((deviceId : int)) ->
        begin
        let playerInputId : int ref = ref ((playerInputIdFactory#getPlayerForDevice (deviceId))) in ();
        (Obj.magic ((Obj.obj (get_instanceArray ()) : DownGameKeyEventHandlerBase.downGameKeyEventHandlerBase array).(!playerInputId)))
        end [@@warning "-7"]
    

    method getInstanceForPlayer : 'return. int -> 'return = fun ((playerInputId : int)) ->
        begin
        (Obj.magic ((Obj.obj (get_instanceArray ()) : DownGameKeyEventHandlerBase.downGameKeyEventHandlerBase array).(playerInputId)))
        end [@@warning "-7"]
    
    

    method removeAllListeners () : unit =
        begin
        ignore (super#removeAllListeners ());
        for index = ((Array.length (Obj.obj (get_instanceArray ()) : DownGameKeyEventHandlerBase.downGameKeyEventHandlerBase array)) - 1) downto 0 do
            ignore ((Obj.obj (get_instanceArray ()) : DownGameKeyEventHandlerBase.downGameKeyEventHandlerBase array).(index)#removeAllListeners ())
        done
        end [@@warning "-7"]
    

    method removeListenerSingleThreaded : 'any1. 'any1 -> unit = fun (eventListenerInterface) ->
        let eventListenerInterface = Obj.repr eventListenerInterface in
        begin
        ignore (super#removeListenerSingleThreaded ((Obj.magic eventListenerInterface)));
        for index = ((Array.length (Obj.obj (get_instanceArray ()) : DownGameKeyEventHandlerBase.downGameKeyEventHandlerBase array)) - 1) downto 0 do
            ignore ((Obj.obj (get_instanceArray ()) : DownGameKeyEventHandlerBase.downGameKeyEventHandlerBase array).(index)#removeListenerSingleThreaded ((Obj.magic eventListenerInterface)))
        done
        end [@@warning "-7-20"]
    

    method removeListener : 'any1. 'any1 -> unit = fun (eventListenerInterface) ->
        let eventListenerInterface = Obj.repr eventListenerInterface in
        begin
        ignore (super#removeListener ((Obj.magic eventListenerInterface)));
        for index = ((Array.length (Obj.obj (get_instanceArray ()) : DownGameKeyEventHandlerBase.downGameKeyEventHandlerBase array)) - 1) downto 0 do
            ignore ((Obj.obj (get_instanceArray ()) : DownGameKeyEventHandlerBase.downGameKeyEventHandlerBase array).(index)#removeListener ((Obj.magic eventListenerInterface)))
        done
        end [@@warning "-7-20"]

    initializer
      begin
        playerInputIdFactory <- ((LocalPlayerInputIdFactory.getInstance ()) :> LocalPlayerInputIdFactory.localPlayerInputIdFactory);
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.game.input.event.DownGameKeyEventHandler"
  end
let () = java_register_constructor "DownGameKeyEventHandler" (fun arguments -> Obj.repr (new downGameKeyEventHandler (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "DownGameKeyEventHandler.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new downGameKeyEventHandler ())))

let () = instanceArray_cell := lazy (Obj.repr ([| (new DownGameKeyEventHandlerBase.downGameKeyEventHandlerBase ()); (new DownGameKeyEventHandlerBase.downGameKeyEventHandlerBase ()); (new DownGameKeyEventHandlerBase.downGameKeyEventHandlerBase ()); (new DownGameKeyEventHandlerBase.downGameKeyEventHandlerBase ()); (new DownGameKeyEventHandlerBase.downGameKeyEventHandlerBase ()); (new DownGameKeyEventHandlerBase.downGameKeyEventHandlerBase ()) |]))


