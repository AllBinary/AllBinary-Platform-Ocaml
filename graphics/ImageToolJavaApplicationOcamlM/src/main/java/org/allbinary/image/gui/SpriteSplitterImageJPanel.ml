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
(* package org.allbinary.image.gui *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.awt *)
(* import java.awt.image.BufferedImage *)
(* import java.awt.image.RenderedImage *)
(* import java.io.File *)
(* import java.io.IOException *)
(* import javax.imageio.ImageIO *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.string.StringMaker *)
(* import org.allbinary.logic.string.StringUtil *)
(* import org.allbinary.media.image.ImageProcessedVisitor *)
(* import org.allbinary.media.image.ImageProcessorInput *)
(* import org.allbinary.media.image.ImageStrings *)
(* import org.allbinary.media.image.SpriteSplitterUtil *)
(* import org.allbinary.string.CommonPhoneStrings *)
(* import org.allbinary.string.CommonSeps *)
(* import org.allbinary.string.CommonStrings *)
(* import java.awt.event.ActionEvent *)
(* import java.awt.event.ActionListener *)
(* import javax.swing.DefaultComboBoxModel *)
(* import javax.swing.GroupLayout *)
(* import javax.swing.JButton *)
(* import javax.swing.JCheckBox *)
(* import javax.swing.JComboBox *)
(* import javax.swing.JLabel *)
(* import javax.swing.JPanel *)
(* import javax.swing.JTextField *)
(* import javax.swing.LayoutStyle *)

class spriteSplitterImageJPanel ((imageProcessorInput_arg : ImageProcessorInput.imageProcessorInput)) =
  object (self)
    inherit JPanel.jPanel ()
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable commonStrings : CommonStrings.commonStrings = (Obj.magic 0)
    method commonStrings = commonStrings
    method set_commonStrings value' = commonStrings <- value'
    val mutable commonSeps : CommonSeps.commonSeps = (Obj.magic 0)
    method commonSeps = commonSeps
    method set_commonSeps value' = commonSeps <- value'
    val mutable imageStrings : ImageStrings.imageStrings = (Obj.magic 0)
    method imageStrings = imageStrings
    method set_imageStrings value' = imageStrings <- value'
    val mutable imageProcessorInput : ImageProcessorInput.imageProcessorInput = (Obj.magic 0)
    method imageProcessorInput = imageProcessorInput
    method set_imageProcessorInput value' = imageProcessorInput <- value'
    val mutable result : Obj.t = Obj.repr 0
    method result : 'r. 'r = Obj.magic result
    method set_result : 'v. 'v -> unit = fun value' -> result <- Obj.repr value'
    val mutable generateJButton : Obj.t = Obj.repr 0
    method generateJButton : 'r. 'r = Obj.magic generateJButton
    method set_generateJButton : 'v. 'v -> unit = fun value' -> generateJButton <- Obj.repr value'
    val mutable heightReductionTextField : Obj.t = Obj.repr 0
    method heightReductionTextField : 'r. 'r = Obj.magic heightReductionTextField
    method set_heightReductionTextField : 'v. 'v -> unit = fun value' -> heightReductionTextField <- Obj.repr value'
    val mutable increaseHeightTextField : Obj.t = Obj.repr 0
    method increaseHeightTextField : 'r. 'r = Obj.magic increaseHeightTextField
    method set_increaseHeightTextField : 'v. 'v -> unit = fun value' -> increaseHeightTextField <- Obj.repr value'
    val mutable increaseWidthTextField : Obj.t = Obj.repr 0
    method increaseWidthTextField : 'r. 'r = Obj.magic increaseWidthTextField
    method set_increaseWidthTextField : 'v. 'v -> unit = fun value' -> increaseWidthTextField <- Obj.repr value'
    val mutable jLabel1 : Obj.t = Obj.repr 0
    method jLabel1 : 'r. 'r = Obj.magic jLabel1
    method set_jLabel1 : 'v. 'v -> unit = fun value' -> jLabel1 <- Obj.repr value'
    val mutable jLabel2 : Obj.t = Obj.repr 0
    method jLabel2 : 'r. 'r = Obj.magic jLabel2
    method set_jLabel2 : 'v. 'v -> unit = fun value' -> jLabel2 <- Obj.repr value'
    val mutable jLabel3 : Obj.t = Obj.repr 0
    method jLabel3 : 'r. 'r = Obj.magic jLabel3
    method set_jLabel3 : 'v. 'v -> unit = fun value' -> jLabel3 <- Obj.repr value'
    val mutable jLabel4 : Obj.t = Obj.repr 0
    method jLabel4 : 'r. 'r = Obj.magic jLabel4
    method set_jLabel4 : 'v. 'v -> unit = fun value' -> jLabel4 <- Obj.repr value'
    val mutable jLabel5 : Obj.t = Obj.repr 0
    method jLabel5 : 'r. 'r = Obj.magic jLabel5
    method set_jLabel5 : 'v. 'v -> unit = fun value' -> jLabel5 <- Obj.repr value'
    val mutable jLabel6 : Obj.t = Obj.repr 0
    method jLabel6 : 'r. 'r = Obj.magic jLabel6
    method set_jLabel6 : 'v. 'v -> unit = fun value' -> jLabel6 <- Obj.repr value'
    val mutable jLabel7 : Obj.t = Obj.repr 0
    method jLabel7 : 'r. 'r = Obj.magic jLabel7
    method set_jLabel7 : 'v. 'v -> unit = fun value' -> jLabel7 <- Obj.repr value'
    val mutable jLabel8 : Obj.t = Obj.repr 0
    method jLabel8 : 'r. 'r = Obj.magic jLabel8
    method set_jLabel8 : 'v. 'v -> unit = fun value' -> jLabel8 <- Obj.repr value'
    val mutable jPanel1 : Obj.t = Obj.repr 0
    method jPanel1 : 'r. 'r = Obj.magic jPanel1
    method set_jPanel1 : 'v. 'v -> unit = fun value' -> jPanel1 <- Obj.repr value'
    val mutable jPanel2 : Obj.t = Obj.repr 0
    method jPanel2 : 'r. 'r = Obj.magic jPanel2
    method set_jPanel2 : 'v. 'v -> unit = fun value' -> jPanel2 <- Obj.repr value'
    val mutable spriteTypeJComboBox : Obj.t = Obj.repr 0
    method spriteTypeJComboBox : 'r. 'r = Obj.magic spriteTypeJComboBox
    method set_spriteTypeJComboBox : 'v. 'v -> unit = fun value' -> spriteTypeJComboBox <- Obj.repr value'
    val mutable totalAnimationsJComboBox : Obj.t = Obj.repr 0
    method totalAnimationsJComboBox : 'r. 'r = Obj.magic totalAnimationsJComboBox
    method set_totalAnimationsJComboBox : 'v. 'v -> unit = fun value' -> totalAnimationsJComboBox <- Obj.repr value'
    val mutable totalFramesJComboBox : Obj.t = Obj.repr 0
    method totalFramesJComboBox : 'r. 'r = Obj.magic totalFramesJComboBox
    method set_totalFramesJComboBox : 'v. 'v -> unit = fun value' -> totalFramesJComboBox <- Obj.repr value'
    val mutable widthReductionTextField : Obj.t = Obj.repr 0
    method widthReductionTextField : 'r. 'r = Obj.magic widthReductionTextField
    method set_widthReductionTextField : 'v. 'v -> unit = fun value' -> widthReductionTextField <- Obj.repr value'
    val mutable writeOverOriginalJCheckBox : Obj.t = Obj.repr 0
    method writeOverOriginalJCheckBox : 'r. 'r = Obj.magic writeOverOriginalJCheckBox
    method set_writeOverOriginalJCheckBox : 'v. 'v -> unit = fun value' -> writeOverOriginalJCheckBox <- Obj.repr value'
    
    

    method process () : unit =
        begin
        ignore ((let outer_self = self in object (self)
            (* late bound Thread *)
            

            method run () : unit =
                begin
                let logUtil_arg : Obj.t ref = ref ((Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))))) in ();
                (try
                    let spriteSplitterUtil : SpriteSplitterUtil.spriteSplitterUtil ref = ref (((SpriteSplitterUtil.getInstance ()) :> SpriteSplitterUtil.spriteSplitterUtil)) in ();
                    let spriteType : string ref = ref ((Obj.magic ((Obj.magic spriteTypeJComboBox)#getSelectedItem ()))) in ();
                    let totalFrames : int ref = ref ((int_of_string (Stdlib.String.trim ((Obj.magic ((Obj.magic totalFramesJComboBox)#getSelectedItem ())))))) in ();
                    let totalAnimations : int ref = ref ((int_of_string (Stdlib.String.trim ((Obj.magic ((Obj.magic totalAnimationsJComboBox)#getSelectedItem ())))))) in ();
                    let widthReduction : int ref = ref ((((Obj.magic widthReductionTextField)#getText ()))) in ();
                    let heightReduction : int ref = ref ((((Obj.magic heightReductionTextField)#getText ()))) in ();
                    let increaseWidth : int ref = ref ((((Obj.magic increaseWidthTextField)#getText ()))) in ();
                    let increaseHeight : int ref = ref ((((Obj.magic increaseHeightTextField)#getText ()))) in ();
                    ignore ((!spriteSplitterUtil)#process ((outer_self#getImageProcessorInput ()), !totalFrames, !totalAnimations, !widthReduction, !heightReduction, !increaseWidth, !increaseHeight, !spriteType, (Obj.magic outer_self)))
                with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
                    ignore ((Obj.magic (!logUtil_arg))#put (commonStrings#eXCEPTION, (Obj.magic self), commonStrings#rUN, e))
                end)
                end
        end)#start ())
        end [@@warning "-7"]
    

    method initComponents () : unit =
        begin
        writeOverOriginalJCheckBox <- Obj.repr ((new JCheckBox.jCheckBox ()));
        widthReductionTextField <- Obj.repr ((new JTextField.jTextField ()));
        jLabel5 <- Obj.repr ((new JLabel.jLabel ()));
        jPanel1 <- Obj.repr ((object (self)
            inherit JPanel.jPanel () as super
            

            method paint : 'any1. 'any1 -> unit = fun (graphics) ->
                let graphics = Obj.repr graphics in
                begin
                if ((Obj.repr ((Obj.magic result))) != (Obj.repr ((Obj.magic 0)))) then begin
                    ignore ((Obj.magic graphics)#drawImage ((Obj.magic result), 0, 0, ((Obj.magic result)#getWidth ((Obj.magic 0))), ((Obj.magic result)#getHeight ((Obj.magic 0))), (Obj.magic 0)))
                end
                end [@@warning "-20"]
        end));
        jLabel4 <- Obj.repr ((new JLabel.jLabel ()));
        jLabel6 <- Obj.repr ((new JLabel.jLabel ()));
        heightReductionTextField <- Obj.repr ((new JTextField.jTextField ()));
        generateJButton <- Obj.repr ((new JButton.jButton ()));
        jPanel2 <- Obj.repr ((new JPanel.jPanel ()));
        jLabel1 <- Obj.repr ((new JLabel.jLabel ()));
        totalFramesJComboBox <- Obj.repr ((new JComboBox.jComboBox ()));
        let size : int ref = ref (70) in ();
        let animationStringArray2 : string array ref = ref ((Array.make ((!size - 1)) (Obj.magic 0))) in ();
        for index = 1 to !size - 1 do
            !animationStringArray2.((index - 1)) <- (string_of_int (index))
        done;
        ignore ((Obj.magic totalFramesJComboBox)#setModel ((new DefaultComboBoxModel.defaultComboBoxModel (!animationStringArray2))));
        jLabel2 <- Obj.repr ((new JLabel.jLabel ()));
        totalAnimationsJComboBox <- Obj.repr ((new JComboBox.jComboBox ()));
        let animationStringArray : string array ref = ref ((Array.make ((!size - 1)) (Obj.magic 0))) in ();
        for index = 1 to !size - 1 do
            !animationStringArray.((index - 1)) <- (string_of_int (index))
        done;
        ignore ((Obj.magic totalAnimationsJComboBox)#setModel ((new DefaultComboBoxModel.defaultComboBoxModel (!animationStringArray))));
        jLabel3 <- Obj.repr ((new JLabel.jLabel ()));
        spriteTypeJComboBox <- Obj.repr ((new JComboBox.jComboBox ()));
        ignore ((Obj.magic spriteTypeJComboBox)#setModel ((new DefaultComboBoxModel.defaultComboBoxModel ([| (SpriteSplitterUtil.getInstance ())#dIRECTIONAL_ANIMATIONS; (SpriteSplitterUtil.getInstance ())#hORIZONTAL_ANIMATIONS; (SpriteSplitterUtil.getInstance ())#hORIZONTAL_SPRITE |]))));
        jLabel7 <- Obj.repr ((new JLabel.jLabel ()));
        increaseWidthTextField <- Obj.repr ((new JTextField.jTextField ()));
        jLabel8 <- Obj.repr ((new JLabel.jLabel ()));
        increaseHeightTextField <- Obj.repr ((new JTextField.jTextField ()));
        ignore ((Obj.magic writeOverOriginalJCheckBox)#setText ("Write Over Original"));
        ignore ((Obj.magic writeOverOriginalJCheckBox)#addActionListener ((let outer_self = self in object (self)
            inherit ActionListener.actionListener () as super
            

            method actionPerformed : 'any1. 'any1 -> unit = fun (evt) ->
                let evt = Obj.repr evt in
                begin
                (outer_self#writeOverOriginalJCheckBoxActionPerformed ((Obj.magic evt)))
                end [@@warning "-20"]
        end)));
        ignore ((Obj.magic widthReductionTextField)#setText ((CommonPhoneStrings.getInstance ())#zERO));
        ignore ((Obj.magic widthReductionTextField)#addActionListener ((let outer_self = self in object (self)
            inherit ActionListener.actionListener () as super
            

            method actionPerformed : 'any1. 'any1 -> unit = fun (evt) ->
                let evt = Obj.repr evt in
                begin
                (outer_self#widthReductionTextFieldActionPerformed ((Obj.magic evt)))
                end [@@warning "-20"]
        end)));
        ignore ((Obj.magic jLabel5)#setText ("Less Width:"));
        ignore ((Obj.magic jLabel4)#setText ("Results:"));
        let jPanel1Layout : Obj.t ref = ref ((Obj.repr (new GroupLayout.groupLayout ((Obj.magic jPanel1))))) in ();
        ignore ((Obj.magic jPanel1)#setLayout ((Obj.magic !jPanel1Layout)));
        ignore ((Obj.magic (!jPanel1Layout))#setHorizontalGroup ((((Obj.magic (!jPanel1Layout))#createParallelGroup ((GroupLayout.get_alignment ())#lEADING))#addGroup (((((Obj.magic (!jPanel1Layout))#createSequentialGroup ())#addComponent ((Obj.magic jLabel4)))#addGap (0, 0, 32767))))));
        ignore ((Obj.magic (!jPanel1Layout))#setVerticalGroup ((((Obj.magic (!jPanel1Layout))#createParallelGroup ((GroupLayout.get_alignment ())#lEADING))#addGroup (((((Obj.magic (!jPanel1Layout))#createSequentialGroup ())#addComponent ((Obj.magic jLabel4)))#addGap (0, 184, 32767))))));
        ignore ((Obj.magic jLabel6)#setText ("Less Height:"));
        ignore ((Obj.magic heightReductionTextField)#setText ((CommonPhoneStrings.getInstance ())#zERO));
        ignore ((Obj.magic generateJButton)#setText ("Generate"));
        ignore ((Obj.magic generateJButton)#addActionListener ((let outer_self = self in object (self)
            inherit ActionListener.actionListener () as super
            

            method actionPerformed : 'any1. 'any1 -> unit = fun (evt) ->
                let evt = Obj.repr evt in
                begin
                (outer_self#generateJButtonActionPerformed ((Obj.magic evt)))
                end [@@warning "-20"]
        end)));
        ignore ((Obj.magic jLabel1)#setText ("Row Total:"));
        ignore ((Obj.magic totalFramesJComboBox)#setSelectedIndex (1));
        ignore ((Obj.magic totalFramesJComboBox)#addActionListener ((let outer_self = self in object (self)
            inherit ActionListener.actionListener () as super
            

            method actionPerformed : 'any1. 'any1 -> unit = fun (evt) ->
                let evt = Obj.repr evt in
                begin
                (outer_self#totalFramesJComboBoxActionPerformed ((Obj.magic evt)))
                end [@@warning "-20"]
        end)));
        ignore ((Obj.magic jLabel2)#setText ("Column Total :"));
        ignore ((Obj.magic totalAnimationsJComboBox)#setSelectedIndex (3));
        ignore ((Obj.magic totalAnimationsJComboBox)#addActionListener ((let outer_self = self in object (self)
            inherit ActionListener.actionListener () as super
            

            method actionPerformed : 'any1. 'any1 -> unit = fun (evt) ->
                let evt = Obj.repr evt in
                begin
                (outer_self#totalAnimationsJComboBoxActionPerformed ((Obj.magic evt)))
                end [@@warning "-20"]
        end)));
        ignore ((Obj.magic jLabel3)#setText ("Type:"));
        ignore ((Obj.magic spriteTypeJComboBox)#addActionListener ((let outer_self = self in object (self)
            inherit ActionListener.actionListener () as super
            

            method actionPerformed : 'any1. 'any1 -> unit = fun (evt) ->
                let evt = Obj.repr evt in
                begin
                (outer_self#spriteTypeJComboBoxActionPerformed ((Obj.magic evt)))
                end [@@warning "-20"]
        end)));
        let jPanel2Layout : Obj.t ref = ref ((Obj.repr (new GroupLayout.groupLayout ((Obj.magic jPanel2))))) in ();
        ignore ((Obj.magic jPanel2)#setLayout ((Obj.magic !jPanel2Layout)));
        ignore ((Obj.magic (!jPanel2Layout))#setHorizontalGroup ((((Obj.magic (!jPanel2Layout))#createParallelGroup ((GroupLayout.get_alignment ())#lEADING))#addGroup ((GroupLayout.get_alignment ())#tRAILING, (((((((((((((((Obj.magic (!jPanel2Layout))#createSequentialGroup ())#addContainerGap ())#addComponent ((Obj.magic jLabel1)))#addPreferredGap ((LayoutStyle.get_componentPlacement ())#rELATED))#addComponent ((Obj.magic totalFramesJComboBox), (GroupLayout.get_pREFERRED_SIZE ()), 48, (GroupLayout.get_pREFERRED_SIZE ())))#addPreferredGap ((LayoutStyle.get_componentPlacement ())#rELATED))#addComponent ((Obj.magic jLabel2)))#addPreferredGap ((LayoutStyle.get_componentPlacement ())#rELATED))#addComponent ((Obj.magic totalAnimationsJComboBox), (GroupLayout.get_pREFERRED_SIZE ()), 39, (GroupLayout.get_pREFERRED_SIZE ())))#addPreferredGap ((LayoutStyle.get_componentPlacement ())#rELATED))#addComponent ((Obj.magic jLabel3)))#addPreferredGap ((LayoutStyle.get_componentPlacement ())#rELATED))#addComponent ((Obj.magic spriteTypeJComboBox), (GroupLayout.get_pREFERRED_SIZE ()), 172, (GroupLayout.get_pREFERRED_SIZE ())))#addContainerGap ((GroupLayout.get_dEFAULT_SIZE ()), 32767))))));
        ignore ((Obj.magic (!jPanel2Layout))#setVerticalGroup ((((Obj.magic (!jPanel2Layout))#createParallelGroup ((GroupLayout.get_alignment ())#lEADING))#addGroup (((((Obj.magic (!jPanel2Layout))#createSequentialGroup ())#addContainerGap ((GroupLayout.get_dEFAULT_SIZE ()), 32767))#addGroup (((((((((Obj.magic (!jPanel2Layout))#createParallelGroup ((GroupLayout.get_alignment ())#bASELINE))#addComponent ((Obj.magic jLabel1)))#addComponent ((Obj.magic totalFramesJComboBox), (GroupLayout.get_pREFERRED_SIZE ()), (GroupLayout.get_dEFAULT_SIZE ()), (GroupLayout.get_pREFERRED_SIZE ())))#addComponent ((Obj.magic jLabel2)))#addComponent ((Obj.magic totalAnimationsJComboBox), (GroupLayout.get_pREFERRED_SIZE ()), (GroupLayout.get_dEFAULT_SIZE ()), (GroupLayout.get_pREFERRED_SIZE ())))#addComponent ((Obj.magic jLabel3)))#addComponent ((Obj.magic spriteTypeJComboBox), (GroupLayout.get_pREFERRED_SIZE ()), (GroupLayout.get_dEFAULT_SIZE ()), (GroupLayout.get_pREFERRED_SIZE ())))))))));
        ignore ((Obj.magic jLabel7)#setText ("More Width:"));
        ignore ((Obj.magic increaseWidthTextField)#setText ((CommonPhoneStrings.getInstance ())#zERO));
        ignore ((Obj.magic increaseWidthTextField)#addActionListener ((let outer_self = self in object (self)
            inherit ActionListener.actionListener () as super
            

            method actionPerformed : 'any1. 'any1 -> unit = fun (evt) ->
                let evt = Obj.repr evt in
                begin
                (outer_self#increaseWidthTextFieldActionPerformed ((Obj.magic evt)))
                end [@@warning "-20"]
        end)));
        ignore ((Obj.magic jLabel8)#setText ("More Height:"));
        ignore ((Obj.magic increaseHeightTextField)#setText ((CommonPhoneStrings.getInstance ())#zERO));
        let layout : Obj.t ref = ref ((Obj.repr (new GroupLayout.groupLayout ((Obj.magic self))))) in ();
        ignore (self#setLayout ((Obj.magic !layout)));
        ignore ((Obj.magic (!layout))#setHorizontalGroup (((((Obj.magic (!layout))#createParallelGroup ((GroupLayout.get_alignment ())#lEADING))#addGroup (((((Obj.magic (!layout))#createSequentialGroup ())#addComponent ((Obj.magic jPanel2), (GroupLayout.get_pREFERRED_SIZE ()), 415, 32767))#addGap (78, 78, 78))))#addGroup ((((((Obj.magic (!layout))#createSequentialGroup ())#addContainerGap ())#addGroup (((((Obj.magic (!layout))#createParallelGroup ((GroupLayout.get_alignment ())#lEADING))#addComponent ((Obj.magic jPanel1), (GroupLayout.get_dEFAULT_SIZE ()), (GroupLayout.get_dEFAULT_SIZE ()), 32767))#addGroup (((((Obj.magic (!layout))#createSequentialGroup ())#addGroup (((((Obj.magic (!layout))#createParallelGroup ((GroupLayout.get_alignment ())#lEADING))#addGroup ((((((Obj.magic (!layout))#createSequentialGroup ())#addComponent ((Obj.magic writeOverOriginalJCheckBox)))#addPreferredGap ((LayoutStyle.get_componentPlacement ())#rELATED))#addComponent ((Obj.magic generateJButton)))))#addGroup ((((((((((((((((((Obj.magic (!layout))#createSequentialGroup ())#addComponent ((Obj.magic jLabel5)))#addPreferredGap ((LayoutStyle.get_componentPlacement ())#rELATED))#addComponent ((Obj.magic widthReductionTextField), (GroupLayout.get_pREFERRED_SIZE ()), 41, (GroupLayout.get_pREFERRED_SIZE ())))#addPreferredGap ((LayoutStyle.get_componentPlacement ())#rELATED))#addComponent ((Obj.magic jLabel6)))#addPreferredGap ((LayoutStyle.get_componentPlacement ())#rELATED))#addComponent ((Obj.magic heightReductionTextField), (GroupLayout.get_pREFERRED_SIZE ()), 46, (GroupLayout.get_pREFERRED_SIZE ())))#addPreferredGap ((LayoutStyle.get_componentPlacement ())#rELATED))#addComponent ((Obj.magic jLabel7)))#addPreferredGap ((LayoutStyle.get_componentPlacement ())#rELATED))#addComponent ((Obj.magic increaseWidthTextField), (GroupLayout.get_pREFERRED_SIZE ()), 41, (GroupLayout.get_pREFERRED_SIZE ())))#addPreferredGap ((LayoutStyle.get_componentPlacement ())#rELATED))#addComponent ((Obj.magic jLabel8)))#addPreferredGap ((LayoutStyle.get_componentPlacement ())#rELATED))#addComponent ((Obj.magic increaseHeightTextField), (GroupLayout.get_pREFERRED_SIZE ()), 46, (GroupLayout.get_pREFERRED_SIZE ())))))))#addGap (0, 0, 32767))))))#addContainerGap ())))));
        ignore ((Obj.magic (!layout))#setVerticalGroup ((((Obj.magic (!layout))#createParallelGroup ((GroupLayout.get_alignment ())#lEADING))#addGroup ((((((((((Obj.magic (!layout))#createSequentialGroup ())#addComponent ((Obj.magic jPanel2), (GroupLayout.get_pREFERRED_SIZE ()), (GroupLayout.get_dEFAULT_SIZE ()), (GroupLayout.get_pREFERRED_SIZE ())))#addPreferredGap ((LayoutStyle.get_componentPlacement ())#rELATED))#addGroup (((((Obj.magic (!layout))#createParallelGroup ((GroupLayout.get_alignment ())#lEADING))#addGroup (((((((Obj.magic (!layout))#createParallelGroup ((GroupLayout.get_alignment ())#bASELINE))#addComponent ((Obj.magic jLabel7)))#addComponent ((Obj.magic increaseWidthTextField), (GroupLayout.get_pREFERRED_SIZE ()), 22, (GroupLayout.get_pREFERRED_SIZE ())))#addComponent ((Obj.magic jLabel8)))#addComponent ((Obj.magic increaseHeightTextField), (GroupLayout.get_pREFERRED_SIZE ()), (GroupLayout.get_dEFAULT_SIZE ()), (GroupLayout.get_pREFERRED_SIZE ())))))#addGroup (((((((Obj.magic (!layout))#createParallelGroup ((GroupLayout.get_alignment ())#bASELINE))#addComponent ((Obj.magic jLabel5)))#addComponent ((Obj.magic widthReductionTextField), (GroupLayout.get_pREFERRED_SIZE ()), 22, (GroupLayout.get_pREFERRED_SIZE ())))#addComponent ((Obj.magic jLabel6)))#addComponent ((Obj.magic heightReductionTextField), (GroupLayout.get_pREFERRED_SIZE ()), (GroupLayout.get_dEFAULT_SIZE ()), (GroupLayout.get_pREFERRED_SIZE ())))))))#addPreferredGap ((LayoutStyle.get_componentPlacement ())#rELATED))#addGroup (((((Obj.magic (!layout))#createParallelGroup ((GroupLayout.get_alignment ())#bASELINE))#addComponent ((Obj.magic writeOverOriginalJCheckBox)))#addComponent ((Obj.magic generateJButton)))))#addPreferredGap ((LayoutStyle.get_componentPlacement ())#rELATED))#addComponent ((Obj.magic jPanel1), (GroupLayout.get_dEFAULT_SIZE ()), (GroupLayout.get_dEFAULT_SIZE ()), 32767))))))
        end [@@warning "-7"]
    

    method writeOverOriginalJCheckBoxActionPerformed : 'any1. 'any1 -> unit = fun (_evt) ->
        begin
        ()
        end [@@warning "-7-20"]
    

    method generateJButtonActionPerformed : 'any1. 'any1 -> unit = fun (_evt) ->
        begin
        (self#process ())
        end [@@warning "-7-20"]
    

    method spriteTypeJComboBoxActionPerformed : 'any1. 'any1 -> unit = fun (_evt) ->
        begin
        let spriteSplitterUtil : SpriteSplitterUtil.spriteSplitterUtil ref = ref (((SpriteSplitterUtil.getInstance ()) :> SpriteSplitterUtil.spriteSplitterUtil)) in ();
        ignore ((Obj.magic jLabel1)#setText ((!spriteSplitterUtil)#aNIMATIONS_LABELS.(((Obj.magic spriteTypeJComboBox)#getSelectedIndex ()))));
        ignore ((Obj.magic jLabel2)#setText ((!spriteSplitterUtil)#aNIMATIONS_LABELS.((((Obj.magic spriteTypeJComboBox)#getSelectedIndex ()) + 1))))
        end [@@warning "-7-20"]
    

    method totalAnimationsJComboBoxActionPerformed : 'any1. 'any1 -> unit = fun (_evt) ->
        begin
        ()
        end [@@warning "-7-20"]
    

    method totalFramesJComboBoxActionPerformed : 'any1. 'any1 -> unit = fun (_evt) ->
        begin
        ()
        end [@@warning "-7-20"]
    

    method widthReductionTextFieldActionPerformed : 'any1. 'any1 -> unit = fun (_evt) ->
        begin
        ()
        end [@@warning "-7-20"]
    

    method increaseWidthTextFieldActionPerformed : 'any1. 'any1 -> unit = fun (_evt) ->
        begin
        ()
        end [@@warning "-7-20"]
    

    method getImageProcessorInput : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic (imageProcessorInput))
        end [@@warning "-7"]
    

    method setImageProcessorInput : 'any1. 'any1 -> unit = fun (imageProcessorInput_arg) ->
        let imageProcessorInput_arg = Obj.repr imageProcessorInput_arg in
        begin
        imageProcessorInput <- (Obj.magic imageProcessorInput_arg)
        end [@@warning "-7-20"]
    

    method visit : 'any1. 'any1 * string * int -> unit = fun (generatedBufferedImage, (name : string), (index : int)) ->
        let generatedBufferedImage = Obj.repr generatedBufferedImage in
        begin
        ignore ((Obj.magic logUtil)#putF (commonStrings#vISIT, (Obj.magic self), commonStrings#vISIT));
        result <- Obj.repr ((Obj.magic generatedBufferedImage));
        ignore ((self#getParent ())#repaint ());
        let file : java_file ref = ref (((imageProcessorInput#getFiles ()).(index) :> java_file)) in ();
        if (not ((Obj.magic writeOverOriginalJCheckBox)#isSelected ())) then begin
            let filePath : string ref = ref (((!file)#getAbsolutePath ())) in ();
            let extensionIndex : int ref = ref ((java_string_index_of (!filePath) (Obj.repr (imageStrings#pNG_EXTENSION)))) in ();
            filePath := (java_string_of (Obj.repr (((((new StringMaker.stringMaker ())#append ((String.sub (!filePath) (0) ((!extensionIndex) - (0)))))#append (commonSeps#uNDERSCORE))#append (name))#append (imageStrings#pNG_EXTENSION))));
            file := (new java_file (Obj.repr (!filePath)))
        end;
        let isWritten : bool ref = ref ((ImageIO.write ((Obj.magic (Obj.magic result)), imageStrings#pNG, !file))) in ();
        ignore ((Obj.magic logUtil)#putF ((java_string_of (Obj.repr (((((new StringMaker.stringMaker ())#append ("File: "))#append (((StringUtil.getInstance ())#toString (!file))))#append (" Wrote: "))#appendboolean (!isWritten)))), (Obj.magic self), commonStrings#rUN))
        end [@@warning "-7-20"]

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        commonStrings <- ((CommonStrings.getInstance ()) :> CommonStrings.commonStrings);
        commonSeps <- ((CommonSeps.getInstance ()) :> CommonSeps.commonSeps);
        imageStrings <- ((ImageStrings.getInstance ()) :> ImageStrings.imageStrings);
        ();
        result <- (Obj.repr (Obj.magic 0));
        generateJButton <- (Obj.repr (Obj.magic 0));
        heightReductionTextField <- (Obj.repr (Obj.magic 0));
        increaseHeightTextField <- (Obj.repr (Obj.magic 0));
        increaseWidthTextField <- (Obj.repr (Obj.magic 0));
        jLabel1 <- (Obj.repr (Obj.magic 0));
        jLabel2 <- (Obj.repr (Obj.magic 0));
        jLabel3 <- (Obj.repr (Obj.magic 0));
        jLabel4 <- (Obj.repr (Obj.magic 0));
        jLabel5 <- (Obj.repr (Obj.magic 0));
        jLabel6 <- (Obj.repr (Obj.magic 0));
        jLabel7 <- (Obj.repr (Obj.magic 0));
        jLabel8 <- (Obj.repr (Obj.magic 0));
        jPanel1 <- (Obj.repr (Obj.magic 0));
        jPanel2 <- (Obj.repr (Obj.magic 0));
        spriteTypeJComboBox <- (Obj.repr (Obj.magic 0));
        totalAnimationsJComboBox <- (Obj.repr (Obj.magic 0));
        totalFramesJComboBox <- (Obj.repr (Obj.magic 0));
        widthReductionTextField <- (Obj.repr (Obj.magic 0));
        writeOverOriginalJCheckBox <- (Obj.repr (Obj.magic 0));
        ();
        (* super(...) is the inherit clause *) ();
        (self#initComponents ());
        imageProcessorInput <- imageProcessorInput_arg
      end
  end [@@warning "-20"]
let () = java_register_constructor "SpriteSplitterImageJPanel" (fun arguments -> Obj.repr (new spriteSplitterImageJPanel (Obj.obj arguments)))


