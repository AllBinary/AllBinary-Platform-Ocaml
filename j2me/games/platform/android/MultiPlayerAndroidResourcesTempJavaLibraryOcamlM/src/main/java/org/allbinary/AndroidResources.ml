(* Generated Code Do Not Modify *)
(* package org.allbinary *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.game.testgamedemo.R *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "AndroidResources.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "AndroidResources.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class androidResources () =
  object
    val mutable drawable : Obj.t = Obj.repr 0
    method drawable : 'r. 'r = Obj.magic drawable
    method set_drawable : 'v. 'v -> unit = fun value' -> drawable <- Obj.repr value'
    val mutable id : Obj.t = Obj.repr 0
    method id : 'r. 'r = Obj.magic id
    method set_id : 'v. 'v -> unit = fun value' -> id <- Obj.repr value'
    val mutable layout : Obj.t = Obj.repr 0
    method layout : 'r. 'r = Obj.magic layout
    method set_layout : 'v. 'v -> unit = fun value' -> layout <- Obj.repr value'
    val mutable raw : Obj.t = Obj.repr 0
    method raw : 'r. 'r = Obj.magic raw
    method set_raw : 'v. 'v -> unit = fun value' -> raw <- Obj.repr value'
    val mutable string : Obj.t = Obj.repr 0
    method string : 'r. 'r = Obj.magic string
    method set_string : 'v. 'v -> unit = fun value' -> string <- Obj.repr value'

    initializer
      begin
        drawable <- (Obj.repr (new Drawable.drawable ()));
        id <- (Obj.repr (new Id.id ()));
        layout <- (Obj.repr (new Layout.layout ()));
        raw <- (Obj.repr (new Raw.raw ()));
        string <- (Obj.repr (new String.string ()));
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.AndroidResources"
  end [@@warning "-20"]
let () = java_register_constructor "AndroidResources" (fun arguments -> Obj.repr (new androidResources (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "AndroidResources.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new androidResources ())))


