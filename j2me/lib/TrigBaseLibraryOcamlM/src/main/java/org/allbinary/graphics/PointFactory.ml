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
(* import jsinterop.annotations.JsType *)
(* import jsinterop.annotations.JsMethod *)
(* import jsinterop.annotations.JsConstructor *)
(* import jsinterop.annotations.JsProperty *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "PointFactory.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "PointFactory.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class pointFactory () =
  object (self)
    val mutable zERO_ZERO : GPoint.gPoint = (Obj.magic 0)
    method zERO_ZERO = zERO_ZERO
    method set_zERO_ZERO value' = zERO_ZERO <- value'
    

    method init () : unit =
        begin
        ()
        end
    
    

    method createXY : 'return. int * int -> 'return = fun ((x : int), (y : int)) ->
        begin
        (Obj.magic ((new GPoint.gPoint (x, y, 0))))
        end
    

    method createXYZ : 'return. int * int * int -> 'return = fun ((x : int), (y : int), (z : int)) ->
        begin
        (Obj.magic ((new GPoint.gPoint (x, y, z))))
        end

    initializer
      begin
        zERO_ZERO <- ((self#createXYZ (0, 0, 0)) :> GPoint.gPoint);
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.graphics.PointFactory"
  end
let () = java_register_constructor "PointFactory" (fun arguments -> Obj.repr (new pointFactory (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "PointFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new pointFactory ())))


