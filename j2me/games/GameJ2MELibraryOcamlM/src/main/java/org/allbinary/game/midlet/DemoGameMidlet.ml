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
(* package org.allbinary.game.midlet *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface *)
(* import org.allbinary.game.layer.AllBinaryGameLayerManager *)
(* import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas *)
(* import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory *)
(* import org.allbinary.logic.StdUtil *)
(* import org.allbinary.logic.system.security.licensing.ClientInformationFactory *)
(* import org.allbinary.thread.PrimaryThreadPool *)
(* import org.allbinary.game.displayable.canvas.NullGameCanvasRunnable *)
(* import org.allbinary.util.ABHashtable *)

class demoGameMidlet ((clientInformationFactory : ClientInformationFactory.clientInformationFactory)) =
  object (self)
    inherit GameMidlet.gameMidlet (clientInformationFactory)
    
    

    method isContinue () : bool =
        try
        begin
        let hashtable : Obj.t ref = ref ((Obj.repr (self#getStartStateHashtable ()))) in ();
        if (((Obj.repr ((Obj.magic !hashtable))) != (Obj.repr ((Obj.magic 0)))) && (((Obj.magic (!hashtable))#size ()) > 0)) then begin
            raise (Java_return (Obj.repr (true)))
        end else begin
            raise (Java_return (Obj.repr (false)))
        end
        end
        with Java_return value -> Obj.obj value [@@warning "-7"]
    

    method getHighestLevel () : int =
        begin
        1
        end [@@warning "-7"]
    

    method createDemoGameCanvasRunnableInterface : 'return. unit -> 'return = fun () ->
        begin
        ignore ((self#logUtil)#putF ((self#commonStrings)#nOT_IMPLEMENTED, (Obj.magic self), (self#commonStrings)#cREATE));
        (Obj.magic ((NullGameCanvasRunnable.get_nULL_GAME_CANVAS_RUNNABLE ())))
        end [@@warning "-7"]
    

    method createGameCanvasRunnable : 'any1 'return. 'any1 -> 'return = fun (_allBinaryGameLayerManager) ->
        begin
        raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr ((self#commonStrings)#nOT_IMPLEMENTED)))
        end [@@warning "-7-20"]
    

    method createGameCanvasRunnableInterface : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((self#createGameCanvasRunnable ((self#createGameLayerManager ())))))
        end [@@warning "-7"]
    

    method demoSetup () : unit =
        begin
        ()
        end [@@warning "-7"]
    

    method postDemoSetup () : unit =
        begin
        ()
        end [@@warning "-7"]
    

    method setDemo () : unit =
        begin
        ignore ((self#logUtil)#putF ((self#commonStrings)#sTART, (Obj.magic self), "setDemo"));
        let progressCanvas : ProgressCanvas.progressCanvas ref = ref (((Obj.magic (java_call_static "ProgressCanvasFactory.getInstance" (Obj.repr ()))) :> ProgressCanvas.progressCanvas)) in ();
        ignore ((!progressCanvas)#start ());
        ignore ((PrimaryThreadPool.getInstance ())#runTask ((Obj.obj (java_new "DemoRunnable" (Obj.repr ((Obj.magic self)))))))
        end [@@warning "-7"]
    

    method createGame () : unit =
        begin
        let cREATE_GAME : string ref = ref ("createGame") in ();
        ignore ((self#logUtil)#putF ((self#commonStrings)#sTART, (Obj.magic self), !cREATE_GAME));
        let progressCanvas : ProgressCanvas.progressCanvas ref = ref (((Obj.magic (java_call_static "ProgressCanvasFactory.getInstance" (Obj.repr ()))) :> ProgressCanvas.progressCanvas)) in ();
        ignore ((!progressCanvas)#start ());
        let hashtable : Obj.t ref = ref ((Obj.repr (self#getStartStateHashtable ()))) in ();
        ignore (self#setStartStateHashtable ((Obj.magic (java_call_static "StdUtil.getInstance" (Obj.repr ())))#nULL_TABLE));
        ignore ((PrimaryThreadPool.getInstance ())#runTask ((Obj.obj (java_new "CreateGameRunnable" (Obj.repr ((Obj.magic self), (Obj.magic !hashtable)))))));
        ignore ((self#logUtil)#putF ((self#commonStrings)#eND, (Obj.magic self), !cREATE_GAME))
        end [@@warning "-7"]
    

    method isReady () : bool =
        begin
        true
        end [@@warning "-7"]

    initializer
      begin
        ();
        (* super(...) is the inherit clause *) ()
      end
    method jvmBinaryClassName () = "org.allbinary.game.midlet.DemoGameMidlet"
  end
let () = java_register_constructor "DemoGameMidlet" (fun arguments -> Obj.repr (new demoGameMidlet (Obj.obj arguments)))


