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
(* package org.allbinary.game.displayable *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import javax.microedition.lcdui.Canvas *)
(* import org.allbinary.game.configuration.feature.Features *)
(* import org.allbinary.graphics.displayable.DisplayInfoSingleton *)
(* import org.allbinary.graphics.opengles.OpenGLFeatureFactory *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.string.CommonStrings *)
(* import org.allbinary.thread.NullRunnable *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "RepaintBehavior.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "RepaintBehavior.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class repaintBehavior () =
  object
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable nAME : string = ""
    method nAME = nAME
    method set_nAME value' = nAME <- value'
    

    method repaint : 'any1. 'any1 -> unit = fun (_canvas) ->
        begin
        ()
        end [@@warning "-20"]
    

    method onChangeRepaint : 'any1. 'any1 -> unit = fun (canvas) ->
        let canvas = Obj.repr canvas in
        begin
        let features : Features.features ref = ref (((Features.getInstance ()) :> Features.features)) in ();
        let openGLFeatureFactory : OpenGLFeatureFactory.openGLFeatureFactory ref = ref (((OpenGLFeatureFactory.getInstance ()) :> OpenGLFeatureFactory.openGLFeatureFactory)) in ();
        if ((!features)#isFeature ((!openGLFeatureFactory)#oPENGL)) then begin
            ignore ((DisplayInfoSingleton.getInstance ())#process ())
        end else begin
            let thread : java_thread ref = ref (((Obj.obj (java_new "Thread" (Obj.repr ((new RepaintRunnable.repaintRunnable ((Obj.magic canvas))), nAME)))) :> java_thread)) in ();
            ignore ((!thread)#start ())
        end
        end [@@warning "-20"]

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        nAME <- "RepaintBehavior";
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.game.displayable.RepaintBehavior"
  end [@@warning "-20"]
let () = java_register_constructor "RepaintBehavior" (fun arguments -> Obj.repr (new repaintBehavior (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "RepaintBehavior.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new repaintBehavior ())))


