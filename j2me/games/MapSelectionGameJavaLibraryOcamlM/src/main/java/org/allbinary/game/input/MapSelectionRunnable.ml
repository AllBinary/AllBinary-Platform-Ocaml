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
(* package org.allbinary.game.input *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import javax.microedition.lcdui.Canvas *)
(* import org.allbinary.util.BasicArrayList *)
(* import org.allbinary.logic.system.security.licensing.LockedFeatureNotificationUtil *)
(* import org.allbinary.logic.system.security.licensing.LockedUtil *)
(* import org.allbinary.canvas.Processor *)
(* import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas *)
(* import org.allbinary.game.displayable.canvas.PreGameSelectorPaintable *)
(* import org.allbinary.game.input.event.GameKeyEventHandler *)
(* import org.allbinary.game.input.event.GameKeyEventUtil *)
(* import org.allbinary.layer.AllBinaryLayerManager *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.string.CommonStrings *)
(* import org.allbinary.media.audio.SecondaryPlayerQueueFactory *)
(* import org.allbinary.media.audio.SelectSound *)
(* import org.allbinary.media.graphics.geography.map.racetrack.MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface *)
(* import org.allbinary.thread.ABRunnable *)
(* import org.allbinary.thread.ThreadObjectUtil *)
(* import org.allbinary.time.TimeDelayHelper *)

class mapSelectionRunnable (jouter : Obj.t) (inputProcessor_arg) =
  object (self)
    inherit ABRunnable.aBRunnable ()
    val mutable inputProcessor : Obj.t = Obj.repr 0
    method inputProcessor : 'r. 'r = Obj.magic inputProcessor
    method set_inputProcessor : 'v. 'v -> unit = fun value' -> inputProcessor <- Obj.repr value'
    
    

    method run () : unit =
        begin
        (try
            ignore (self#setRunning (true));
            ignore ((SecondaryPlayerQueueFactory.getInstance ())#add ((SelectSound.getInstance ())));
            let track : int ref = ref (((((Obj.magic inputProcessor)#preGameSelectorPaintable#getPreGameSelectionForm ())#getSelectedIndex ()) + 1)) in ();
            let wave : int ref = ref (((Obj.magic inputProcessor)#raceTrackGeographicMapInterfaceFactoryInterface#getFirstWaveWithTrack (!track))) in ();
            ignore ((((Obj.magic inputProcessor)#gameCanvas#getLayerManager ())#getGameInfo ())#setCurrentLevel (!wave));
            ignore ((Obj.magic inputProcessor)#gameCanvas#buildGameInit (false));
            ignore ((GameKeyEventHandler.getInstance ())#removeListener (((Obj.magic inputProcessor)#getPlayerGameInput ())));
            ignore (self#setRunning (false))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            ignore (self#setRunning (false));
            let logUtil : Obj.t ref = ref ((Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))))) in ();
            let commonStrings : CommonStrings.commonStrings ref = ref (((CommonStrings.getInstance ()) :> CommonStrings.commonStrings)) in ();
            ignore ((Obj.magic (!logUtil))#put ((!commonStrings)#eXCEPTION, (Obj.magic self), (!commonStrings)#rUN, e))
        end)
        end [@@warning "-7"]

    initializer
      begin
        ();
        inputProcessor <- Obj.repr (inputProcessor_arg)
      end
    method jvmBinaryClassName () = "org.allbinary.game.input.MapSelectionGameInputProcessor$MapSelectionRunnable"
  end [@@warning "-20"]
let () = java_register_constructor "MapSelectionRunnable" (fun arguments -> Obj.repr (new mapSelectionRunnable (Obj.repr 0) (Obj.obj arguments)))


