(* Generated Code Do Not Modify *)
(* package org.allbinary.game.configuration.feature *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "MultiPlayerGameFeatureFactory.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "MultiPlayerGameFeatureFactory.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class multiPlayerGameFeatureFactory () =
  object
    
    

    method addCommands : 'any1. 'any1 -> unit = fun (_anyType) ->
        begin
        ()
        end

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.game.configuration.feature.MultiPlayerGameFeatureFactory"
  end
let () = java_register_constructor "MultiPlayerGameFeatureFactory" (fun arguments -> Obj.repr (new multiPlayerGameFeatureFactory (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "MultiPlayerGameFeatureFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new multiPlayerGameFeatureFactory ())))


