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
(* package org.allbinary.graphics.displayable.screen *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import android.content.Context *)
(* import javax.microedition.lcdui.Canvas *)
(* import javax.microedition.lcdui.Command *)
(* import javax.microedition.lcdui.CommandListener *)
(* import android.content.Intent *)
(* import org.allbinary.TsUtil *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.string.CommonStrings *)
(* import org.allbinary.util.BasicArrayList *)
(* import org.allbinary.util.BasicArrayListD *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "WebCommandProcessor.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "WebCommandProcessor.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class webCommandProcessor () =
  object (self)
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable aboutCommandProcessor : AboutCommandProcessor.aboutCommandProcessor = (Obj.magic 0)
    method aboutCommandProcessor = aboutCommandProcessor
    method set_aboutCommandProcessor value' = aboutCommandProcessor <- value'
    val mutable wEB_VIEW_ACTIVITY : string = ""
    method wEB_VIEW_ACTIVITY = wEB_VIEW_ACTIVITY
    method set_wEB_VIEW_ACTIVITY value' = wEB_VIEW_ACTIVITY <- value'
    val mutable list : BasicArrayList.basicArrayList = (Obj.magic 0)
    method list = list
    method set_list value' = list <- value'
    

    method process : 'any1 'any2 'any3. 'any1 * 'any2 * 'any3 -> unit = fun (_midletCommandListener, _command, _canvas) ->
        begin
        (try
            let context : Obj.t ref = ref ((Obj.repr (Obj.magic (aboutCommandProcessor#getContext ())))) in ();
            let intent : Obj.t ref = ref ((Obj.repr (new Intent.intent ((Obj.magic !context), (((Obj.magic (Allbinary_java_null.java_non_null "TsUtil.getInstance" (java_call_static "TsUtil.getInstance" (Obj.repr ()))))#getClassClassLoader ((Obj.magic self)))#loadClass (wEB_VIEW_ACTIVITY)))))) in ();
            ignore ((Obj.magic (!intent))#putExtra (aboutCommandProcessor#uRL, (Obj.magic (list#removeAt (0)))));
            ignore ((Obj.magic (!intent))#setFlags ((Intent.get_fLAG_ACTIVITY_NEW_TASK ())));
            ignore ((Obj.magic (!context))#startActivity ((Obj.magic !intent)))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            let commonStrings : CommonStrings.commonStrings ref = ref (((CommonStrings.getInstance ()) :> CommonStrings.commonStrings)) in ();
            ignore ((Obj.magic logUtil)#put ((!commonStrings)#eXCEPTION, (Obj.magic self), "process", e))
        end)
        end [@@warning "-20"]

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        aboutCommandProcessor <- ((AboutCommandProcessor.getInstance ()) :> AboutCommandProcessor.aboutCommandProcessor);
        wEB_VIEW_ACTIVITY <- "org.allbinary.android.activity.WebViewActivity";
        list <- ((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList);
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.graphics.displayable.screen.WebCommandProcessor"
  end [@@warning "-20"]
let () = java_register_constructor "WebCommandProcessor" (fun arguments -> Obj.repr (new webCommandProcessor (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "WebCommandProcessor.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new webCommandProcessor ())))


