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
(* import com.google.gwt.i18n.client.DateTimeFormat *)
(* import java.util.Date *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "TimeStampUtil.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "TimeStampUtil.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class timeStampUtil () =
  object
    
    

    method getAsString () : string =
        begin
        let simpleDataFormat : Obj.t ref = ref ((Obj.repr (DateTimeFormat.getFormat ("yyyy-MM-dd HH:mm:ss.SSS")))) in ();
        let date : java_date ref = ref (((Obj.obj (java_new "Date" (Obj.repr ()))) :> java_date)) in ();
        ((Obj.magic (!simpleDataFormat))#format (!date))
        end

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.time.TimeStampUtil"
  end
let () = java_register_constructor "TimeStampUtil" (fun arguments -> Obj.repr (new timeStampUtil (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "TimeStampUtil.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new timeStampUtil ())))


