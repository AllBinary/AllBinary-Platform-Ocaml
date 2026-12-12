(* Generated Code Do Not Modify *)
(* package org.allbinary.time *)

open Allbinary_java [@@warning "-33"]
(* import java.util.Calendar *)
(* import org.junit.jupiter.api.Assertions *)
(* import org.junit.jupiter.api.DisplayName *)
(* import org.junit.jupiter.api.Test *)

class testableTimeTypeUtil ((hour_arg : int)) =
  object
    inherit TimeTypeUtil.timeTypeUtil ()
    val mutable hour : int = 0
    method hour = hour
    method set_hour value' = hour <- value'
    
    

    method getHourOfDay () : int =
        begin
        hour
        end [@@warning "-7"]

    method getHourOfDay_j0 () : int =
        begin
        hour
        end [@@warning "-7"]

    initializer
      begin
        ();
        hour <- hour_arg
      end
    method jvmBinaryClassName () = "org.allbinary.time.TimeTypeTest$TestableTimeTypeUtil"
  end
let () = java_register_constructor "TestableTimeTypeUtil" (fun arguments -> Obj.repr (new testableTimeTypeUtil (Obj.obj arguments)))


