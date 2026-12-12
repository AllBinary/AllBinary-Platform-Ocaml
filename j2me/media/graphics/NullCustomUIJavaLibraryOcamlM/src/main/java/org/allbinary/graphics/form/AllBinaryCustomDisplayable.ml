(* Generated Code Do Not Modify *)
(* package org.allbinary.graphics.form *)

open Allbinary_java [@@warning "-33"]

class allBinaryCustomDisplayable () =
  object
    

    method setTitle ((_title : string)) : unit =
        begin
        ()
        end

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.graphics.form.CustomDisplayable"
  end
let () = java_register_constructor "AllBinaryCustomDisplayable" (fun arguments -> Obj.repr (new allBinaryCustomDisplayable (Obj.obj arguments)))


