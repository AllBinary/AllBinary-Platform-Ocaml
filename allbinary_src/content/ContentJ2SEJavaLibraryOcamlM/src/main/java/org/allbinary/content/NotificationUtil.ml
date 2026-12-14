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
(* package org.allbinary.content *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import javax.microedition.lcdui.Command *)
(* import org.allbinary.data.resource.ResourceUtil *)
(* import org.allbinary.TsUtil *)

let sINGLETON_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_sINGLETON : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !sINGLETON_cell with Lazy.Undefined -> java_null)
let set_sINGLETON value' = sINGLETON_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "NotificationUtil.get_sINGLETON" (fun _ -> Obj.repr (get_sINGLETON ()))
let () = java_register_static "NotificationUtil.set_sINGLETON" (fun value' -> set_sINGLETON value'; Obj.repr ())
class notificationUtil () =
  object
    val mutable notificationManager : NotificationManager.notificationManager = (Obj.magic 0)
    method notificationManager = notificationManager
    method set_notificationManager value' = notificationManager <- value'
    

    method notify : 'any1. 'any1 * string * string -> unit = fun (command, (resource : string), (message : string)) ->
        let command = Obj.repr command in
        begin
        let context : Context.context ref = ref ((((Obj.magic (Allbinary_java_null.java_non_null "ResourceUtil.getInstance" (java_call_static "ResourceUtil.getInstance" (Obj.repr ()))))#getContext ()) :> Context.context)) in ();
        let intent : Intent.intent ref = ref ((((Obj.magic (Allbinary_java_null.java_non_null "CommandUriAction.getInstance" (java_call_static "CommandUriAction.getInstance" (Obj.repr ()))))#getIntent ((Obj.magic command))) :> Intent.intent)) in ();
        let integer : int ref = ref (((Obj.magic (Allbinary_java_null.java_non_null "ResourceUtil.getInstance" (java_call_static "ResourceUtil.getInstance" (Obj.repr ()))))#getResourceId (resource))) in ();
        let notification : Notification.notification ref = ref (((new Notification.notification ((!integer), message, (Float.to_int (Unix.gettimeofday () *. 1000.0)))) :> Notification.notification)) in ();
        let pendingIntent : PendingIntent.pendingIntent ref = ref (((PendingIntent.getActivity (!context, 0, !intent, 0)) :> PendingIntent.pendingIntent)) in ();
        ignore ((!notification)#setLatestEventInfo (!context, ((Obj.magic command)#getLabel ()), message, !pendingIntent));
        ignore (notificationManager#notify (((Obj.magic (Allbinary_java_null.java_non_null "TsUtil.getInstance" (java_call_static "TsUtil.getInstance" (Obj.repr ()))))#hashCode ((Obj.magic command))), !notification))
        end [@@warning "-20"]

    initializer
      begin
        notificationManager <- ((Obj.magic (((Obj.magic (Allbinary_java_null.java_non_null "ResourceUtil.getInstance" (java_call_static "ResourceUtil.getInstance" (Obj.repr ()))))#getContext ())#getSystemService ((Context.get_nOTIFICATION_SERVICE ())))) :> NotificationManager.notificationManager);
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.content.NotificationUtil"
  end
let () = java_register_constructor "NotificationUtil" (fun arguments -> Obj.repr (new notificationUtil (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_sINGLETON ()))))
        end
let () = java_register_static "NotificationUtil.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = sINGLETON_cell := lazy (Obj.repr ((new notificationUtil ())))


