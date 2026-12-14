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
(* package org.allbinary.input.automation.actions.script.condition *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.awt.Color *)
(* import java.awt.Point *)
(* import java.awt.image.BufferedImage *)
(* import java.util.HashMap *)
(* import org.allbinary.data.tree.dom.DomNodeHelper *)
(* import org.allbinary.data.tree.dom.DomSearchHelper *)
(* import org.allbinary.data.tree.dom.ModDomHelper *)
(* import org.allbinary.graphics.color.ColorCacheFactory *)
(* import org.allbinary.graphics.color.ColorCacheable *)
(* import org.allbinary.input.media.image.capture.CapturedBufferedImagesCacheSingleton *)
(* import org.allbinary.logic.StdUtil *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.string.StringMaker *)
(* import org.allbinary.logic.util.cache.AutomaticCacheInterface *)
(* import org.allbinary.media.image.analysis.ColorRange *)
(* import org.allbinary.media.image.analysis.ColorRangeInterface *)
(* import org.allbinary.media.image.cache.BufferedImageFrameCacheable *)
(* import org.allbinary.string.CommonSeps *)
(* import org.w3c.dom.Document *)
(* import org.w3c.dom.Node *)
(* import org.w3c.dom.NodeList *)

let nAME : string = "If Color At"
let get_nAME () = nAME
let () = java_register_static "ColorAtActionScriptCondition.get_nAME" (fun _ -> Obj.repr (get_nAME ()))
let jskip_colorAtActionScriptCondition : bool ref = ref false
class colorAtActionScriptCondition () =
  object (self)
    inherit BasicProfileActionScriptCondition.basicProfileActionScriptCondition (nAME) as super
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable colorAtActionScriptConditionJPanel : ColorAtActionScriptConditionJPanel.colorAtActionScriptConditionJPanel = (Obj.magic 0)
    method colorAtActionScriptConditionJPanel = colorAtActionScriptConditionJPanel
    method set_colorAtActionScriptConditionJPanel value' = colorAtActionScriptConditionJPanel <- value'
    val mutable point : Obj.t = Obj.repr 0
    method point : 'r. 'r = Obj.magic point
    method set_point : 'v. 'v -> unit = fun value' -> point <- Obj.repr value'
    val mutable colorRangeInterface : ColorRangeInterface.colorRangeInterface = (Obj.magic 0)
    method colorRangeInterface = colorRangeInterface
    method set_colorRangeInterface value' = colorRangeInterface <- value'
    
    
    

    method init () : unit =
        begin
        colorAtActionScriptConditionJPanel <- (new ColorAtActionScriptConditionJPanel.colorAtActionScriptConditionJPanel ((Obj.magic self)))
        end [@@warning "-7"]
    

    method getPoint : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic point)))
        end [@@warning "-7"]
    

    method setPoint : 'any1. 'any1 -> unit = fun (point_arg) ->
        let point_arg = Obj.repr point_arg in
        begin
        point <- Obj.repr ((Obj.magic point_arg))
        end [@@warning "-7-20"]
    

    method showDialog () : unit =
        begin
        ignore ((colorAtActionScriptConditionJPanel#getColorAtActionJDialog ())#setVisible (true))
        end [@@warning "-7"]
    

    method toHashMap () : java_hash_map =
        begin
        let hashMap : java_hash_map ref = ref ((((Obj.magic (Allbinary_java_null.java_non_null "StdUtil.getInstance" (java_call_static "StdUtil.getInstance" (Obj.repr ()))))#createHashMap ()) :> java_hash_map)) in ();
        ignore ((!hashMap)#put ((ColorAtActionScriptConditionData.get_lOCATION_X ()), (string_of_int ((self#getPoint ())#x))));
        ignore ((!hashMap)#put ((ColorAtActionScriptConditionData.get_lOCATION_Y ()), (string_of_int ((self#getPoint ())#y))));
        ignore ((!hashMap)#put ((ColorAtActionScriptConditionData.get_mIN_RED ()), (string_of_int (((self#getColorRangeInterface ())#getMinRed ())))));
        ignore ((!hashMap)#put ((ColorAtActionScriptConditionData.get_mAX_RED ()), (string_of_int (((self#getColorRangeInterface ())#getMaxRed ())))));
        ignore ((!hashMap)#put ((ColorAtActionScriptConditionData.get_mIN_GREEN ()), (string_of_int (((self#getColorRangeInterface ())#getMinGreen ())))));
        ignore ((!hashMap)#put ((ColorAtActionScriptConditionData.get_mAX_GREEN ()), (string_of_int (((self#getColorRangeInterface ())#getMaxGreen ())))));
        ignore ((!hashMap)#put ((ColorAtActionScriptConditionData.get_mIN_BLUE ()), (string_of_int (((self#getColorRangeInterface ())#getMinBlue ())))));
        ignore ((!hashMap)#put ((ColorAtActionScriptConditionData.get_mAX_BLUE ()), (string_of_int (((self#getColorRangeInterface ())#getMaxBlue ())))));
        ignore ((Obj.magic logUtil)#putF (("HashMap: " ^ (java_string_of (Obj.repr (!hashMap)))), (Obj.magic self), "toHashMap()"));
        (!hashMap :> java_hash_map)
        end [@@warning "-7"]
    

    method toXmlNode : 'any1 'return. 'any1 -> 'return = fun (document) ->
        let document = Obj.repr document in
        begin
        let node : Obj.t ref = ref ((Obj.repr (super#toXmlNode ((Obj.magic document))))) in ();
        ignore ((Obj.magic (!node))#appendChild ((ModDomHelper.createNodeWithValueNodes_j3_Document_String_HashMap ((Obj.magic document), (ColorAtActionScriptConditionData.get_nAME ()), (self#toHashMap ())))));
        (Obj.magic ((Obj.magic !node)))
        end [@@warning "-7-20"]
    

    method shouldProcess_j1_long ((frame : int)) : bool =
        try
        begin
        let capturedBufferedImageCacheable : BufferedImageFrameCacheable.bufferedImageFrameCacheable ref = ref (((Obj.magic (((Obj.magic (CapturedBufferedImagesCacheSingleton.getInstance ())))#get ((frame)))) :> BufferedImageFrameCacheable.bufferedImageFrameCacheable)) in ();
        let bufferedImage : Obj.t ref = ref ((Obj.repr ((!capturedBufferedImageCacheable)#getBufferedImage ()))) in ();
        let automaticCacheInterface : AutomaticCacheInterface.automaticCacheInterface ref = ref (((ColorCacheFactory.getInstance ()) :> AutomaticCacheInterface.automaticCacheInterface)) in ();
        let colorInteger : int ref = ref ((((Obj.magic (!bufferedImage))#getRGB ((self#getPoint ())#x, (self#getPoint ())#y)))) in ();
        let colorCacheable : ColorCacheable.colorCacheable ref = ref (((Obj.magic ((!automaticCacheInterface)#get (!colorInteger))) :> ColorCacheable.colorCacheable)) in ();
        let color : Obj.t ref = ref ((Obj.repr ((!colorCacheable)#getColor ()))) in ();
        if (colorRangeInterface#isInRange ((Obj.magic !color))) then begin
            raise (Java_return (Obj.repr ((super#shouldProcess (frame)))))
        end;
        false
        end
        with Java_return value -> Obj.obj value [@@warning "-7"]
    

    method log () : unit =
        begin
        let message : string ref = ref ((java_string_of (Obj.repr (((((new StringMaker.stringMaker ())#append ("getPoint(): "))#append ((java_string_of (Obj.repr (self#getPoint ())))))#append ((CommonSeps.getInstance ())#nEW_LINE))#append ((java_string_of (Obj.repr (self#getColorRangeInterface ())))))))) in ();
        ignore ((Obj.magic logUtil)#putF (!message, (Obj.magic self), "log"))
        end [@@warning "-7"]
    

    method getColorRangeInterface : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic (colorRangeInterface))
        end [@@warning "-7"]
    

    method setColorRangeInterface : 'any1. 'any1 -> unit = fun (colorRangeInterface_arg) ->
        let colorRangeInterface_arg = Obj.repr colorRangeInterface_arg in
        begin
        colorRangeInterface <- (Obj.magic colorRangeInterface_arg)
        end [@@warning "-7-20"]

    initializer
      begin
        let jskip = !jskip_colorAtActionScriptCondition in jskip_colorAtActionScriptCondition := false;
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        colorRangeInterface <- ((Obj.magic (new ColorRange.colorRange ())) :> ColorRangeInterface.colorRangeInterface);
        ();
        if not jskip then begin ();
        (* super(...) is the inherit clause *) ();
        point <- Obj.repr ((new Point.point (0, 0)));
        (self#init ())
        end
      end
    method jvmBinaryClassName () = "org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptCondition"
  end [@@warning "-20"]
(* Java overloaded constructors: an OCaml class has one constructor *)
let jinit_colorAtActionScriptCondition_1 (jself : Obj.t) (node) : unit =
  let self : colorAtActionScriptCondition = Obj.magic jself in
        (* super(...) is the inherit clause *) ();
        self#set_point ((new Point.point (0, 0)));
        let actionNode : Obj.t ref = ref ((Obj.repr (DomSearchHelper.getNode ((ColorAtActionScriptConditionData.get_nAME ()), ((Obj.magic node)#getChildNodes ()))))) in ();
        if ((Obj.repr ((Obj.magic !actionNode))) != (Obj.repr ((Obj.magic 0)))) then begin
            let nodeList : Obj.t ref = ref ((Obj.repr ((Obj.magic (!actionNode))#getChildNodes ()))) in ();
            for index = 0 to ((Obj.magic (!nodeList))#getLength ()) - 1 do
                let childNode : Obj.t ref = ref ((Obj.repr ((Obj.magic (!nodeList))#item (index)))) in ();
                if ((((Obj.magic (!childNode))#getNodeName ())#compareTo ((ColorAtActionScriptConditionData.get_lOCATION_X ()))) == 0) then begin
                    let locationX : string ref = ref ((DomNodeHelper.getTextNodeValue_j1 ((Obj.magic !childNode)))) in ();
                    ignore ((Obj.magic self#point)#set_x ((int_of_string (Stdlib.String.trim (!locationX)))))
                end else if ((((Obj.magic (!childNode))#getNodeName ())#compareTo ((ColorAtActionScriptConditionData.get_lOCATION_Y ()))) == 0) then begin
                    let locationY : string ref = ref ((DomNodeHelper.getTextNodeValue_j1 ((Obj.magic !childNode)))) in ();
                    ignore ((Obj.magic self#point)#set_y ((int_of_string (Stdlib.String.trim (!locationY)))))
                end else if ((((Obj.magic (!childNode))#getNodeName ())#compareTo ((ColorAtActionScriptConditionData.get_mIN_RED ()))) == 0) then begin
                    let string : string ref = ref ((DomNodeHelper.getTextNodeValue_j1 ((Obj.magic !childNode)))) in ();
                    ignore ((self#getColorRangeInterface ())#setMinRed ((int_of_string (Stdlib.String.trim (!string)))))
                end else if ((((Obj.magic (!childNode))#getNodeName ())#compareTo ((ColorAtActionScriptConditionData.get_mAX_RED ()))) == 0) then begin
                    let string : string ref = ref ((DomNodeHelper.getTextNodeValue_j1 ((Obj.magic !childNode)))) in ();
                    ignore ((self#getColorRangeInterface ())#setMaxRed ((int_of_string (Stdlib.String.trim (!string)))))
                end else if ((((Obj.magic (!childNode))#getNodeName ())#compareTo ((ColorAtActionScriptConditionData.get_mIN_GREEN ()))) == 0) then begin
                    let string : string ref = ref ((DomNodeHelper.getTextNodeValue_j1 ((Obj.magic !childNode)))) in ();
                    ignore ((self#getColorRangeInterface ())#setMinGreen ((int_of_string (Stdlib.String.trim (!string)))))
                end else if ((((Obj.magic (!childNode))#getNodeName ())#compareTo ((ColorAtActionScriptConditionData.get_mAX_GREEN ()))) == 0) then begin
                    let string : string ref = ref ((DomNodeHelper.getTextNodeValue_j1 ((Obj.magic !childNode)))) in ();
                    ignore ((self#getColorRangeInterface ())#setMaxGreen ((int_of_string (Stdlib.String.trim (!string)))))
                end else if ((((Obj.magic (!childNode))#getNodeName ())#compareTo ((ColorAtActionScriptConditionData.get_mIN_BLUE ()))) == 0) then begin
                    let string : string ref = ref ((DomNodeHelper.getTextNodeValue_j1 ((Obj.magic !childNode)))) in ();
                    ignore ((self#getColorRangeInterface ())#setMinBlue ((int_of_string (Stdlib.String.trim (!string)))))
                end else if ((((Obj.magic (!childNode))#getNodeName ())#compareTo ((ColorAtActionScriptConditionData.get_mAX_BLUE ()))) == 0) then begin
                    let string : string ref = ref ((DomNodeHelper.getTextNodeValue_j1 ((Obj.magic !childNode)))) in ();
                    ignore ((self#getColorRangeInterface ())#setMaxBlue ((int_of_string (Stdlib.String.trim (!string)))))
                end
            done
        end else begin
            raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr ("Color At Action Script Condition Node Null")))
        end;
        (self#init ());
  ignore self [@@warning "-26-27-32"]
let () = java_register_constructor "ColorAtActionScriptCondition" (fun arguments -> Obj.repr (new colorAtActionScriptCondition (Obj.obj arguments)))
let new_colorAtActionScriptCondition_1 jarguments =
  let self = new colorAtActionScriptCondition () in
  jinit_colorAtActionScriptCondition_1 (Obj.repr self) jarguments;
  self
let () = java_register_constructor "ColorAtActionScriptCondition:1" (fun arguments -> Obj.repr (new_colorAtActionScriptCondition_1 (Obj.obj arguments)))


