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
(* package org.allbinary.time *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.util.Calendar *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "TimeUtil.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "TimeUtil.set_instance" (fun value' -> set_instance value'; Obj.repr ())
let calendar_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_calendar : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !calendar_cell with Lazy.Undefined -> java_null)
let set_calendar value' = calendar_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "TimeUtil.get_calendar" (fun _ -> Obj.repr (get_calendar ()))
let () = java_register_static "TimeUtil.set_calendar" (fun value' -> set_calendar value'; Obj.repr ())
class timeUtil () =
  object (self)
    

    method setCalendar ((calendar_arg : java_calendar), (yearString : string), (monthString : string), (dayString : string), (hourString : string)) : unit =
        begin
        let year : int ref = ref ((Obj.obj (java_new "Integer" (Obj.repr (yearString))))) in ();
        let month : int ref = ref ((Obj.obj (java_new "Integer" (Obj.repr (monthString))))) in ();
        let day : int ref = ref ((Obj.obj (java_new "Integer" (Obj.repr (dayString))))) in ();
        let hour : int ref = ref ((Obj.obj (java_new "Integer" (Obj.repr (hourString))))) in ();
        ignore (calendar_arg#set (!year, !month, !day, !hour, 0))
        end
    

    method setCalendarWithTime ((calendar_arg : java_calendar), (yearString : string), (monthString : string), (dayString : string), (hourString : string), (minuteString : string), (secondString : string)) : unit =
        begin
        let year : int ref = ref ((Obj.obj (java_new "Integer" (Obj.repr (yearString))))) in ();
        let month : int ref = ref ((Obj.obj (java_new "Integer" (Obj.repr (monthString))))) in ();
        let day : int ref = ref ((Obj.obj (java_new "Integer" (Obj.repr (dayString))))) in ();
        let hour : int ref = ref ((Obj.obj (java_new "Integer" (Obj.repr (hourString))))) in ();
        let minute : int ref = ref ((Obj.obj (java_new "Integer" (Obj.repr (minuteString))))) in ();
        let second : int ref = ref ((Obj.obj (java_new "Integer" (Obj.repr (secondString))))) in ();
        ignore (calendar_arg#set (!year, !month, !day, !hour, !minute, !second))
        end
    

    method setExpirationCalendar ((calendar_arg : java_calendar), (yearsString : string), (monthsString : string), (daysString : string), (hoursString : string), (minutesString : string), (secondsString : string)) : unit =
        begin
        let year : int ref = ref (((calendar_arg#get (java_calendar_YEAR)) + (Obj.obj (java_new "Integer" (Obj.repr (yearsString)))))) in ();
        let month : int ref = ref (((calendar_arg#get (java_calendar_MONTH)) + (Obj.obj (java_new "Integer" (Obj.repr (monthsString)))))) in ();
        let day : int ref = ref (((calendar_arg#get (java_calendar_DAY_OF_MONTH)) + (Obj.obj (java_new "Integer" (Obj.repr (daysString)))))) in ();
        let hour : int ref = ref (((calendar_arg#get (java_calendar_HOUR)) + (Obj.obj (java_new "Integer" (Obj.repr (hoursString)))))) in ();
        let minute : int ref = ref (((calendar_arg#get (java_calendar_MINUTE)) + (Obj.obj (java_new "Integer" (Obj.repr (minutesString)))))) in ();
        let second : int ref = ref (((calendar_arg#get (java_calendar_SECOND)) + (Obj.obj (java_new "Integer" (Obj.repr (secondsString)))))) in ();
        ignore (calendar_arg#set (!year, !month, !day, !hour, !minute, !second))
        end
    

    method getTotalTime ((yearString : string), (monthString : string), (dayString : string), (hourString : string), (minuteString : string), (secondString : string)) : int =
        begin
        let time : int ref = ref (((Obj.obj (get_calendar ()) : java_calendar)#getTimeInMillis ())) in ();
        (self#setExpirationCalendar ((Obj.obj (get_calendar ()) : java_calendar), yearString, monthString, dayString, hourString, minuteString, secondString));
        let timeDelta : int ref = ref (((Obj.obj (get_calendar ()) : java_calendar)#getTimeInMillis ())) in ();
        (!timeDelta - !time)
        end

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.time.TimeUtil"
  end
let () = java_register_constructor "TimeUtil" (fun arguments -> Obj.repr (new timeUtil (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "TimeUtil.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new timeUtil ())))

let () = calendar_cell := lazy (Obj.repr ((java_calendar_get_instance ())))


