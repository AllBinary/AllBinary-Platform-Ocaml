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
(* package org.allbinary.image *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.io.InputStream *)
(* import javax.microedition.lcdui.Image *)
(* import javax.microedition.lcdui.NullImage *)
(* import org.allbinary.J2MEUtil *)
(* import org.allbinary.TsUtil *)
(* import org.allbinary.animation.image.LazyImageRotationAnimation *)
(* import org.allbinary.canvas.GameGlobalsFactory *)
(* import org.allbinary.canvas.Processor *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.string.CommonStrings *)
(* import org.allbinary.logic.string.StringMaker *)
(* import org.allbinary.data.resource.ResourceUtil *)
(* import org.allbinary.game.canvas.ABToGBUtil *)
(* import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas *)
(* import org.allbinary.game.gd.resource.GDLazyResources *)
(* import org.allbinary.game.gd.resource.GDResources *)
(* import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas *)
(* import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory *)
(* import org.allbinary.string.CommonSeps *)
(* import org.allbinary.logic.string.StringUtil *)
(* import org.allbinary.system.Memory *)
(* import org.allbinary.thread.BaseImageLoadingProcessor *)
(* import org.allbinary.thread.ConcurrentImageLoadingProcessor *)
(* import org.allbinary.thread.SynchObject *)
(* import org.allbinary.util.BasicArrayList *)
(* import org.allbinary.util.BasicArrayListD *)
(* import org.allbinary.logic.ABSystemWrapper *)

class hTMLEndProcessor (jouter : Obj.t) () =
  object
    inherit Processor.processor ()
    

    method process () : unit =
        begin
        let size : int ref = ref (((Obj.magic jouter) #gdResources)#currentLayoutRequiredTotal) in ();
        if (!size = 0) then begin
            let progressCanvas : ProgressCanvas.progressCanvas ref = ref (((Obj.magic (java_call_static "ProgressCanvasFactory.getInstance" (Obj.repr ()))) :> ProgressCanvas.progressCanvas)) in ();
            ignore ((!progressCanvas)#endIfPaintedSinceStart ())
        end else if (((Obj.magic jouter) #totalLoaded) > (!size / 12)) then begin
            let progressCanvas : ProgressCanvas.progressCanvas ref = ref (((Obj.magic (java_call_static "ProgressCanvasFactory.getInstance" (Obj.repr ()))) :> ProgressCanvas.progressCanvas)) in ();
            ignore ((!progressCanvas)#endIfPaintedSinceStart ());
            (Obj.magic jouter) #set_endProcessor ((new NotHTMLEndProcessor.notHTMLEndProcessor jouter ()))
        end
        end [@@warning "-7"]

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.image.ImageCache$HTMLEndProcessor"
  end
let () = java_register_constructor "HTMLEndProcessor" (fun arguments -> Obj.repr (new hTMLEndProcessor (Obj.repr 0) (Obj.obj arguments)))


