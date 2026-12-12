(*
 
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
*)
(* Generated Code Do Not Modify *)
(* package org.allbinary.thread *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas *)
(* import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory *)
(* import org.allbinary.image.ImageCache *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.string.CommonStrings *)

class imageCacheRunnable (jouter : Obj.t) (imageCache_arg) =
  object (self)
    inherit ABRunnable.aBRunnable ()
    val mutable imageCache : Obj.t = Obj.repr 0
    method imageCache : 'r. 'r = Obj.magic imageCache
    method set_imageCache : 'v. 'v -> unit = fun value' -> imageCache <- Obj.repr value'
    
    

    method run () : unit =
        begin
        let logUtil : Obj.t ref = ref ((Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))))) in ();
        (try
            ignore (self#setRunning (true));
            ignore ((Obj.magic imageCache)#waitForLoadNow ());
            ignore ((Obj.magic imageCache)#loadImages ());
            ignore ((Obj.magic imageCache)#loadRemainingAnimations ());
            ignore (self#setRunning (false));
            let progressCanvas : ProgressCanvas.progressCanvas ref = ref (((Obj.magic (java_call_static "ProgressCanvasFactory.getInstance" (Obj.repr ()))) :> ProgressCanvas.progressCanvas)) in ();
            if (not (!progressCanvas)#inProgress) then begin
                ignore ((!progressCanvas)#endFromInitialLazyLoadingComplete ())
            end
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            ignore (self#setRunning (false));
            let commonStrings : CommonStrings.commonStrings ref = ref (((CommonStrings.getInstance ()) :> CommonStrings.commonStrings)) in ();
            ignore ((Obj.magic (!logUtil))#put ((!commonStrings)#eXCEPTION, (Obj.magic self), (!commonStrings)#rUN, e))
        end)
        end [@@warning "-7"]

    initializer
      begin
        ();
        imageCache <- Obj.repr (imageCache_arg)
      end
    method jvmBinaryClassName () = "org.allbinary.thread.ConcurrentImageLoadingProcessor$ImageCacheRunnable"
  end [@@warning "-20"]
let () = java_register_constructor "ImageCacheRunnable" (fun arguments -> Obj.repr (new imageCacheRunnable (Obj.repr 0) (Obj.obj arguments)))


