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
(* package org.allbinary.midlet *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "MidletStrings.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "MidletStrings.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class midletStrings () =
  object
    val mutable cOMMAND_ACTION : string = ""
    method cOMMAND_ACTION = cOMMAND_ACTION
    method set_cOMMAND_ACTION value' = cOMMAND_ACTION <- value'

    initializer
      begin
        cOMMAND_ACTION <- "commandAction";
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.midlet.MidletStrings"
  end
let () = java_register_constructor "MidletStrings" (fun arguments -> Obj.repr (new midletStrings (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "MidletStrings.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new midletStrings ())))


