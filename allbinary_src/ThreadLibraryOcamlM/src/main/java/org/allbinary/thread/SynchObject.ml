(*
 
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
*)
(* Generated Code Do Not Modify *)
(* package org.allbinary.thread *)

open Allbinary_java [@@warning "-33"]

class synchObject () =
  object

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.thread.SynchObject"
  end
let () = java_register_constructor "SynchObject" (fun arguments -> Obj.repr (new synchObject (Obj.obj arguments)))


