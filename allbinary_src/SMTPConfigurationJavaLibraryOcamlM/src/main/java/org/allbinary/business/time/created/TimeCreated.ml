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
(* package org.allbinary.business.time.created *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.business.time.Time *)

let jskip_timeCreated : bool ref = ref false
class timeCreated ((time : string)) =
  object
    inherit Time.time ((Allbinary_java_exception.java_parse_int (time)))
    
    

    initializer
      begin
        let jskip = !jskip_timeCreated in jskip_timeCreated := false;
        ();
        if not jskip then begin ();
        (* super(...) is the inherit clause *) ()
        end
      end
    method jvmBinaryClassName () = "org.allbinary.business.time.created.TimeCreated"
  end
(* Java overloaded constructors: an OCaml class has one constructor *)
let jinit_timeCreated_1_long (jself : Obj.t) ((time : int)) : unit =
  let self : timeCreated = Obj.magic jself in
  ignore self [@@warning "-26-27-32"]
let () = java_register_constructor "TimeCreated" (fun arguments -> Obj.repr (new timeCreated (Obj.obj arguments)))
let new_timeCreated_1_long ((time : int)) =
  let self = new timeCreated (Obj.magic (time)) in
  self [@@warning "-26-27"]
let () = java_register_constructor "TimeCreated:1_long" (fun arguments -> Obj.repr (new_timeCreated_1_long (Obj.obj arguments)))


