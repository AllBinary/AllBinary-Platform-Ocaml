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
(* import java.io.Reader *)

let nULL_READER_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_nULL_READER : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !nULL_READER_cell with Lazy.Undefined -> java_null)
let set_nULL_READER value' = nULL_READER_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "NullReader.get_nULL_READER" (fun _ -> Obj.repr (get_nULL_READER ()))
let () = java_register_static "NullReader.set_nULL_READER" (fun value' -> set_nULL_READER value'; Obj.repr ())
class nullReader () =
  object
    inherit java_reader ()
    

    method read () : int =
        begin
        (- 1)
        end [@@warning "-7"]

    method read_j0 () : int =
        begin
        (- 1)
        end [@@warning "-7"]
    

    method read_j3 ((_cbuf : char array), (_off : int), (_len : int)) : int =
        begin
        (- 1)
        end [@@warning "-7"]
    

    method ready () : bool =
        begin
        false
        end [@@warning "-7"]
    

    method skip ((_n : int)) : int =
        begin
        0
        end [@@warning "-7"]
    

    method close () : unit =
        begin
        ()
        end [@@warning "-7"]

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.io.NullReader"
  end
let () = java_register_constructor "NullReader" (fun arguments -> Obj.repr (new nullReader (Obj.obj arguments)))

let () = nULL_READER_cell := lazy (Obj.repr ((new nullReader ())))


