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
(* package org.allbinary.media.graphics.geography.pathfinding *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.string.CommonStrings *)
(* import org.allbinary.util.BasicArrayList *)

let nULL_GEOGRAPHIC_PATH_FINDER_BASE_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_nULL_GEOGRAPHIC_PATH_FINDER_BASE : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !nULL_GEOGRAPHIC_PATH_FINDER_BASE_cell with Lazy.Undefined -> java_null)
let set_nULL_GEOGRAPHIC_PATH_FINDER_BASE value' = nULL_GEOGRAPHIC_PATH_FINDER_BASE_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "GeographicPathFinderBase.get_nULL_GEOGRAPHIC_PATH_FINDER_BASE" (fun _ -> Obj.repr (get_nULL_GEOGRAPHIC_PATH_FINDER_BASE ()))
let () = java_register_static "GeographicPathFinderBase.set_nULL_GEOGRAPHIC_PATH_FINDER_BASE" (fun value' -> set_nULL_GEOGRAPHIC_PATH_FINDER_BASE value'; Obj.repr ())
class geographicPathFinderBase () =
  object
    val mutable commonStrings : CommonStrings.commonStrings = (Obj.magic 0)
    method commonStrings = commonStrings
    method set_commonStrings value' = commonStrings <- value'
    

    method searchTotalPath : 'any1 'any2 'return. 'any1 * 'any2 * int -> 'return = fun (_startPathFindingNodeList, _endPathFindingNodeList, (_totalPaths : int)) ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end [@@warning "-20"]
    

    method searchTotalPathN : 'any1 'any2 'any4 'return. 'any1 * 'any2 * int * 'any4 -> 'return = fun (_startPathFindingNodeList, _endPathFindingNodeList, (_totalPaths : int), _multipassState) ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end [@@warning "-20"]

    initializer
      begin
        commonStrings <- ((CommonStrings.getInstance ()) :> CommonStrings.commonStrings);
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.media.graphics.geography.pathfinding.GeographicPathFinderBase"
  end
let () = java_register_constructor "GeographicPathFinderBase" (fun arguments -> Obj.repr (new geographicPathFinderBase (Obj.obj arguments)))

let () = nULL_GEOGRAPHIC_PATH_FINDER_BASE_cell := lazy (Obj.repr ((new geographicPathFinderBase ())))


