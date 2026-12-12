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
(* package org.allbinary.game.layer.unit *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import javax.microedition.lcdui.Canvas *)
(* import org.allbinary.game.layer.SteeringVisitor *)
(* import org.allbinary.game.layer.AdvancedRTSGameLayer *)
(* import org.allbinary.game.layer.CollidableCompositeLayer *)
(* import org.allbinary.game.layer.CollidableRTSBehavior *)
(* import org.allbinary.util.BasicArrayList *)
(* import org.allbinary.game.input.event.GameKeyEventFactory *)
(* import org.allbinary.game.layer.AllBinaryTiledLayer *)
(* import org.allbinary.game.layer.TiledLayerUtil *)
(* import org.allbinary.game.layer.geographic.map.LayerPartialCellPositionsUtil *)
(* import org.allbinary.logic.NullUtil *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.java.bool.BooleanFactory *)
(* import org.allbinary.math.AngleInfo *)
(* import org.allbinary.media.graphics.geography.map.BasicGeographicMap *)
(* import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface *)
(* import org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory *)
(* import org.allbinary.string.CommonStrings *)

class simpleSteeringVisitor (jouter : Obj.t) () =
  object (self)
    inherit SteeringVisitor.steeringVisitor ()
    

    method visit : 'any1. 'any1 -> Obj.t = fun (anyType) ->
        let anyType = Obj.repr anyType in
        try
        begin
        let logUtil : Obj.t ref = ref ((Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))))) in ();
        (try
            let ownerLayer : CollidableCompositeLayer.collidableCompositeLayer ref = ref (((Obj.magic anyType) :> CollidableCompositeLayer.collidableCompositeLayer)) in ();
            if (((self#getList ())#size ()) > 0) then begin
                let allbinaryLayer : CollidableCompositeLayer.collidableCompositeLayer ref = ref (((Obj.magic ((self#getList ())#get (0))) :> CollidableCompositeLayer.collidableCompositeLayer)) in ();
                let clear : bool ref = ref (((Obj.magic jouter)#steer (!ownerLayer, !allbinaryLayer))) in ();
                if !clear then begin
                    ignore ((self#getList ())#clear ());
                    raise (Java_return (Obj.repr ((NullUtil.getInstance ())#nULL_OBJECT)))
                end;
                raise (Java_return (Obj.repr ((BooleanFactory.getInstance ())#tRUE)))
            end;
            (Obj.repr ((NullUtil.getInstance ())#nULL_OBJECT))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            let commonStrings : CommonStrings.commonStrings ref = ref (((CommonStrings.getInstance ()) :> CommonStrings.commonStrings)) in ();
            ignore ((Obj.magic (!logUtil))#put ((!commonStrings)#eXCEPTION, (Obj.magic self), "visit", e));
            (Obj.repr ((NullUtil.getInstance ())#nULL_OBJECT))
        end)
        end
        with Java_return value -> Obj.obj value [@@warning "-7"]

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.game.layer.unit.CollidableUnitBehavior$SimpleSteeringVisitor"
  end
let () = java_register_constructor "SimpleSteeringVisitor" (fun arguments -> Obj.repr (new simpleSteeringVisitor (Obj.repr 0) (Obj.obj arguments)))


