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
(* package org.allbinary.business.init *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]

let jskip_initException : bool ref = ref false
class initException () =
  object
    inherit java_throwable (Obj.repr ())
    
    

    initializer
      begin
        let jskip = !jskip_initException in jskip_initException := false;
        ();
        if not jskip then begin ();
        ()
        end
      end
    method jvmBinaryClassName () = "org.allbinary.business.init.InitException"
  end
(* Java overloaded constructors: an OCaml class has one constructor *)
let jinit_initException_1 (jself : Obj.t) ((msg : string)) : unit =
  let self : initException = Obj.magic jself in
  ignore self [@@warning "-26-27-32"]
let () = java_register_constructor "InitException" (fun arguments -> Obj.repr (new initException (Obj.obj arguments)))
let new_initException_1 jarguments =
  let self = new initException () in
  jinit_initException_1 (Obj.repr self) jarguments;
  self
let () = java_register_constructor "InitException:1" (fun arguments -> Obj.repr (new_initException_1 (Obj.obj arguments)))


