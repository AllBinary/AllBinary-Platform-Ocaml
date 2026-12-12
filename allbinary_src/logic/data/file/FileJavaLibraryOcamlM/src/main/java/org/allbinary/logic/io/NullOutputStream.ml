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
(* package org.allbinary.logic.io *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.io.IOException *)
(* import java.io.OutputStream *)

let nULL_OUTPUT_STREAM_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_nULL_OUTPUT_STREAM : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !nULL_OUTPUT_STREAM_cell with Lazy.Undefined -> java_null)
let set_nULL_OUTPUT_STREAM value' = nULL_OUTPUT_STREAM_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "NullOutputStream.get_nULL_OUTPUT_STREAM" (fun _ -> Obj.repr (get_nULL_OUTPUT_STREAM ()))
let () = java_register_static "NullOutputStream.set_nULL_OUTPUT_STREAM" (fun value' -> set_nULL_OUTPUT_STREAM value'; Obj.repr ())
class nullOutputStream () =
  object
    inherit java_output_stream ()
    

    method write ((_b : int)) : unit =
        begin
        ()
        end [@@warning "-7"]

    method write_j1 ((_b : int)) : unit =
        begin
        ()
        end [@@warning "-7"]

    method write_j1_int ((_b : int)) : unit =
        begin
        ()
        end [@@warning "-7"]
    

    method write_j3 ((_b : int array), (_off : int), (_len : int)) : unit =
        begin
        ()
        end [@@warning "-7"]
    

    method close () : unit =
        begin
        ()
        end [@@warning "-7"]

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.io.NullOutputStream"
  end
let () = java_register_constructor "NullOutputStream" (fun arguments -> Obj.repr (new nullOutputStream (Obj.obj arguments)))

let () = nULL_OUTPUT_STREAM_cell := lazy (Obj.repr ((new nullOutputStream ())))


