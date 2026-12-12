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
(* package org.allbinary.business.time.modified *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.business.time.Time *)

let jskip_timeLastModified : bool ref = ref false
class timeLastModified ((time : string)) =
  object
    inherit Time.time ((Allbinary_java_exception.java_parse_int (time)))
    
    

    initializer
      begin
        let jskip = !jskip_timeLastModified in jskip_timeLastModified := false;
        ();
        if not jskip then begin ();
        (* super(...) is the inherit clause *) ()
        end
      end
    method jvmBinaryClassName () = "org.allbinary.business.time.modified.TimeLastModified"
  end
(* Java overloaded constructors: an OCaml class has one constructor *)
let jinit_timeLastModified_1_long (jself : Obj.t) ((time : int)) : unit =
  let self : timeLastModified = Obj.magic jself in
  ignore self [@@warning "-26-27-32"]
let () = java_register_constructor "TimeLastModified" (fun arguments -> Obj.repr (new timeLastModified (Obj.obj arguments)))
let new_timeLastModified_1_long ((time : int)) =
  let self = new timeLastModified (Obj.magic (time)) in
  self [@@warning "-26-27"]
let () = java_register_constructor "TimeLastModified:1_long" (fun arguments -> Obj.repr (new_timeLastModified_1_long (Obj.obj arguments)))


