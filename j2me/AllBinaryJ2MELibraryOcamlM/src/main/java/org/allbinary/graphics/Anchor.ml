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
(* import javax.microedition.lcdui.Graphics *)

let tOP_LEFT_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_tOP_LEFT : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !tOP_LEFT_cell with Lazy.Undefined -> java_null)
let set_tOP_LEFT value' = tOP_LEFT_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "Anchor.get_tOP_LEFT" (fun _ -> Obj.repr (get_tOP_LEFT ()))
let () = java_register_static "Anchor.set_tOP_LEFT" (fun value' -> set_tOP_LEFT value'; Obj.repr ())
class anchor () =
  object

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.graphics.Anchor"
  end
let () = java_register_constructor "Anchor" (fun arguments -> Obj.repr (new anchor (Obj.obj arguments)))

let () = tOP_LEFT_cell := lazy (Obj.repr (((Obj.magic (java_call_static "Graphics.get_tOP" (Obj.repr ()))) land (Obj.magic (java_call_static "Graphics.get_lEFT" (Obj.repr ()))))))


