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
(* package org.allbinary.media.graphics.geography.map *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]

let nULL_GEOGRAPHIC_MAP_CELL_POSITION_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_nULL_GEOGRAPHIC_MAP_CELL_POSITION : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !nULL_GEOGRAPHIC_MAP_CELL_POSITION_cell with Lazy.Undefined -> java_null)
let set_nULL_GEOGRAPHIC_MAP_CELL_POSITION value' = nULL_GEOGRAPHIC_MAP_CELL_POSITION_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "SimpleGeographicMapCellPositionFactory.get_nULL_GEOGRAPHIC_MAP_CELL_POSITION" (fun _ -> Obj.repr (get_nULL_GEOGRAPHIC_MAP_CELL_POSITION ()))
let () = java_register_static "SimpleGeographicMapCellPositionFactory.set_nULL_GEOGRAPHIC_MAP_CELL_POSITION" (fun value' -> set_nULL_GEOGRAPHIC_MAP_CELL_POSITION value'; Obj.repr ())
class simpleGeographicMapCellPositionFactory () =
  object
    

    method getInstance : 'any1 'return. 'any1 * int * int * int * int * int * int -> 'return = fun (_geographicMapInterface, (i_column : int), (i_row : int), (columns : int), (rows : int), (width : int), (height : int)) ->
        begin
        (Obj.magic ((new GeographicMapCellPosition.geographicMapCellPosition (i_column, i_row, columns, rows, width, height))))
        end [@@warning "-20"]

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory"
  end
let () = java_register_constructor "SimpleGeographicMapCellPositionFactory" (fun arguments -> Obj.repr (new simpleGeographicMapCellPositionFactory (Obj.obj arguments)))

let () = nULL_GEOGRAPHIC_MAP_CELL_POSITION_cell := lazy (Obj.repr ((new GeographicMapCellPosition.geographicMapCellPosition ((- 1), (- 1), (- 1), (- 1), (- 1), (- 1)))))


