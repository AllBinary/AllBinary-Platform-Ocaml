(* Generated Code Do Not Modify *)
(* package org.allbinary.graphics.form *)

open Allbinary_java [@@warning "-33"]

class allBinaryCustomScreen () =
  object
    inherit AllBinaryCustomDisplayable.allBinaryCustomDisplayable ()

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.graphics.form.CustomScreen"
  end
let () = java_register_constructor "AllBinaryCustomScreen" (fun arguments -> Obj.repr (new allBinaryCustomScreen (Obj.obj arguments)))


