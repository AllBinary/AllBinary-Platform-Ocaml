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
(* package org.allbinary.graphics *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "ResizableListenerHandler.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "ResizableListenerHandler.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class resizableListenerHandler () =
  object
    

    method setListener : 'any1. 'any1 -> unit = fun (_resizableListenerInterface) ->
        begin
        ()
        end [@@warning "-20"]
    

    method fire ((_isFullScreen : bool)) : unit =
        begin
        ()
        end
    

    method fireEvent ((_value : bool)) : unit =
        begin
        ()
        end

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.graphics.ResizableListenerHandler"
  end
let () = java_register_constructor "ResizableListenerHandler" (fun arguments -> Obj.repr (new resizableListenerHandler (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "ResizableListenerHandler.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new resizableListenerHandler ())))


