(*
 
  To change this license header, choose License Headers in Project Properties. 
  To change this template file, choose Tools | Templates 
  and open the template in the editor.  
*)
(* Generated Code Do Not Modify *)
(* package org.allbinary.input.automation.actions.script *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "JTreeInterfaceFactory.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "JTreeInterfaceFactory.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class jTreeInterfaceFactory () =
  object
    val mutable jTreeInterface : JTreeInterface.jTreeInterface = (Obj.magic 0)
    method jTreeInterface = jTreeInterface
    method set_jTreeInterface value' = jTreeInterface <- value'
    

    method set : 'any1. 'any1 -> unit = fun (jTreeInterface_arg) ->
        let jTreeInterface_arg = Obj.repr jTreeInterface_arg in
        begin
        jTreeInterface <- (Obj.magic jTreeInterface_arg)
        end [@@warning "-20"]
    

    method getJTreeInterface : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic (jTreeInterface))
        end

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.input.automation.actions.script.JTreeInterfaceFactory"
  end
let () = java_register_constructor "JTreeInterfaceFactory" (fun arguments -> Obj.repr (new jTreeInterfaceFactory (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "JTreeInterfaceFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new jTreeInterfaceFactory ())))


