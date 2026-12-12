(*
 
  AllBinary Open License Version 1 
  Copyright (c) 2003 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
*)
(* Generated Code Do Not Modify *)
(* package org.allbinary.game.input *)

open Allbinary_java [@@warning "-33"]
(* import org.allbinary.game.layer.RTSLayer *)
(* import org.allbinary.graphics.form.ScrollSelectionForm *)

class rTSLayerFormFactory () =
  object
    

    method getInstance : 'any1 'return. 'any1 -> 'return = fun (_rtsLayer) ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end [@@warning "-20"]

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.game.input.RTSLayerFormFactory"
  end
let () = java_register_constructor "RTSLayerFormFactory" (fun arguments -> Obj.repr (new rTSLayerFormFactory (Obj.obj arguments)))


