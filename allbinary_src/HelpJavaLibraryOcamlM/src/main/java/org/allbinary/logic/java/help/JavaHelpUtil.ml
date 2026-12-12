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
(* package org.allbinary.logic.java.help *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.awt *)
(* import java.awt.event.ActionEvent *)
(* import java.io.File *)
(* import java.net.URI *)
(* import java.net.URL *)
(* import javax.help.CSH *)
(* import javax.help.HelpBroker *)
(* import javax.help.HelpSet *)
(* import javax.swing *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.string.CommonStrings *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "JavaHelpUtil.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "JavaHelpUtil.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class javaHelpUtil () =
  object (self)
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable point : Obj.t = Obj.repr 0
    method point : 'r. 'r = Obj.magic point
    method set_point : 'v. 'v -> unit = fun value' -> point <- Obj.repr value'
    val mutable dimension : Obj.t = Obj.repr 0
    method dimension : 'r. 'r = Obj.magic dimension
    method set_dimension : 'v. 'v -> unit = fun value' -> dimension <- Obj.repr value'
    val mutable contextSensitiveHelpActionEvent : Obj.t = Obj.repr 0
    method contextSensitiveHelpActionEvent : 'r. 'r = Obj.magic contextSensitiveHelpActionEvent
    method set_contextSensitiveHelpActionEvent : 'v. 'v -> unit = fun value' -> contextSensitiveHelpActionEvent <- Obj.repr value'
    val mutable commonStrings : CommonStrings.commonStrings = (Obj.magic 0)
    method commonStrings = commonStrings
    method set_commonStrings value' = commonStrings <- value'
    
    

    method getHelpSet_j1_String : 'return. string -> 'return = fun ((filePath : string)) ->
        begin
        (try
            let helpSetURI : java_uri ref = ref ((((new java_file (Obj.repr (filePath)))#toURI ()) :> java_uri)) in ();
            let helpSetURL : java_uri ref = ref ((((!helpSetURI)#toURL ()) :> java_uri)) in ();
            (Obj.magic ((self#getHelpSet_j1_URL (!helpSetURL))))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            ignore ((Obj.magic logUtil)#put (commonStrings#eXCEPTION, (Obj.magic (java_call_static "JavaHelpUtil.getInstance" (Obj.repr ()))), "set", e));
            (Obj.magic ((Obj.magic 0)))
        end)
        end
    

    method getHelpSet : 'return. java_uri -> 'return = fun ((url : java_uri)) ->
        begin
        (try
            (Obj.magic ((new HelpSet.helpSet ((Obj.magic 0), url))))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            ignore ((Obj.magic logUtil)#put (commonStrings#eXCEPTION, (Obj.magic (java_call_static "JavaHelpUtil.getInstance" (Obj.repr ()))), "set", e));
            (Obj.magic ((Obj.magic 0)))
        end)
        end

    method getHelpSet_j1_URL : 'return. java_uri -> 'return = fun ((url : java_uri)) ->
        begin
        (try
            (Obj.magic ((new HelpSet.helpSet ((Obj.magic 0), url))))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            ignore ((Obj.magic logUtil)#put (commonStrings#eXCEPTION, (Obj.magic (java_call_static "JavaHelpUtil.getInstance" (Obj.repr ()))), "set", e));
            (Obj.magic ((Obj.magic 0)))
        end)
        end
    

    method show : 'any1. 'any1 -> unit = fun (helpSet) ->
        let helpSet = Obj.repr helpSet in
        begin
        (try
            let helpBroker : Obj.t ref = ref ((Obj.repr ((Obj.magic helpSet)#createHelpBroker ()))) in ();
            ignore ((Obj.magic (!helpBroker))#setLocation ((Obj.magic point)));
            ignore ((Obj.magic (!helpBroker))#setSize ((Obj.magic dimension)));
            ignore ((new DisplayHelpFromSource.displayHelpFromSource ((Obj.magic !helpBroker)))#actionPerformed ((Obj.magic contextSensitiveHelpActionEvent)));
            ignore ((Obj.magic logUtil)#putF ("CSH Action", (Obj.magic (java_call_static "JavaHelpUtil.getInstance" (Obj.repr ()))), "show"))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            ignore ((Obj.magic logUtil)#put (commonStrings#eXCEPTION, (Obj.magic (java_call_static "JavaHelpUtil.getInstance" (Obj.repr ()))), "show", e))
        end)
        end [@@warning "-20"]

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        point <- (Obj.repr (new Point.point (0, 0)));
        dimension <- (Obj.repr (new Dimension.dimension (640, 480)));
        contextSensitiveHelpActionEvent <- (Obj.repr (new ActionEvent.actionEvent ((new JLabel.jLabel ()), (ActionEvent.get_aCTION_FIRST ()), (Obj.magic 0))));
        commonStrings <- ((CommonStrings.getInstance ()) :> CommonStrings.commonStrings);
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.java.help.JavaHelpUtil"
  end [@@warning "-20"]
let () = java_register_constructor "JavaHelpUtil" (fun arguments -> Obj.repr (new javaHelpUtil (Obj.obj arguments)))

let rec getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end

and main ((_args : string array)) : unit =
        begin
        (try
            let javaHelpUtil : Obj.t ref = ref ((Obj.repr (getInstance ()))) in ();
            ignore ((Obj.magic (!javaHelpUtil))#show (((Obj.magic (!javaHelpUtil))#getHelpSet_j1_String ("G:/mnt/bc/mydev/working/automation/InputAutomationJavaApplication/AllBinaryInputAutomationHelp/AllBinaryInputAutomation.hs"))))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            ()
        end)
        end
let () = java_register_static "JavaHelpUtil.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))
let () = java_register_static "JavaHelpUtil.main" (fun arguments -> Obj.repr (main (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new javaHelpUtil ())))


