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
(* package org.allbinary.ai *)

open Allbinary_java [@@warning "-33"]

class artificialIntelligenceFactory () =
  object
    

    method getInstance : 'any1 'return. 'any1 -> 'return = fun (_anyType) ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.ai.ArtificialIntelligenceFactory"
  end
let () = java_register_constructor "ArtificialIntelligenceFactory" (fun arguments -> Obj.repr (new artificialIntelligenceFactory (Obj.obj arguments)))


