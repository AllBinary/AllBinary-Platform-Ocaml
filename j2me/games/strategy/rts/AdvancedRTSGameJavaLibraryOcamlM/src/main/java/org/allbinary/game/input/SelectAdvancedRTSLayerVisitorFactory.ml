(*
 
  AllBinary Open License Version 1 
  Copyright (c) 2006 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
*)
(* Generated Code Do Not Modify *)
(* package org.allbinary.game.input *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.logic.util.visitor.Visitor *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "SelectAdvancedRTSLayerVisitorFactory.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "SelectAdvancedRTSLayerVisitorFactory.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class selectAdvancedRTSLayerVisitorFactory () =
  object
    
    

    method create : 'any1 'return. 'any1 -> 'return = fun (selectedRTSLayersPlayerGameInput) ->
        let selectedRTSLayersPlayerGameInput = Obj.repr selectedRTSLayersPlayerGameInput in
        begin
        (Obj.magic ((new SelectAdvancedRTSLayerVisitor.selectAdvancedRTSLayerVisitor ((Obj.magic selectedRTSLayersPlayerGameInput)))))
        end [@@warning "-20"]

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.game.input.SelectAdvancedRTSLayerVisitorFactory"
  end
let () = java_register_constructor "SelectAdvancedRTSLayerVisitorFactory" (fun arguments -> Obj.repr (new selectAdvancedRTSLayerVisitorFactory (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "SelectAdvancedRTSLayerVisitorFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new selectAdvancedRTSLayerVisitorFactory ())))


