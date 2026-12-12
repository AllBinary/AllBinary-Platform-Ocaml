(*
 
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
*)
(* Generated Code Do Not Modify *)
(* package org.allbinary.view *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import javax.microedition.lcdui.Displayable *)
(* import javax.microedition.midlet.MIDlet *)

let nULL_EMULATOR_VIEW_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_nULL_EMULATOR_VIEW : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !nULL_EMULATOR_VIEW_cell with Lazy.Undefined -> java_null)
let set_nULL_EMULATOR_VIEW value' = nULL_EMULATOR_VIEW_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "NullEmulatorView.get_nULL_EMULATOR_VIEW" (fun _ -> Obj.repr (get_nULL_EMULATOR_VIEW ()))
let () = java_register_static "NullEmulatorView.set_nULL_EMULATOR_VIEW" (fun value' -> set_nULL_EMULATOR_VIEW value'; Obj.repr ())
class nullEmulatorView () =
  object
    

    method setMidlet : 'any1. 'any1 -> unit = fun (_midlet) ->
        begin
        ()
        end [@@warning "-20"]
    

    method onEmulatorInitComplete : 'any1. 'any1 -> unit = fun (_midletActivity) ->
        begin
        ()
        end
    

    method onSetDisplayable : 'any1. 'any1 -> unit = fun (_displayable) ->
        begin
        ()
        end [@@warning "-20"]

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.view.NullEmulatorView"
  end
let () = java_register_constructor "NullEmulatorView" (fun arguments -> Obj.repr (new nullEmulatorView (Obj.obj arguments)))

let () = nULL_EMULATOR_VIEW_cell := lazy (Obj.repr ((new nullEmulatorView ())))


