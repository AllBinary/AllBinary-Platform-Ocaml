(* Generated Code Do Not Modify *)
(* package java.lang *)

open Allbinary_java [@@warning "-33"]

class deprecated () =
  object

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "java.lang.Deprecated"
  end
let () = java_register_constructor "Deprecated" (fun arguments -> Obj.repr (new deprecated (Obj.obj arguments)))


