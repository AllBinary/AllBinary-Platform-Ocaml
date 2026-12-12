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
(* package org.allbinary.layer.event *)

open Allbinary_java [@@warning "-33"]
(* import org.allbinary.logic.util.event.AllBinaryEventObject *)

class layerManagerEventListener () =
  object
    

    method onEvent : 'any1. 'any1 -> unit = fun (_eventObject) ->
        begin
        ()
        end [@@warning "-20"]
    

    method onCreateLayerManagerEvent : 'any1. 'any1 -> unit = fun (_layerManagerEvent) ->
        begin
        ()
        end [@@warning "-20"]
    

    method onDeleteLayerManagerEvent : 'any1. 'any1 -> unit = fun (_layerManagerEvent) ->
        begin
        ()
        end [@@warning "-20"]

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.layer.event.LayerManagerEventListener"
  end
let () = java_register_constructor "LayerManagerEventListener" (fun arguments -> Obj.repr (new layerManagerEventListener (Obj.obj arguments)))


