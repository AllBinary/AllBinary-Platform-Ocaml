(* Generated Code Do Not Modify *)
(* package org.allbinary.time *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.util.Calendar *)
(* import java.util.TimeZone *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "TimeTypeUtil.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "TimeTypeUtil.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class timeTypeUtil () =
  object (self)
    val mutable nIGHT : string = ""
    method nIGHT = nIGHT
    method set_nIGHT value' = nIGHT <- value'
    val mutable dAY : string = ""
    method dAY = dAY
    method set_dAY value' = dAY <- value'
    

    method isNight () : bool =
        begin
        let hoursOfDay : int ref = ref ((self#getHourOfDay_j0 ())) in ();
        ((!hoursOfDay < 6) || (!hoursOfDay > 18))
        end

    method isNight_j0 () : bool =
        begin
        let hoursOfDay : int ref = ref ((self#getHourOfDay_j0 ())) in ();
        ((!hoursOfDay < 6) || (!hoursOfDay > 18))
        end
    

    method getHourOfDay () : int =
        begin
        let calendar : java_calendar ref = ref (((java_calendar_get_instance ()) :> java_calendar)) in ();
        ((!calendar)#get (java_calendar_HOUR_OF_DAY))
        end

    method getHourOfDay_j0 () : int =
        begin
        let calendar : java_calendar ref = ref (((java_calendar_get_instance ()) :> java_calendar)) in ();
        ((!calendar)#get (java_calendar_HOUR_OF_DAY))
        end
    

    method getNightOrDay () : string =
        begin
        (if (self#isNight_j0 ()) then nIGHT else dAY)
        end

    method getNightOrDay_j0 () : string =
        begin
        (if (self#isNight_j0 ()) then nIGHT else dAY)
        end
    

    method getHourOfDay_j1 ((timeInMillis : int)) : int =
        begin
        let calendar : java_calendar ref = ref (((java_calendar_get_instance ()) :> java_calendar)) in ();
        ignore ((!calendar)#setTimeInMillis (timeInMillis));
        ((!calendar)#get (java_calendar_HOUR_OF_DAY))
        end
    

    method isNight_j1 ((timeInMillis : int)) : bool =
        begin
        let hoursOfDay : int ref = ref ((self#getHourOfDay_j1 (timeInMillis))) in ();
        ((!hoursOfDay < 6) || (!hoursOfDay > 18))
        end
    

    method getNightOrDay_j1 ((timeInMillis : int)) : string =
        begin
        (if (self#isNight_j1 (timeInMillis)) then nIGHT else dAY)
        end

    initializer
      begin
        nIGHT <- "Night";
        dAY <- "Day";
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.time.TimeTypeUtil"
  end
let () = java_register_constructor "TimeTypeUtil" (fun arguments -> Obj.repr (new timeTypeUtil (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "TimeTypeUtil.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new timeTypeUtil ())))


