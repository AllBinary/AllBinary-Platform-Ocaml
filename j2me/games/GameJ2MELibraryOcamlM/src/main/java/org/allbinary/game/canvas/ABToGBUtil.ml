(*
 
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
*)
(* Generated Code Do Not Modify *)
(* package org.allbinary.game.canvas *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import javax.microedition.lcdui.Canvas *)
(* import javax.microedition.lcdui.NullCanvas *)
(* import org.allbinary.game.layer.AllBinaryGameLayerManager *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "ABToGBUtil.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "ABToGBUtil.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class aBToGBUtil () =
  object
    val mutable abCanvas : Obj.t = Obj.repr 0
    method abCanvas : 'r. 'r = Obj.magic abCanvas
    method set_abCanvas : 'v. 'v -> unit = fun value' -> abCanvas <- Obj.repr value'
    val mutable allBinaryGameLayerManager : AllBinaryGameLayerManager.allBinaryGameLayerManager = (Obj.magic 0)
    method allBinaryGameLayerManager = allBinaryGameLayerManager
    method set_allBinaryGameLayerManager value' = allBinaryGameLayerManager <- value'

    initializer
      begin
        abCanvas <- (Obj.repr (Obj.magic (java_call_static "NullCanvas.get_nULL_CANVAS" (Obj.repr ()))));
        allBinaryGameLayerManager <- ((AllBinaryGameLayerManager.getNullInstance ()) :> AllBinaryGameLayerManager.allBinaryGameLayerManager);
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.game.canvas.ABToGBUtil"
  end [@@warning "-20"]
let () = java_register_constructor "ABToGBUtil" (fun arguments -> Obj.repr (new aBToGBUtil (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "ABToGBUtil.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new aBToGBUtil ())))


