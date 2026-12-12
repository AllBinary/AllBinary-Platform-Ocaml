(* Generated Code Do Not Modify *)

open Allbinary_java [@@warning "-33"]
(* import org.junit.jupiter.api.Assertions *)
(* import org.junit.jupiter.api.DisplayName *)
(* import org.junit.jupiter.api.Test *)

class booleanTest () =
  object

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "BooleanTest"
  end
let () = java_register_constructor "BooleanTest" (fun arguments -> Obj.repr (new booleanTest (Obj.obj arguments)))


