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
(* package org.allbinary.game.view *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.game.layer.AllBinaryTiledLayer *)
(* import org.allbinary.layer.Layer *)
(* import org.allbinary.layer.NullLayer *)
(* import org.allbinary.view.ViewPosition *)

class tileLayerPositionIntoViewPosition () =
  object
    inherit ViewPosition.viewPosition (0, 0, 0) as super
    val mutable tiledLayer : Layer.layer = (Obj.magic 0)
    method tiledLayer = tiledLayer
    method set_tiledLayer value' = tiledLayer <- value'
    
    

    method getX () : int =
        begin
        ((super#getX ()) - (tiledLayer#getXP ()))
        end [@@warning "-7"]
    

    method getY () : int =
        begin
        ((super#getY ()) - (tiledLayer#getYP ()))
        end [@@warning "-7"]
    

    method getZ () : int =
        begin
        ((super#getZ ()) - (tiledLayer#getZP ()))
        end [@@warning "-7"]
    

    method setTiledLayer : 'any1. 'any1 -> unit = fun (tiledLayer_arg) ->
        let tiledLayer_arg = Obj.repr tiledLayer_arg in
        begin
        tiledLayer <- ((Obj.magic tiledLayer_arg) :> Layer.layer)
        end [@@warning "-7-20"]

    initializer
      begin
        tiledLayer <- ((NullLayer.getInstance ()) :> Layer.layer);
        ();
        (* super(...) is the inherit clause *) ()
      end
    method jvmBinaryClassName () = "org.allbinary.game.view.TileLayerPositionIntoViewPosition"
  end
let () = java_register_constructor "TileLayerPositionIntoViewPosition" (fun arguments -> Obj.repr (new tileLayerPositionIntoViewPosition (Obj.obj arguments)))


