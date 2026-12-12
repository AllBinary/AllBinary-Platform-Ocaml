(*
 
  AllBinary Open License Version 1 
  Copyright (c) 2026 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
*)
(* Generated Code Do Not Modify *)
(* package org.allbinary.util *)

open Allbinary_java [@@warning "-33"]
(* import java.util.Stack *)

class aBStack () =
  object
    inherit java_stack ()

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.util.ABStack"
  end
let () = java_register_constructor "ABStack" (fun arguments -> Obj.repr (new aBStack (Obj.obj arguments)))


