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
(* package org.allbinary.gui.dialog *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.thread.ARunnable *)
(* import java.io.File *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import java.awt.EventQueue *)
(* import java.awt.Frame *)
(* import java.awt.event.ActionEvent *)
(* import java.awt.event.ActionListener *)
(* import javax.swing.JDialog *)
(* import javax.swing.JFileChooser *)
(* import javax.swing.JFrame *)
(* import javax.swing.WindowConstants *)

let jskip_fileJDialog : bool ref = ref false
class fileJDialog () =
  object (self)
    inherit JDialog.jDialog ()
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable finishedListenerInterface : FileJDialogListenerInterface.fileJDialogListenerInterface = (Obj.magic 0)
    method finishedListenerInterface = finishedListenerInterface
    method set_finishedListenerInterface value' = finishedListenerInterface <- value'
    val mutable jFileChooser1 : Obj.t = Obj.repr 0
    method jFileChooser1 : 'r. 'r = Obj.magic jFileChooser1
    method set_jFileChooser1 : 'v. 'v -> unit = fun value' -> jFileChooser1 <- Obj.repr value'
    
    
    

    method addFinishedListener : 'any1. 'any1 -> unit = fun (finishedListenerInterface_arg) ->
        let finishedListenerInterface_arg = Obj.repr finishedListenerInterface_arg in
        begin
        finishedListenerInterface <- (Obj.magic finishedListenerInterface_arg)
        end [@@warning "-7-20"]
    

    method initComponents () : unit =
        begin
        jFileChooser1 <- Obj.repr ((new JFileChooser.jFileChooser ()));
        ignore (self#setDefaultCloseOperation ((WindowConstants.get_dISPOSE_ON_CLOSE ())));
        ignore ((Obj.magic jFileChooser1)#addActionListener ((let outer_self = self in object (self)
            inherit ActionListener.actionListener () as super
            

            method actionPerformed : 'any1. 'any1 -> unit = fun (evt) ->
                let evt = Obj.repr evt in
                begin
                (outer_self#jFileChooser1ActionPerformed ((Obj.magic evt)))
                end [@@warning "-20"]
        end)));
        let layout : Obj.t ref = ref ((Obj.repr (new GroupLayout.groupLayout ((self#getContentPane ()))))) in ();
        ignore ((self#getContentPane ())#setLayout ((Obj.magic !layout)));
        ignore ((Obj.magic (!layout))#setHorizontalGroup ((((Obj.magic (!layout))#createParallelGroup ((GroupLayout.get_lEADING ())))#add ((GroupLayout.get_tRAILING ()), (((((Obj.magic (!layout))#createSequentialGroup ())#addContainerGap ((GroupLayout.get_dEFAULT_SIZE ()), 32767))#add ((Obj.magic jFileChooser1), (GroupLayout.get_pREFERRED_SIZE ()), (GroupLayout.get_dEFAULT_SIZE ()), (GroupLayout.get_pREFERRED_SIZE ())))#addContainerGap ())))));
        ignore ((Obj.magic (!layout))#setVerticalGroup ((((Obj.magic (!layout))#createParallelGroup ((GroupLayout.get_lEADING ())))#add ((((((Obj.magic (!layout))#createSequentialGroup ())#addContainerGap ())#add ((Obj.magic jFileChooser1), (GroupLayout.get_pREFERRED_SIZE ()), 357, (GroupLayout.get_pREFERRED_SIZE ())))#addContainerGap ((GroupLayout.get_dEFAULT_SIZE ()), 32767))))));
        ignore (self#pack ())
        end [@@warning "-7"]
    

    method jFileChooser1ActionPerformed : 'any1. 'any1 -> unit = fun (evt) ->
        let evt = Obj.repr evt in
        begin
        ignore ((Obj.magic logUtil)#putF (("Starting Action Command: " ^ java_string_of (Obj.repr (((Obj.magic evt)#getActionCommand ())))), (Obj.magic self), "ActionPerformed"));
        let files : java_file array ref = ref (((self#getJFileChooser1 ())#getSelectedFiles ())) in ();
        if ((Obj.repr ((Obj.magic evt)#getActionCommand ())) == (Obj.repr (self#getJFileChooser1 ())#cANCEL_SELECTION)) then begin
            ignore (self#setVisible (false))
        end;
        if ((Obj.repr ((Obj.magic evt)#getActionCommand ())) == (Obj.repr (self#getJFileChooser1 ())#aPPROVE_SELECTION)) then begin
            if (((Obj.repr (!files)) != (Obj.repr ((Obj.magic 0)))) && ((Array.length (!files)) > 0)) then begin
                ignore (finishedListenerInterface#onFiles (!files))
            end
        end
        end [@@warning "-7-20"]
    

    method getJFileChooser1 : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic jFileChooser1)))
        end [@@warning "-7"]
    

    method setJFileChooser1 : 'any1. 'any1 -> unit = fun (jFileChooser1_arg) ->
        let jFileChooser1_arg = Obj.repr jFileChooser1_arg in
        begin
        jFileChooser1 <- Obj.repr ((Obj.magic jFileChooser1_arg))
        end [@@warning "-7-20"]

    initializer
      begin
        let jskip = !jskip_fileJDialog in jskip_fileJDialog := false;
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        finishedListenerInterface <- ((Obj.magic 0) :> FileJDialogListenerInterface.fileJDialogListenerInterface);
        jFileChooser1 <- (Obj.repr (Obj.magic 0));
        ();
        if not jskip then begin ();
        (* super(...) is the inherit clause *) ();
        (self#initComponents ());
        ignore ((self#getJFileChooser1 ())#setMultiSelectionEnabled (true))
        end
      end
  end [@@warning "-20"]
(* Java overloaded constructors: an OCaml class has one constructor *)
let jinit_fileJDialog_2 (jself : Obj.t) (parent, (modal : bool)) : unit =
  let self : fileJDialog = Obj.magic jself in
        (* super(...) is the inherit clause *) ();
        (self#initComponents ());
        ignore ((self#getJFileChooser1 ())#setMultiSelectionEnabled (true));
  ignore self [@@warning "-26-27-32"]
let () = java_register_constructor "FileJDialog" (fun arguments -> Obj.repr (new fileJDialog (Obj.obj arguments)))
let new_fileJDialog_2 jarguments =
  let self = new fileJDialog () in
  jinit_fileJDialog_2 (Obj.repr self) jarguments;
  self
let () = java_register_constructor "FileJDialog:2" (fun arguments -> Obj.repr (new_fileJDialog_2 (Obj.obj arguments)))

let main ((_args : string array)) : unit =
        begin
        ignore (EventQueue.invokeLater ((object (self)
            inherit ARunnable.aRunnable () as super
            

            method run () : unit =
                begin
                ignore ((new_fileJDialog_2 ((new JFrame.jFrame ()), true))#setVisible (true))
                end
        end)))
        end
let () = java_register_static "FileJDialog.main" (fun arguments -> Obj.repr (main (Obj.obj arguments)))


