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
(* import java.io.Closeable *)
(* import java.io.IOException *)

let nULL_CLOSEABLE_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_nULL_CLOSEABLE : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !nULL_CLOSEABLE_cell with Lazy.Undefined -> java_null)
let set_nULL_CLOSEABLE value' = nULL_CLOSEABLE_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "NullCloseable.get_nULL_CLOSEABLE" (fun _ -> Obj.repr (get_nULL_CLOSEABLE ()))
let () = java_register_static "NullCloseable.set_nULL_CLOSEABLE" (fun value' -> set_nULL_CLOSEABLE value'; Obj.repr ())
class nullCloseable () =
  object
    

    method close () : unit =
        begin
        ()
        end

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.io.NullCloseable"
  end
let () = java_register_constructor "NullCloseable" (fun arguments -> Obj.repr (new nullCloseable (Obj.obj arguments)))

let () = nULL_CLOSEABLE_cell := lazy (Obj.repr ((new nullCloseable ())))


