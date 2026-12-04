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
(* package org.allbinary.graphics.displayable.event *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.logic.util.event.AllBinaryEventObject *)
(* import org.allbinary.logic.util.event.EventListenerInterface *)
(* import org.allbinary.logic.util.event.handler.BasicEventHandler *)

class lastDisplayChangeEventHandler () =
  object
    inherit BasicEventHandler.basicEventHandler ()
    
    

    method process : 'any1 'any2. 'any1 * 'any2 -> unit = fun (eventObject, eventListenerInterface) ->
        let eventObject = Obj.repr eventObject in
        let eventListenerInterface = Obj.repr eventListenerInterface in
        begin
        let displayChangeEventListener : DisplayChangeEventListener.displayChangeEventListener ref = ref ((((Obj.magic (Obj.magic eventListenerInterface))) :> DisplayChangeEventListener.displayChangeEventListener)) in ();
        ignore ((!displayChangeEventListener)#onDisplayChangeEvent ((Obj.magic (Obj.magic eventObject))))
        end [@@warning "-7-20"]

    initializer
      begin
        ();
        ()
      end
  end
let () = java_register_constructor "LastDisplayChangeEventHandler" (fun arguments -> Obj.repr (new lastDisplayChangeEventHandler (Obj.obj arguments)))

let sINGLETON = (new lastDisplayChangeEventHandler ())
let get_sINGLETON () = sINGLETON
let () = java_register_static "LastDisplayChangeEventHandler.get_sINGLETON" (fun _ -> Obj.repr (get_sINGLETON ()))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic (sINGLETON))
        end
let () = java_register_static "LastDisplayChangeEventHandler.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))


