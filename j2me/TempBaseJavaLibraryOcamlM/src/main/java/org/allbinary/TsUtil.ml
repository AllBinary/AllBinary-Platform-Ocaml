(*
 
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
*)
(* Generated Code Do Not Modify *)
(* package org.allbinary *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "TsUtil.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "TsUtil.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class tsUtil () =
  object
    

    method longBitsToDouble ((bits : int)) : float =
        begin
        (Int64.float_of_bits (Int64.of_int (bits)))
        end
    

    method intBitsToFloat ((bits : int)) : float =
        begin
        (Int32.float_of_bits (Int32.of_int (bits)))
        end
    

    method hashCode : 'any1. 'any1 -> int = fun (anyType) ->
        let anyType = Obj.repr anyType in
        begin
        (java_hash_code (Obj.repr anyType))
        end
    

    method waitFor : 'any1. 'any1 * int -> unit = fun (any, (timeoutMillis : int)) ->
        let any = Obj.repr any in
        begin
        let anyType : Obj.t ref = ref ((Obj.repr (Obj.magic any))) in ();
        ignore (Unix.sleepf (Float.of_int (timeoutMillis) /. 1000.0))
        end
    

    method compareTo ((a : string), (b : string)) : int =
        begin
        (String.compare a (b))
        end

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.TsUtil"
  end
let () = java_register_constructor "TsUtil" (fun arguments -> Obj.repr (new tsUtil (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "TsUtil.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new tsUtil ())))


