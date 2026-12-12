(* Generated Code Do Not Modify *)
(* package org.allbinary.logic.util.cache *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "PoolTypeFactory.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "PoolTypeFactory.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class poolTypeFactory () =
  object
    val mutable vECTOR_POOL : Obj.t = Obj.repr 0
    method vECTOR_POOL : 'r. 'r = Obj.magic vECTOR_POOL
    method set_vECTOR_POOL : 'v. 'v -> unit = fun value' -> vECTOR_POOL <- Obj.repr value'

    initializer
      begin
        vECTOR_POOL <- (Obj.repr (Obj.obj (java_new "PoolType" (Obj.repr ((Obj.magic (java_call_static "CacheTypeFactory.getInstance" (Obj.repr ())))#nO_CACHE)))));
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.util.cache.PoolTypeFactory"
  end [@@warning "-20"]
let () = java_register_constructor "PoolTypeFactory" (fun arguments -> Obj.repr (new poolTypeFactory (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "PoolTypeFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new poolTypeFactory ())))


