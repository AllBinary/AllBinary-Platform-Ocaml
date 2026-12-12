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
(* package org.allbinary.game.layer.building *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import javax.microedition.lcdui.Font *)
(* import javax.microedition.lcdui.Graphics *)
(* import org.allbinary.game.ag.layer.hud.basic.NumberStringHud *)
(* import org.allbinary.game.ag.layer.hud.basic.NumberStringHudFactory *)
(* import org.allbinary.game.layer.SelectionHudPaintable *)
(* import org.allbinary.string.CommonStrings *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.game.graphics.hud.BasicHudFactory *)
(* import org.allbinary.game.layer.NullPathFindingLayer *)
(* import org.allbinary.game.layer.PathFindingLayerInterface *)
(* import org.allbinary.graphics.color.BasicColor *)
(* import org.allbinary.graphics.font.MyFontProcessor *)
(* import org.allbinary.logic.math.MathUtil *)

class buildingNumberHud ((label : string), (maximum : int), (basicHudFactory : BasicHudFactory.basicHudFactory), (basicColor_arg : BasicColor.basicColor), (baseTextX_arg : int), (baseY_arg : int), (row_arg : int), (prefixLength_arg : int), (positionBeforeMeasurement_arg : bool)) =
  object (self)
    inherit NumberStringHud.numberStringHud (label, maximum, (Obj.magic (Obj.magic basicHudFactory))#aBSOLUTE, (Obj.magic (Obj.magic basicHudFactory))#hORIZONTAL, 0, basicColor_arg) as super
    val mutable baseTextX : int = 0
    method baseTextX = baseTextX
    method set_baseTextX value' = baseTextX <- value'
    val mutable baseY : int = 0
    method baseY = baseY
    method set_baseY value' = baseY <- value'
    val mutable row : int = 0
    method row = row
    method set_row value' = row <- value'
    val mutable prefixLength : int = 0
    method prefixLength = prefixLength
    method set_prefixLength value' = prefixLength <- value'
    val mutable positionBeforeMeasurement : bool = false
    method positionBeforeMeasurement = positionBeforeMeasurement
    method set_positionBeforeMeasurement value' = positionBeforeMeasurement <- value'
    
    

    method updateMeasurement : 'any1. 'any1 -> unit = fun (graphics) ->
        let graphics = Obj.repr graphics in
        begin
        if (not positionBeforeMeasurement) then begin
            ignore (super#updateMeasurement ((Obj.magic graphics)))
        end;
        let font : Obj.t ref = ref ((Obj.repr ((Obj.magic graphics)#getFont ()))) in ();
        (self#set_updateMaxWidth) ((baseTextX + (prefixLength * ((Obj.magic (!font))#getHeight ()))));
        (self#set_updateMaxHeight) ((baseY + (row * ((Obj.magic (!font))#getHeight ()))));
        if positionBeforeMeasurement then begin
            ignore (super#updateMeasurement ((Obj.magic graphics)))
        end
        end [@@warning "-7-20"]

    initializer
      begin
        ();
        (* super(...) is the inherit clause *) ();
        baseTextX <- baseTextX_arg;
        baseY <- baseY_arg;
        row <- row_arg;
        prefixLength <- prefixLength_arg;
        positionBeforeMeasurement <- positionBeforeMeasurement_arg
      end
    method jvmBinaryClassName () = "org.allbinary.game.layer.building.BuildingInfoHudPaintable$BuildingNumberHud"
  end
let () = java_register_constructor "BuildingNumberHud" (fun arguments -> Obj.repr (new buildingNumberHud (Obj.obj arguments)))


