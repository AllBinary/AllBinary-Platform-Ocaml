(*
 
  AllBinary Open License Version 1 
  Copyright (c) 2026 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
*)
(* Generated Code Do Not Modify *)
(* package org.allbinary.logic *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import jsinterop.annotations.JsType *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "ABSystemWrapper.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "ABSystemWrapper.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class aBSystemWrapper () =
  object
    

    method arraycopy : 'any1 'any3. 'any1 * int * 'any3 * int * int -> unit = fun (src, (srcPos : int), dest, (destPos : int), (length : int)) ->
        let src = Obj.repr src in
        let dest = Obj.repr dest in
        begin
        ignore (Array.blit (Obj.magic src) (srcPos) (Obj.magic dest) (destPos) (length))
        end
    

    method currentTimeMillis () : int =
        begin
        (Float.to_int (Unix.gettimeofday () *. 1000.0))
        end

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.ABSystemWrapper"
  end
let () = java_register_constructor "ABSystemWrapper" (fun arguments -> Obj.repr (new aBSystemWrapper (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "ABSystemWrapper.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new aBSystemWrapper ())))


