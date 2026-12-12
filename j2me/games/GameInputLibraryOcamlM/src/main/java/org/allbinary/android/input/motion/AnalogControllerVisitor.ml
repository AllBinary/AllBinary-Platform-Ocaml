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
(* package org.allbinary.android.input.motion *)

open Allbinary_java [@@warning "-33"]
(* import org.allbinary.layer.AllBinaryLayerManager *)

class analogControllerVisitor () =
  object
    

    method process : 'any1 'any2. 'any1 * 'any2 -> unit = fun (_allbinaryLayerManager, _analogLocationInputProcessor) ->
        begin
        ()
        end [@@warning "-20"]

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.android.input.motion.AnalogControllerVisitor"
  end
let () = java_register_constructor "AnalogControllerVisitor" (fun arguments -> Obj.repr (new analogControllerVisitor (Obj.obj arguments)))


