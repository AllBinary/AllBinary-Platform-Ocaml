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
(* package org.allbinary.emulator.swt *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.eclipse.swt.widgets.EclipseDisplay *)

let instanceR_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instanceR : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instanceR_cell with Lazy.Undefined -> java_null)
let set_instanceR value' = instanceR_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "SWTRunnableProcessor.get_instanceR" (fun _ -> Obj.repr (get_instanceR ()))
let () = java_register_static "SWTRunnableProcessor.set_instanceR" (fun value' -> set_instanceR value'; Obj.repr ())
class sWTRunnableProcessor () =
  object (self)
    inherit SWTProcessor.sWTProcessor ()
    
    

    method process : 'any1. 'any1 -> unit = fun (_display) ->
        begin
        ignore ((self#runnable)#run ())
        end [@@warning "-7-20"]

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.emulator.swt.SWTRunnableProcessor"
  end
let () = java_register_constructor "SWTRunnableProcessor" (fun arguments -> Obj.repr (new sWTRunnableProcessor (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instanceR ()))))
        end
let () = java_register_static "SWTRunnableProcessor.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instanceR_cell := lazy (Obj.repr ((new sWTRunnableProcessor ())))


