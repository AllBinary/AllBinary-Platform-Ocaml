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
(* package org.allbinary.logic.system.security.licensing *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]

let serialVersionUID : int = 1
let get_serialVersionUID () = serialVersionUID
let () = java_register_static "LicensingException.get_serialVersionUID" (fun _ -> Obj.repr (get_serialVersionUID ()))
let jskip_licensingException : bool ref = ref false
class licensingException () =
  object
    inherit java_throwable (Obj.repr ())
    
    

    initializer
      begin
        let jskip = !jskip_licensingException in jskip_licensingException := false;
        ();
        if not jskip then begin ();
        ()
        end
      end
    method jvmBinaryClassName () = "org.allbinary.logic.system.security.licensing.LicensingException"
  end
(* Java overloaded constructors: an OCaml class has one constructor *)
let jinit_licensingException_1 (jself : Obj.t) ((msg : string)) : unit =
  let self : licensingException = Obj.magic jself in
  ignore self [@@warning "-26-27-32"]
let () = java_register_constructor "LicensingException" (fun arguments -> Obj.repr (new licensingException (Obj.obj arguments)))
let new_licensingException_1 jarguments =
  let self = new licensingException () in
  jinit_licensingException_1 (Obj.repr self) jarguments;
  self
let () = java_register_constructor "LicensingException:1" (fun arguments -> Obj.repr (new_licensingException_1 (Obj.obj arguments)))


