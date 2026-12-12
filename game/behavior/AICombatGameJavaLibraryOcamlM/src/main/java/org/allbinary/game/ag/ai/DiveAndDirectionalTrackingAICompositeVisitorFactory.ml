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
(* package org.allbinary.game.ag.ai *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.logic.util.visitor.Visitor *)

class diveAndDirectionalTrackingAICompositeVisitorFactory () =
  object
    

    method getInstance : 'any1 'return. 'any1 -> 'return = fun (_diveBombAI) ->
        begin
        (Obj.magic ((Visitor.getInstance ())))
        end [@@warning "-20"]

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.game.ag.ai.DiveAndDirectionalTrackingAICompositeVisitorFactory"
  end
let () = java_register_constructor "DiveAndDirectionalTrackingAICompositeVisitorFactory" (fun arguments -> Obj.repr (new diveAndDirectionalTrackingAICompositeVisitorFactory (Obj.obj arguments)))


