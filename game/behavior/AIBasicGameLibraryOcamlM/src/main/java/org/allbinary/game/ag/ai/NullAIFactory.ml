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
(* import org.allbinary.ai.ArtificialIntelligenceInterface *)
(* import org.allbinary.game.ai.ArtificialIntelligenceInterfaceFactoryInterface *)
(* import org.allbinary.game.input.GameInput *)
(* import org.allbinary.layer.AllBinaryLayer *)
(* import org.allbinary.util.ABHashtable *)

let nULL_AI_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_nULL_AI : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !nULL_AI_cell with Lazy.Undefined -> java_null)
let set_nULL_AI value' = nULL_AI_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "NullAIFactory.get_nULL_AI" (fun _ -> Obj.repr (get_nULL_AI ()))
let () = java_register_static "NullAIFactory.set_nULL_AI" (fun value' -> set_nULL_AI value'; Obj.repr ())
class nullAIFactory () =
  object
    

    method getInstance : 'any1 'any2 'any3 'return. 'any1 * 'any2 * 'any3 -> 'return = fun (_hashtable, _ownerLayerInterface, _gameInput) ->
        begin
        (Obj.magic ((Obj.obj (get_nULL_AI ()) : NullAI.nullAI)))
        end [@@warning "-20"]

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.game.ag.ai.NullAIFactory"
  end
let () = java_register_constructor "NullAIFactory" (fun arguments -> Obj.repr (new nullAIFactory (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.obj (get_nULL_AI ()) : NullAI.nullAI)))
        end
let () = java_register_static "NullAIFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = nULL_AI_cell := lazy (Obj.repr ((new NullAI.nullAI ())))


