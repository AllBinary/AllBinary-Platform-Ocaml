(*
 
  AllBinary Open License Version 1 
  Copyright (c) 2003 AllBinary 
   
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
(* import org.allbinary.logic.NullUtil *)
(* import org.allbinary.thread.ARunnable *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.string.CommonStrings *)
(* import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition *)
(* import org.allbinary.media.graphics.geography.pathfinding.MultipassState *)
(* import org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo *)
(* import org.allbinary.util.BasicArrayList *)
(* import org.allbinary.util.BasicArrayListUtil *)

class secondRunnable (jouter : Obj.t) (multipassWaypointPathRunnable_arg) =
  object
    inherit ARunnable.aRunnable ()
    val mutable multipassWaypointPathRunnable : Obj.t = Obj.repr 0
    method multipassWaypointPathRunnable : 'r. 'r = Obj.magic multipassWaypointPathRunnable
    method set_multipassWaypointPathRunnable : 'v. 'v -> unit = fun value' -> multipassWaypointPathRunnable <- Obj.repr value'
    
    

    method run () : unit =
        begin
        ignore ((Obj.magic multipassWaypointPathRunnable)#processSecondRunnable ())
        end [@@warning "-7"]

    initializer
      begin
        ();
        multipassWaypointPathRunnable <- Obj.repr (multipassWaypointPathRunnable_arg)
      end
    method jvmBinaryClassName () = "org.allbinary.game.layer.MultipassWaypointPathRunnable$SecondRunnable"
  end [@@warning "-20"]
let () = java_register_constructor "SecondRunnable" (fun arguments -> Obj.repr (new secondRunnable (Obj.repr 0) (Obj.obj arguments)))


