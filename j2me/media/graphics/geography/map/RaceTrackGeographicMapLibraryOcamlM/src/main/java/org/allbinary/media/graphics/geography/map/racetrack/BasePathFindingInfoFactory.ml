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
(* package org.allbinary.media.graphics.geography.map.racetrack *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.game.layer.AllBinaryTiledLayer *)
(* import org.allbinary.logic.NullUtil *)
(* import org.allbinary.logic.string.StringMaker *)
(* import org.allbinary.media.graphics.geography.map.BasicGeographicMap *)
(* import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition *)
(* import org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory *)
(* import org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo *)
(* import org.allbinary.media.graphics.geography.pathfinding.PathFindingNode *)
(* import org.allbinary.media.graphics.geography.map.GeographicMapCellPositionFactoryInitVisitorInterface *)
(* import org.allbinary.string.CommonSeps *)

class basePathFindingInfoFactory () =
  object (self)
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    

    method init : 'any1 'any2. 'any1 * 'any2 * int array array -> unit = fun (geographicMapInterface_arg, pathFindingInfo_arg, (mapArray_arg : int array array)) ->
        let geographicMapInterface_arg = Obj.repr geographicMapInterface_arg in
        let pathFindingInfo_arg = Obj.repr pathFindingInfo_arg in
        begin
        (* Java nested class RaceTrackGeographicMapCellPositionFactoryInitVisitor: move it to its own module *) ();
        ignore (((Obj.magic geographicMapInterface_arg)#getGeographicMapCellPositionFactory ())#visit ((new RaceTrackGeographicMapCellPositionFactoryInitVisitor.raceTrackGeographicMapCellPositionFactoryInitVisitor [] ((Obj.magic self), (Obj.magic geographicMapInterface_arg), (Obj.magic pathFindingInfo_arg), mapArray_arg))))
        end [@@warning "-20"]
    

    method addStartPathFindingNode : 'any1 'any2. 'any1 * 'any2 -> unit = fun (pathFindingInfo_arg, startGeographicMapCellPosition) ->
        let pathFindingInfo_arg = Obj.repr pathFindingInfo_arg in
        let startGeographicMapCellPosition = Obj.repr startGeographicMapCellPosition in
        begin
        ignore ((Obj.magic pathFindingInfo_arg)#addStartPathFindingNode ((new PathFindingNode.pathFindingNode ((Obj.repr ((NullUtil.getInstance ())#nULL_OBJECT)), (Obj.magic startGeographicMapCellPosition)))))
        end [@@warning "-20"]
    

    method addEndPathFindingNode : 'any1 'any2. 'any1 * 'any2 -> unit = fun (pathFindingInfo_arg, endGeographicMapCellPosition) ->
        let pathFindingInfo_arg = Obj.repr pathFindingInfo_arg in
        let endGeographicMapCellPosition = Obj.repr endGeographicMapCellPosition in
        begin
        ignore ((Obj.magic pathFindingInfo_arg)#addEndPathFindingNode ((new PathFindingNode.pathFindingNode ((Obj.repr ((NullUtil.getInstance ())#nULL_OBJECT)), (Obj.magic endGeographicMapCellPosition)))))
        end [@@warning "-20"]
    

    method getInstancePathFindingInfo : 'any1 'return. 'any1 * int array array -> 'return = fun (_geographicMapInterface_arg, (_graphArray : int array array)) ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end [@@warning "-20"]

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.media.graphics.geography.map.racetrack.BasePathFindingInfoFactory"
  end [@@warning "-20"]
let () = java_register_constructor "BasePathFindingInfoFactory" (fun arguments -> Obj.repr (new basePathFindingInfoFactory (Obj.obj arguments)))


