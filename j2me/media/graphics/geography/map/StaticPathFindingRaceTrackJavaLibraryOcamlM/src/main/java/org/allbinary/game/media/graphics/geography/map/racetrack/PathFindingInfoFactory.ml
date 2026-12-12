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
(* package org.allbinary.game.media.graphics.geography.map.racetrack *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.string.CommonStrings *)
(* import org.allbinary.logic.communication.log.PreLogUtil *)
(* import org.allbinary.media.graphics.geography.map.BasicGeographicMap *)
(* import org.allbinary.media.graphics.geography.map.racetrack.BasePathFindingInfoFactory *)
(* import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackRoadsGeographicMapCellHistoryFactory *)
(* import org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo *)
(* import org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoFactoryBase *)
(* import org.allbinary.util.BasicArrayListS *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "PathFindingInfoFactory.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "PathFindingInfoFactory.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class pathFindingInfoFactory () =
  object (self)
    inherit BasePathFindingInfoFactory.basePathFindingInfoFactory ()
    
    

    method getInstancePathFindingInfo : 'any1 'return. 'any1 * int array array -> 'return = fun (geographicMapInterface, (graphArray : int array array)) ->
        let geographicMapInterface = Obj.repr geographicMapInterface in
        begin
        let commonStrings : CommonStrings.commonStrings ref = ref (((CommonStrings.getInstance ()) :> CommonStrings.commonStrings)) in ();
        ignore (Obj.magic (java_call_static "PreLogUtil.put" (Obj.repr ((!commonStrings)#sTART, (Obj.magic self), (!commonStrings)#gET_INSTANCE))));
        let pathFindingInfo : PathFindingInfo.pathFindingInfo ref = ref (((new PathFindingInfo.pathFindingInfo ((new PathFindingNodeCostInfoFactoryBase.pathFindingNodeCostInfoFactoryBase ()), ((new BasicArrayListS.basicArrayListS (1)) : BasicArrayListS.basicArrayListS :> BasicArrayList.basicArrayList), ((new BasicArrayListS.basicArrayListS (1)) : BasicArrayListS.basicArrayListS :> BasicArrayList.basicArrayList))) :> PathFindingInfo.pathFindingInfo)) in ();
        ignore ((RaceTrackRoadsGeographicMapCellHistoryFactory.getInstance ())#init ());
        ignore (self#init ((Obj.magic geographicMapInterface), !pathFindingInfo, graphArray));
        (Obj.magic (!pathFindingInfo))
        end [@@warning "-7-20"]

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.game.media.graphics.geography.map.racetrack.PathFindingInfoFactory"
  end
let () = java_register_constructor "PathFindingInfoFactory" (fun arguments -> Obj.repr (new pathFindingInfoFactory (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "PathFindingInfoFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new pathFindingInfoFactory ())))


