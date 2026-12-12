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
(* package org.allbinary.game.displayable.canvas *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.canvas.RunnableCanvas *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.string.CommonStrings *)

class runnableCanvasSingleThreadStartRunnable ((demoCanvas : RunnableCanvas.runnableCanvas)) =
  object (self)
    inherit GameRunnable.gameRunnable ()
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable runnableCanvas : RunnableCanvas.runnableCanvas = (Obj.magic 0)
    method runnableCanvas = runnableCanvas
    method set_runnableCanvas value' = runnableCanvas <- value'
    
    

    method run () : unit =
        begin
        (try
            ignore (runnableCanvas#run ())
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            let commonStrings : CommonStrings.commonStrings ref = ref (((CommonStrings.getInstance ()) :> CommonStrings.commonStrings)) in ();
            ignore ((Obj.magic logUtil)#put ((!commonStrings)#eXCEPTION, (Obj.magic self), (!commonStrings)#rUN, e))
        end)
        end [@@warning "-7"]
    

    method processLoopSleep () : unit =
        begin
        ignore (runnableCanvas#processLoopSleep ())
        end [@@warning "-7"]

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        ();
        runnableCanvas <- demoCanvas
      end
    method jvmBinaryClassName () = "org.allbinary.game.displayable.canvas.RunnableCanvasSingleThreadStartRunnable"
  end [@@warning "-20"]
let () = java_register_constructor "RunnableCanvasSingleThreadStartRunnable" (fun arguments -> Obj.repr (new runnableCanvasSingleThreadStartRunnable (Obj.obj arguments)))


