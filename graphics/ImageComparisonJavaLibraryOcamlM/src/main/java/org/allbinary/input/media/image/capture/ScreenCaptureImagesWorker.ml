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
(* package org.allbinary.input.media.image.capture *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.awt.image.BufferedImage *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.util.event.handler.BasicEventHandler *)
(* import org.allbinary.media.image.cache.BufferedImageFrameCacheable *)
(* import org.allbinary.string.CommonLabels *)
(* import org.allbinary.string.CommonStrings *)
(* import org.allbinary.time.TimeDelayHelper *)

let index : int ref = ref (0)
let get_index () = !index
let set_index value' = index := value'
let () = java_register_static "ScreenCaptureImagesWorker.get_index" (fun _ -> Obj.repr (get_index ()))
let () = java_register_static "ScreenCaptureImagesWorker.set_index" (fun value' -> set_index (Obj.obj value'); Obj.repr ())
class screenCaptureImagesWorker () =
  object (self)
    inherit BasicEventHandler.basicEventHandler ()
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable commonStrings : CommonStrings.commonStrings = (Obj.magic 0)
    method commonStrings = commonStrings
    method set_commonStrings value' = commonStrings <- value'
    val mutable running : bool = false
    method running = running
    method set_running value' = running <- value'
    val mutable screenScavangerRobot : ScreenScavangerRobot.screenScavangerRobot = (Obj.magic 0)
    method screenScavangerRobot = screenScavangerRobot
    method set_screenScavangerRobot value' = screenScavangerRobot <- value'
    
    

    method isRunning () : bool =
        begin
        running
        end [@@warning "-7"]
    

    method setRunning ((running_arg : bool)) : unit =
        begin
        running <- running_arg
        end [@@warning "-7"]
    

    method setThread ((_thread : java_thread)) : unit =
        begin
        ()
        end [@@warning "-7"]
    

    method run () : unit =
        begin
        (try
            ignore ((Obj.magic logUtil)#putF (commonStrings#sTART, (Obj.magic self), commonStrings#rUN));
            (self#setRunning (true));
            let timeHelper : TimeDelayHelper.timeDelayHelper ref = ref (((new TimeDelayHelper.timeDelayHelper (1000)) :> TimeDelayHelper.timeDelayHelper)) in ();
            while (self#isRunning ()) do
                ignore ((!timeHelper)#setStartTimeTNT ());
                let bufferedImage : Obj.t ref = ref ((Obj.repr (screenScavangerRobot#getScreenAsBufferedImages ()).(0))) in ();
                let frame : int ref = ref (!index) in ();
                index := !index + 1;
                ignore ((CapturedBufferedImagesCacheSingleton.getInstance ())#add ((new BufferedImageFrameCacheable.bufferedImageFrameCacheable ((Obj.magic !bufferedImage), !frame))));
                let capturedImageEvent : CapturedImageWorkerResultsEvent.capturedImageWorkerResultsEvent ref = ref (((new CapturedImageWorkerResultsEvent.capturedImageWorkerResultsEvent ((Obj.magic self), !frame, (Obj.magic !bufferedImage))) :> CapturedImageWorkerResultsEvent.capturedImageWorkerResultsEvent)) in ();
                ignore (self#fireEvent (!capturedImageEvent));
                ignore ((Obj.magic logUtil)#putF (((CommonLabels.getInstance ())#eLAPSED ^ java_string_of (Obj.repr (((!timeHelper)#getElapsedTNT ())))), (Obj.magic self), commonStrings#rUN));
                (self#setRunning (false))
            done;
            ignore ((Obj.magic logUtil)#putF (commonStrings#eND, (Obj.magic self), commonStrings#rUN))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            ignore ((Obj.magic logUtil)#put (commonStrings#eXCEPTION, (Obj.magic self), commonStrings#rUN, e))
        end)
        end [@@warning "-7"]

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        commonStrings <- ((CommonStrings.getInstance ()) :> CommonStrings.commonStrings);
        ();
        screenScavangerRobot <- (new ScreenScavangerRobot.screenScavangerRobot ());
        index := (ProcessingFrameIndexFactory.next ())
      end
    method jvmBinaryClassName () = "org.allbinary.input.media.image.capture.ScreenCaptureImagesWorker"
  end [@@warning "-20"]
let () = java_register_constructor "ScreenCaptureImagesWorker" (fun arguments -> Obj.repr (new screenCaptureImagesWorker (Obj.obj arguments)))


