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
(* package org.allbinary.game.layer *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.media.graphics.geography.map.BasicGeographicMap *)
(* import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition *)
(* import org.allbinary.util.BasicArrayList *)

let nULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_nULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !nULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE_cell with Lazy.Undefined -> java_null)
let set_nULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE value' = nULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "GeographicMapCellPositionAreaBase.get_nULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE" (fun _ -> Obj.repr (get_nULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE ()))
let () = java_register_static "GeographicMapCellPositionAreaBase.set_nULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE" (fun value' -> set_nULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE value'; Obj.repr ())
class geographicMapCellPositionAreaBase () =
  object
    

    method getNextSurroundingGeographicMapCellPosition : 'return. unit -> 'return = fun () ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method getOccupyingGeographicMapCellPositionList : 'return. unit -> 'return = fun () ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method getSurroundingGeographicMapCellPositionList : 'return. unit -> 'return = fun () ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method update : 'any1. 'any1 -> unit = fun (_geographicMapInterface) ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end [@@warning "-20"]

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.game.layer.GeographicMapCellPositionAreaBase"
  end
let () = java_register_constructor "GeographicMapCellPositionAreaBase" (fun arguments -> Obj.repr (new geographicMapCellPositionAreaBase (Obj.obj arguments)))

let () = nULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE_cell := lazy (Obj.repr ((new geographicMapCellPositionAreaBase ())))


