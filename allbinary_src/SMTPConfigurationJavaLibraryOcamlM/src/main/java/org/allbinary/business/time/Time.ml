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
(* package org.allbinary.business.time *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]

let jskip_time : bool ref = ref false
class time () =
  object (self)
    val mutable timeLong : int = (Obj.magic 0)
    method timeLong = timeLong
    method set_timeLong value' = timeLong <- value'
    
    
    

    method getLong () : int =
        begin
        timeLong
        end
    

    method getlong () : int =
        begin
        timeLong
        end
    

    method toString () : string =
        begin
        (string_of_int (self#getLong ()))
        end

    initializer
      begin
        let jskip = !jskip_time in jskip_time := false;
        ();
        ();
        if not jskip then begin ()
        end
      end
  end
(* Java overloaded constructors: an OCaml class has one constructor *)
let jinit_time_1_String (jself : Obj.t) ((time : string)) : unit =
  let self : time = Obj.magic jself in
        self#set_timeLong ((Obj.obj (java_new "Long" (Obj.repr (time)))));
  ignore self [@@warning "-26-27-32"]
let jinit_time_1_long (jself : Obj.t) ((time : int)) : unit =
  let self : time = Obj.magic jself in
        self#set_timeLong ((Obj.obj (java_new "Long" (Obj.repr (time)))));
  ignore self [@@warning "-26-27-32"]
let () = java_register_constructor "Time" (fun arguments -> Obj.repr (new time (Obj.obj arguments)))
let new_time_1_String ((time : string)) =
  let self = new time () in
        self#set_timeLong ((Obj.obj (java_new "Long" (Obj.repr (time)))));
  self [@@warning "-26-27"]
let new_time_1_long ((time : int)) =
  let self = new time () in
        self#set_timeLong ((Obj.obj (java_new "Long" (Obj.repr (time)))));
  self [@@warning "-26-27"]


