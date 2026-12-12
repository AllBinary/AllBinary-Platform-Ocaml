(* Generated Code Do Not Modify *)
(* package org.allbinary.animation *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "FixedPoint.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "FixedPoint.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class fixedPoint () =
  object
    val mutable oNE : int = 0
    method oNE = oNE
    method set_oNE value' = oNE <- value'
    

    method toFixed ((val_ : float)) : int =
        begin
        (int_of_float (((val_ *. 65536.0))))
        end

    method toFixed_j1_double ((val_ : float)) : int =
        begin
        (int_of_float (((val_ *. 65536.0))))
        end
    

    method toFixed_j1_float ((val_ : float)) : int =
        begin
        (int_of_float (((val_ *. 65536.0))))
        end
    

    method mul ((a : int), (b : int)) : int =
        begin
        (java_int32 (((((a * b)) asr 16))))
        end
    

    method div ((a : int), (b : int)) : int =
        begin
        (java_int32 ((((((a) lsl 16)) / b))))
        end
    

    method toInt ((fixed : int)) : int =
        begin
        (fixed asr 16)
        end

    initializer
      begin
        oNE <- (1 lsl 16);
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.animation.FixedPoint"
  end
let () = java_register_constructor "FixedPoint" (fun arguments -> Obj.repr (new fixedPoint (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "FixedPoint.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new fixedPoint ())))


