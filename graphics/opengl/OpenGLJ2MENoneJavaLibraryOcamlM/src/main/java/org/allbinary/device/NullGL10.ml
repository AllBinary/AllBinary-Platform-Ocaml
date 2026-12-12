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
(* package org.allbinary.device *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import javax.microedition.khronos.opengles.GL10 *)

let nULL_GL10_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_nULL_GL10 : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !nULL_GL10_cell with Lazy.Undefined -> java_null)
let set_nULL_GL10 value' = nULL_GL10_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "NullGL10.get_nULL_GL10" (fun _ -> Obj.repr (get_nULL_GL10 ()))
let () = java_register_static "NullGL10.set_nULL_GL10" (fun value' -> set_nULL_GL10 value'; Obj.repr ())
class nullGL10 () =
  object

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.device.NullGL10"
  end
let () = java_register_constructor "NullGL10" (fun arguments -> Obj.repr (new nullGL10 (Obj.obj arguments)))

let () = nULL_GL10_cell := lazy (Obj.repr ((new nullGL10 ())))


