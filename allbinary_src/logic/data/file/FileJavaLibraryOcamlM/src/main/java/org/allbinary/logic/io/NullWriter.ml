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
(* import java.io.Writer *)

let nULL_WRITER_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_nULL_WRITER : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !nULL_WRITER_cell with Lazy.Undefined -> java_null)
let set_nULL_WRITER value' = nULL_WRITER_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "NullWriter.get_nULL_WRITER" (fun _ -> Obj.repr (get_nULL_WRITER ()))
let () = java_register_static "NullWriter.set_nULL_WRITER" (fun value' -> set_nULL_WRITER value'; Obj.repr ())
class nullWriter () =
  object
    inherit java_writer ()
    

    method write ((_c : int)) : unit =
        begin
        ()
        end [@@warning "-7"]

    method write_j1 ((_c : int)) : unit =
        begin
        ()
        end [@@warning "-7"]

    method write_j1_int ((_c : int)) : unit =
        begin
        ()
        end [@@warning "-7"]
    

    method write_j3 ((_cbuf : char array), (_off : int), (_len : int)) : unit =
        begin
        ()
        end [@@warning "-7"]

    method write_j3_charArr_int_int ((_cbuf : char array), (_off : int), (_len : int)) : unit =
        begin
        ()
        end [@@warning "-7"]
    

    method write_j1_String ((_str : string)) : unit =
        begin
        ()
        end [@@warning "-7"]
    

    method write_j3_String_int_int ((_str : string), (_off : int), (_len : int)) : unit =
        begin
        ()
        end [@@warning "-7"]
    

    method flush () : unit =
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
    method jvmBinaryClassName () = "org.allbinary.logic.io.NullWriter"
  end
let () = java_register_constructor "NullWriter" (fun arguments -> Obj.repr (new nullWriter (Obj.obj arguments)))

let () = nULL_WRITER_cell := lazy (Obj.repr ((new nullWriter ())))


