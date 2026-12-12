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
(* package org.allbinary.game.input.form *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.game.input.LayerPositionFinderInterface *)
(* import org.allbinary.game.layer.waypoint.WaypointCellPositionHistory *)
(* import org.allbinary.layer.AllBinaryLayer *)
(* import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition *)
(* import org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "AdvancedRTSGameLayerPositionFinder.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "AdvancedRTSGameLayerPositionFinder.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class advancedRTSGameLayerPositionFinder () =
  object
    
    

    method getLayerInterface : 'any1 'return. 'any1 -> 'return = fun (geographicMapCellPosition) ->
        let geographicMapCellPosition = Obj.repr geographicMapCellPosition in
        begin
        let layerInterface : AllBinaryLayer.allBinaryLayer ref = ref ((((DropCellPositionHistory.getInstance ())#getLayerInterface ((Obj.magic geographicMapCellPosition))) :> AllBinaryLayer.allBinaryLayer)) in ();
        if ((Obj.repr !layerInterface) == (Obj.repr (AllBinaryLayer.get_nULL_ALLBINARY_LAYER ()))) then begin
            layerInterface := ((WaypointCellPositionHistory.getInstance ())#getLayerInterface ((Obj.magic geographicMapCellPosition)))
        end;
        (Obj.magic (!layerInterface))
        end [@@warning "-20"]

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.game.input.form.AdvancedRTSGameLayerPositionFinder"
  end
let () = java_register_constructor "AdvancedRTSGameLayerPositionFinder" (fun arguments -> Obj.repr (new advancedRTSGameLayerPositionFinder (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "AdvancedRTSGameLayerPositionFinder.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new advancedRTSGameLayerPositionFinder ())))


