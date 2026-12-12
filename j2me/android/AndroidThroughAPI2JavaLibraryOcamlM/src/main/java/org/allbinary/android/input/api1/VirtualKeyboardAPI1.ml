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
(* package org.allbinary.android.input.api1 *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.android.input.VirtualKeyboard *)
(* import org.allbinary.input.event.VirtualKeyboardEventListenerInterface *)
(* import android.app.Activity *)
(* import org.allbinary.input.event.VirtualKeyboardEvent *)
(* import org.allbinary.logic.util.event.AllBinaryEventObject *)

let mIN_API : int ref = ref (1)
let get_mIN_API () = !mIN_API
let set_mIN_API value' = mIN_API := value'
let () = java_register_static "VirtualKeyboardAPI1.get_mIN_API" (fun _ -> Obj.repr (get_mIN_API ()))
let () = java_register_static "VirtualKeyboardAPI1.set_mIN_API" (fun value' -> set_mIN_API (Obj.obj value'); Obj.repr ())
let mAX_API : int ref = ref (2)
let get_mAX_API () = !mAX_API
let set_mAX_API value' = mAX_API := value'
let () = java_register_static "VirtualKeyboardAPI1.get_mAX_API" (fun _ -> Obj.repr (get_mAX_API ()))
let () = java_register_static "VirtualKeyboardAPI1.set_mAX_API" (fun value' -> set_mAX_API (Obj.obj value'); Obj.repr ())
class virtualKeyboardAPI1 (_activity) =
  object
    inherit VirtualKeyboard.virtualKeyboard () as super
    
    

    method onVirtualKeyboardEvent : 'any1. 'any1 -> unit = fun (virtualKeyboardEvent) ->
        let virtualKeyboardEvent = Obj.repr virtualKeyboardEvent in
        begin
        ignore (super#onVirtualKeyboardEvent ((Obj.magic virtualKeyboardEvent)))
        end [@@warning "-7-20"]
    

    method onEvent : 'any1. 'any1 -> unit = fun (eventObject) ->
        let eventObject = Obj.repr eventObject in
        begin
        ignore (super#onEvent ((Obj.magic eventObject)))
        end [@@warning "-7-20"]

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.android.input.api1.VirtualKeyboardAPI1"
  end
let () = java_register_constructor "VirtualKeyboardAPI1" (fun arguments -> Obj.repr (new virtualKeyboardAPI1 (Obj.obj arguments)))


