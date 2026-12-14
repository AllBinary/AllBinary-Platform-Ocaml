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
(* package org.allbinary.game.configuration.feature *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import javax.microedition.lcdui.ChoiceGroup *)
(* import javax.microedition.lcdui.Item *)
(* import javax.microedition.lcdui.ItemStateListener *)
(* import org.allbinary.game.configuration.GameConfigurationGauge *)
(* import org.allbinary.game.configuration.GameConfigurationUtil *)
(* import org.allbinary.game.configuration.GameOptionsForm *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.string.StringMaker *)
(* import org.allbinary.string.CommonLabels *)
(* import org.allbinary.string.CommonStrings *)
(* import org.allbinary.util.BasicArrayList *)
(* import org.allbinary.util.BasicArrayListD *)

let toggleList_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_toggleList : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !toggleList_cell with Lazy.Undefined -> java_null)
let set_toggleList value' = toggleList_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "GameFeatureItemStateListener.get_toggleList" (fun _ -> Obj.repr (get_toggleList ()))
let () = java_register_static "GameFeatureItemStateListener.set_toggleList" (fun value' -> set_toggleList value'; Obj.repr ())
class gameFeatureItemStateListener (gameOptionsForm_arg) =
  object (self)
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable gameOptionsForm : Obj.t = Obj.repr 0
    method gameOptionsForm : 'r. 'r = Obj.magic gameOptionsForm
    method set_gameOptionsForm : 'v. 'v -> unit = fun value' -> gameOptionsForm <- Obj.repr value'
    
    

    method itemStateChanged : 'any1. 'any1 -> unit = fun (item) ->
        let item = Obj.repr item in
        begin
        (try
            let itemLabel : string ref = ref (((Obj.magic item)#getLabel ())) in ();
            ignore ((Obj.magic logUtil)#putF ((java_string_of (Obj.repr (((new StringMaker.stringMaker ())#append ((CommonLabels.getInstance ())#iTEM_LABEL))#append (!itemLabel)))), (Obj.magic self), "itemStateChanged"));
            if (java_instanceof (Obj.repr (Obj.magic item)) "GameConfigurationGauge") then begin
                ignore ((Obj.magic (Allbinary_java_null.java_non_null "GameConfigurationUtil.getInstance" (java_call_static "GameConfigurationUtil.getInstance" (Obj.repr ()))))#change ((Obj.magic gameOptionsForm), (Obj.magic (Obj.magic item))))
            end else if (java_instanceof (Obj.repr (Obj.magic item)) "ChoiceGroup") then begin
                let gameFeatureUtil : GameFeatureUtil.gameFeatureUtil ref = ref (((GameFeatureUtil.getInstance ()) :> GameFeatureUtil.gameFeatureUtil)) in ();
                if ((!gameFeatureUtil)#isExclusive (!itemLabel)) then begin
                    ignore ((!gameFeatureUtil)#updateExclusiveForChoiceGroup ((Obj.magic (Obj.magic item))))
                end else begin
                    ignore ((!gameFeatureUtil)#updateMultiple ((Obj.magic (Obj.magic item))))
                end
            end
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            let commonStrings : CommonStrings.commonStrings ref = ref (((CommonStrings.getInstance ()) :> CommonStrings.commonStrings)) in ();
            ignore ((Obj.magic logUtil)#put ((!commonStrings)#eXCEPTION, (Obj.magic self), "itemStateChanged", e))
        end)
        end [@@warning "-20"]

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        ();
        gameOptionsForm <- Obj.repr (gameOptionsForm_arg);
        let gameFeatureFactory : GameFeatureFactory.gameFeatureFactory ref = ref (((GameFeatureFactory.getInstance ()) :> GameFeatureFactory.gameFeatureFactory)) in ();
        ignore (Obj.magic (java_call_static "GameFeatureItemStateListener.add" (Obj.repr ((!gameFeatureFactory)#aRTIFICIAL_INTELLEGENCE_PROCESSOR))));
        ignore (Obj.magic (java_call_static "GameFeatureItemStateListener.add" (Obj.repr ((!gameFeatureFactory)#cOLLIDABLE_INTERFACE_LAYER_PROCESSOR))));
        ignore (Obj.magic (java_call_static "GameFeatureItemStateListener.add" (Obj.repr ((!gameFeatureFactory)#dAMAGE_FLOATERS))));
        ignore (Obj.magic (java_call_static "GameFeatureItemStateListener.add" (Obj.repr ((!gameFeatureFactory)#dROPPED_ITEMS))));
        ignore (Obj.magic (java_call_static "GameFeatureItemStateListener.add" (Obj.repr ((!gameFeatureFactory)#gAME_INPUT_LAYER_PROCESSOR))));
        ignore (Obj.magic (java_call_static "GameFeatureItemStateListener.add" (Obj.repr ((!gameFeatureFactory)#hEALTH_BARS))));
        ignore (Obj.magic (java_call_static "GameFeatureItemStateListener.add" (Obj.repr ((!gameFeatureFactory)#sOUND))));
        ignore (Obj.magic (java_call_static "GameFeatureItemStateListener.add" (Obj.repr ((!gameFeatureFactory)#tICKABLE_LAYER_PROCESSOR))))
      end
    method jvmBinaryClassName () = "org.allbinary.game.configuration.feature.GameFeatureItemStateListener"
  end [@@warning "-20"]
let () = java_register_constructor "GameFeatureItemStateListener" (fun arguments -> Obj.repr (new gameFeatureItemStateListener (Obj.obj arguments)))

let add : 'any1. 'any1 -> unit = fun (gameFeature) ->
        let gameFeature = Obj.repr gameFeature in
        begin
        if (not ((Obj.obj (get_toggleList ()) : BasicArrayList.basicArrayList)#contains ((Obj.magic gameFeature)))) then begin
            ignore ((Obj.obj (get_toggleList ()) : BasicArrayList.basicArrayList)#add ((Obj.magic gameFeature)))
        end
        end [@@warning "-20"]
let () = java_register_static "GameFeatureItemStateListener.add" (fun arguments -> Obj.repr (add (Obj.obj arguments)))

let () = toggleList_cell := lazy (Obj.repr ((new BasicArrayListD.basicArrayListD ())))


