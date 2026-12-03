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
(* package org.allbinary.image.gui *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.media.image.analysis.ImageAnalysisResults *)
(* import org.allbinary.media.image.analysis.ImageColorRangeResults *)
(* import org.allbinary.media.image.analysis.ImageColorResults *)
(* import org.allbinary.string.CommonPhoneStrings *)
(* import javax.swing.DefaultComboBoxModel *)
(* import javax.swing.GroupLayout *)
(* import javax.swing.JComboBox *)
(* import javax.swing.JLabel *)
(* import javax.swing.JPanel *)
(* import javax.swing.JTextField *)
(* import javax.swing.LayoutStyle *)

class imageAnalysisResultsJPanel ((imageAnalysisResultsArray : ImageAnalysisResults.imageAnalysisResults array)) =
  object (self)
    inherit JPanel.jPanel ()
    val mutable avgBlueJTextField : Obj.t = Obj.repr 0
    method avgBlueJTextField : 'r. 'r = Obj.magic avgBlueJTextField
    method set_avgBlueJTextField : 'v. 'v -> unit = fun value' -> avgBlueJTextField <- Obj.repr value'
    val mutable avgGreenJTextField : Obj.t = Obj.repr 0
    method avgGreenJTextField : 'r. 'r = Obj.magic avgGreenJTextField
    method set_avgGreenJTextField : 'v. 'v -> unit = fun value' -> avgGreenJTextField <- Obj.repr value'
    val mutable avgRedJTextField : Obj.t = Obj.repr 0
    method avgRedJTextField : 'r. 'r = Obj.magic avgRedJTextField
    method set_avgRedJTextField : 'v. 'v -> unit = fun value' -> avgRedJTextField <- Obj.repr value'
    val mutable jComboBox1 : Obj.t = Obj.repr 0
    method jComboBox1 : 'r. 'r = Obj.magic jComboBox1
    method set_jComboBox1 : 'v. 'v -> unit = fun value' -> jComboBox1 <- Obj.repr value'
    val mutable jLabel1 : Obj.t = Obj.repr 0
    method jLabel1 : 'r. 'r = Obj.magic jLabel1
    method set_jLabel1 : 'v. 'v -> unit = fun value' -> jLabel1 <- Obj.repr value'
    val mutable jLabel10 : Obj.t = Obj.repr 0
    method jLabel10 : 'r. 'r = Obj.magic jLabel10
    method set_jLabel10 : 'v. 'v -> unit = fun value' -> jLabel10 <- Obj.repr value'
    val mutable jLabel11 : Obj.t = Obj.repr 0
    method jLabel11 : 'r. 'r = Obj.magic jLabel11
    method set_jLabel11 : 'v. 'v -> unit = fun value' -> jLabel11 <- Obj.repr value'
    val mutable jLabel12 : Obj.t = Obj.repr 0
    method jLabel12 : 'r. 'r = Obj.magic jLabel12
    method set_jLabel12 : 'v. 'v -> unit = fun value' -> jLabel12 <- Obj.repr value'
    val mutable jLabel13 : Obj.t = Obj.repr 0
    method jLabel13 : 'r. 'r = Obj.magic jLabel13
    method set_jLabel13 : 'v. 'v -> unit = fun value' -> jLabel13 <- Obj.repr value'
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
    val mutable jLabel9 : Obj.t = Obj.repr 0
    method jLabel9 : 'r. 'r = Obj.magic jLabel9
    method set_jLabel9 : 'v. 'v -> unit = fun value' -> jLabel9 <- Obj.repr value'
    val mutable matchingPixelsJTextField : Obj.t = Obj.repr 0
    method matchingPixelsJTextField : 'r. 'r = Obj.magic matchingPixelsJTextField
    method set_matchingPixelsJTextField : 'v. 'v -> unit = fun value' -> matchingPixelsJTextField <- Obj.repr value'
    val mutable maxBlueJTextField : Obj.t = Obj.repr 0
    method maxBlueJTextField : 'r. 'r = Obj.magic maxBlueJTextField
    method set_maxBlueJTextField : 'v. 'v -> unit = fun value' -> maxBlueJTextField <- Obj.repr value'
    val mutable maxGreenJTextField : Obj.t = Obj.repr 0
    method maxGreenJTextField : 'r. 'r = Obj.magic maxGreenJTextField
    method set_maxGreenJTextField : 'v. 'v -> unit = fun value' -> maxGreenJTextField <- Obj.repr value'
    val mutable maxRedJTextField : Obj.t = Obj.repr 0
    method maxRedJTextField : 'r. 'r = Obj.magic maxRedJTextField
    method set_maxRedJTextField : 'v. 'v -> unit = fun value' -> maxRedJTextField <- Obj.repr value'
    val mutable minBlueJTextField : Obj.t = Obj.repr 0
    method minBlueJTextField : 'r. 'r = Obj.magic minBlueJTextField
    method set_minBlueJTextField : 'v. 'v -> unit = fun value' -> minBlueJTextField <- Obj.repr value'
    val mutable minGreenJTextField : Obj.t = Obj.repr 0
    method minGreenJTextField : 'r. 'r = Obj.magic minGreenJTextField
    method set_minGreenJTextField : 'v. 'v -> unit = fun value' -> minGreenJTextField <- Obj.repr value'
    val mutable minRedJTextField : Obj.t = Obj.repr 0
    method minRedJTextField : 'r. 'r = Obj.magic minRedJTextField
    method set_minRedJTextField : 'v. 'v -> unit = fun value' -> minRedJTextField <- Obj.repr value'
    val mutable percentMatchingJTextField : Obj.t = Obj.repr 0
    method percentMatchingJTextField : 'r. 'r = Obj.magic percentMatchingJTextField
    method set_percentMatchingJTextField : 'v. 'v -> unit = fun value' -> percentMatchingJTextField <- Obj.repr value'
    val mutable totalPixelsJTextField : Obj.t = Obj.repr 0
    method totalPixelsJTextField : 'r. 'r = Obj.magic totalPixelsJTextField
    method set_totalPixelsJTextField : 'v. 'v -> unit = fun value' -> totalPixelsJTextField <- Obj.repr value'
    
    

    method initComponents () : unit =
        begin
        jLabel1 <- Obj.repr ((new JLabel.jLabel ()));
        jLabel2 <- Obj.repr ((new JLabel.jLabel ()));
        jLabel3 <- Obj.repr ((new JLabel.jLabel ()));
        percentMatchingJTextField <- Obj.repr ((new JTextField.jTextField ()));
        totalPixelsJTextField <- Obj.repr ((new JTextField.jTextField ()));
        matchingPixelsJTextField <- Obj.repr ((new JTextField.jTextField ()));
        jComboBox1 <- Obj.repr ((new JComboBox.jComboBox ()));
        jLabel4 <- Obj.repr ((new JLabel.jLabel ()));
        jLabel5 <- Obj.repr ((new JLabel.jLabel ()));
        jLabel6 <- Obj.repr ((new JLabel.jLabel ()));
        jLabel7 <- Obj.repr ((new JLabel.jLabel ()));
        avgRedJTextField <- Obj.repr ((new JTextField.jTextField ()));
        avgGreenJTextField <- Obj.repr ((new JTextField.jTextField ()));
        avgBlueJTextField <- Obj.repr ((new JTextField.jTextField ()));
        minGreenJTextField <- Obj.repr ((new JTextField.jTextField ()));
        jLabel8 <- Obj.repr ((new JLabel.jLabel ()));
        jLabel9 <- Obj.repr ((new JLabel.jLabel ()));
        jLabel10 <- Obj.repr ((new JLabel.jLabel ()));
        minRedJTextField <- Obj.repr ((new JTextField.jTextField ()));
        minBlueJTextField <- Obj.repr ((new JTextField.jTextField ()));
        jLabel11 <- Obj.repr ((new JLabel.jLabel ()));
        jLabel12 <- Obj.repr ((new JLabel.jLabel ()));
        jLabel13 <- Obj.repr ((new JLabel.jLabel ()));
        maxRedJTextField <- Obj.repr ((new JTextField.jTextField ()));
        maxGreenJTextField <- Obj.repr ((new JTextField.jTextField ()));
        maxBlueJTextField <- Obj.repr ((new JTextField.jTextField ()));
        ignore ((Obj.magic jLabel1)#setText ("Matching Pixels:"));
        ignore ((Obj.magic jLabel2)#setText ("Total Pixels:"));
        ignore ((Obj.magic jLabel3)#setText ("Percent Matching:"));
        ignore ((Obj.magic percentMatchingJTextField)#setEditable (false));
        ignore ((Obj.magic totalPixelsJTextField)#setEditable (false));
        ignore ((Obj.magic matchingPixelsJTextField)#setEditable (false));
        ignore ((Obj.magic jComboBox1)#setModel ((new DefaultComboBoxModel.defaultComboBoxModel ([| (CommonPhoneStrings.getInstance ())#oNE |]))));
        ignore ((Obj.magic jComboBox1)#setEnabled (false));
        ignore ((Obj.magic jLabel4)#setText ("Image:"));
        ignore ((Obj.magic jLabel5)#setText ("Average Red:"));
        ignore ((Obj.magic jLabel6)#setText ("Average Green:"));
        ignore ((Obj.magic jLabel7)#setText ("Average Blue:"));
        ignore ((Obj.magic avgRedJTextField)#setEditable (false));
        ignore ((Obj.magic avgGreenJTextField)#setEditable (false));
        ignore ((Obj.magic avgBlueJTextField)#setEditable (false));
        ignore ((Obj.magic minGreenJTextField)#setEditable (false));
        ignore ((Obj.magic jLabel8)#setText ("Min Red:"));
        ignore ((Obj.magic jLabel9)#setText ("Min Green:"));
        ignore ((Obj.magic jLabel10)#setText ("Min Blue:"));
        ignore ((Obj.magic minRedJTextField)#setEditable (false));
        ignore ((Obj.magic minBlueJTextField)#setEditable (false));
        ignore ((Obj.magic jLabel11)#setText ("Max Red:"));
        ignore ((Obj.magic jLabel12)#setText ("Max Green:"));
        ignore ((Obj.magic jLabel13)#setText ("Max Blue:"));
        ignore ((Obj.magic maxRedJTextField)#setEditable (false));
        ignore ((Obj.magic maxGreenJTextField)#setEditable (false));
        ignore ((Obj.magic maxBlueJTextField)#setEditable (false));
        let layout : Obj.t ref = ref ((Obj.repr (new GroupLayout.groupLayout ((Obj.magic self))))) in ();
        ignore (self#setLayout ((Obj.magic !layout)));
        ignore ((Obj.magic !layout)#setHorizontalGroup ((((Obj.magic !layout)#createParallelGroup ((GroupLayout.get_alignment ())#lEADING))#addGroup ((((((((((((Obj.magic !layout)#createSequentialGroup ())#addContainerGap ())#addGroup ((((((((((Obj.magic !layout)#createParallelGroup ((GroupLayout.get_alignment ())#lEADING))#addComponent ((Obj.magic jLabel3)))#addComponent ((Obj.magic jLabel2)))#addComponent ((Obj.magic jLabel1)))#addComponent ((Obj.magic jLabel5)))#addComponent ((Obj.magic jLabel6)))#addComponent ((Obj.magic jLabel7)))#addComponent ((Obj.magic jLabel4)))))#addPreferredGap ((LayoutStyle.get_componentPlacement ())#rELATED))#addGroup ((((((((((Obj.magic !layout)#createParallelGroup ((GroupLayout.get_alignment ())#lEADING))#addComponent ((Obj.magic jComboBox1), (GroupLayout.get_pREFERRED_SIZE ()), 81, (GroupLayout.get_pREFERRED_SIZE ())))#addComponent ((Obj.magic avgBlueJTextField), (GroupLayout.get_dEFAULT_SIZE ()), 81, 32767))#addComponent ((Obj.magic avgGreenJTextField), (GroupLayout.get_dEFAULT_SIZE ()), 81, 32767))#addComponent ((Obj.magic avgRedJTextField), (GroupLayout.get_dEFAULT_SIZE ()), 81, 32767))#addComponent ((Obj.magic totalPixelsJTextField), (GroupLayout.get_dEFAULT_SIZE ()), 81, 32767))#addComponent ((Obj.magic percentMatchingJTextField), (GroupLayout.get_dEFAULT_SIZE ()), 81, 32767))#addComponent ((Obj.magic matchingPixelsJTextField), (GroupLayout.get_dEFAULT_SIZE ()), 81, 32767))))#addPreferredGap ((LayoutStyle.get_componentPlacement ())#rELATED))#addGroup (((((((((Obj.magic !layout)#createParallelGroup ((GroupLayout.get_alignment ())#lEADING))#addComponent ((Obj.magic jLabel12)))#addComponent ((Obj.magic jLabel13)))#addComponent ((Obj.magic jLabel8)))#addComponent ((Obj.magic jLabel9)))#addComponent ((Obj.magic jLabel10)))#addComponent ((Obj.magic jLabel11)))))#addPreferredGap ((LayoutStyle.get_componentPlacement ())#rELATED))#addGroup (((((((((Obj.magic !layout)#createParallelGroup ((GroupLayout.get_alignment ())#lEADING))#addComponent ((Obj.magic minRedJTextField), (GroupLayout.get_pREFERRED_SIZE ()), 82, (GroupLayout.get_pREFERRED_SIZE ())))#addComponent ((Obj.magic maxGreenJTextField), (GroupLayout.get_pREFERRED_SIZE ()), 82, (GroupLayout.get_pREFERRED_SIZE ())))#addComponent ((Obj.magic minGreenJTextField), (GroupLayout.get_pREFERRED_SIZE ()), 82, (GroupLayout.get_pREFERRED_SIZE ())))#addComponent ((Obj.magic minBlueJTextField), (GroupLayout.get_pREFERRED_SIZE ()), 82, (GroupLayout.get_pREFERRED_SIZE ())))#addComponent ((Obj.magic maxRedJTextField), (GroupLayout.get_pREFERRED_SIZE ()), 82, (GroupLayout.get_pREFERRED_SIZE ())))#addComponent ((Obj.magic maxBlueJTextField), (GroupLayout.get_pREFERRED_SIZE ()), 82, (GroupLayout.get_pREFERRED_SIZE ())))))#addContainerGap (18, 32767))))));
        ignore ((Obj.magic !layout)#setVerticalGroup ((((Obj.magic !layout)#createParallelGroup ((GroupLayout.get_alignment ())#lEADING))#addGroup ((((((((((((((((Obj.magic !layout)#createSequentialGroup ())#addGroup (((((Obj.magic !layout)#createParallelGroup ((GroupLayout.get_alignment ())#bASELINE))#addComponent ((Obj.magic jLabel4)))#addComponent ((Obj.magic jComboBox1), (GroupLayout.get_pREFERRED_SIZE ()), (GroupLayout.get_dEFAULT_SIZE ()), (GroupLayout.get_pREFERRED_SIZE ())))))#addPreferredGap ((LayoutStyle.get_componentPlacement ())#rELATED))#addGroup (((((((Obj.magic !layout)#createParallelGroup ((GroupLayout.get_alignment ())#bASELINE))#addComponent ((Obj.magic jLabel1)))#addComponent ((Obj.magic matchingPixelsJTextField), (GroupLayout.get_pREFERRED_SIZE ()), (GroupLayout.get_dEFAULT_SIZE ()), (GroupLayout.get_pREFERRED_SIZE ())))#addComponent ((Obj.magic jLabel8)))#addComponent ((Obj.magic minRedJTextField), (GroupLayout.get_pREFERRED_SIZE ()), (GroupLayout.get_dEFAULT_SIZE ()), (GroupLayout.get_pREFERRED_SIZE ())))))#addPreferredGap ((LayoutStyle.get_componentPlacement ())#rELATED))#addGroup (((((((Obj.magic !layout)#createParallelGroup ((GroupLayout.get_alignment ())#bASELINE))#addComponent ((Obj.magic jLabel2)))#addComponent ((Obj.magic totalPixelsJTextField), (GroupLayout.get_pREFERRED_SIZE ()), (GroupLayout.get_dEFAULT_SIZE ()), (GroupLayout.get_pREFERRED_SIZE ())))#addComponent ((Obj.magic jLabel9)))#addComponent ((Obj.magic minGreenJTextField), (GroupLayout.get_pREFERRED_SIZE ()), (GroupLayout.get_dEFAULT_SIZE ()), (GroupLayout.get_pREFERRED_SIZE ())))))#addPreferredGap ((LayoutStyle.get_componentPlacement ())#rELATED))#addGroup (((((((Obj.magic !layout)#createParallelGroup ((GroupLayout.get_alignment ())#bASELINE))#addComponent ((Obj.magic jLabel3)))#addComponent ((Obj.magic percentMatchingJTextField), (GroupLayout.get_pREFERRED_SIZE ()), (GroupLayout.get_dEFAULT_SIZE ()), (GroupLayout.get_pREFERRED_SIZE ())))#addComponent ((Obj.magic jLabel10)))#addComponent ((Obj.magic minBlueJTextField), (GroupLayout.get_pREFERRED_SIZE ()), (GroupLayout.get_dEFAULT_SIZE ()), (GroupLayout.get_pREFERRED_SIZE ())))))#addPreferredGap ((LayoutStyle.get_componentPlacement ())#rELATED))#addGroup (((((((Obj.magic !layout)#createParallelGroup ((GroupLayout.get_alignment ())#bASELINE))#addComponent ((Obj.magic jLabel5)))#addComponent ((Obj.magic avgRedJTextField), (GroupLayout.get_pREFERRED_SIZE ()), (GroupLayout.get_dEFAULT_SIZE ()), (GroupLayout.get_pREFERRED_SIZE ())))#addComponent ((Obj.magic jLabel11)))#addComponent ((Obj.magic maxRedJTextField), (GroupLayout.get_pREFERRED_SIZE ()), (GroupLayout.get_dEFAULT_SIZE ()), (GroupLayout.get_pREFERRED_SIZE ())))))#addPreferredGap ((LayoutStyle.get_componentPlacement ())#rELATED))#addGroup (((((((Obj.magic !layout)#createParallelGroup ((GroupLayout.get_alignment ())#bASELINE))#addComponent ((Obj.magic jLabel6)))#addComponent ((Obj.magic avgGreenJTextField), (GroupLayout.get_pREFERRED_SIZE ()), (GroupLayout.get_dEFAULT_SIZE ()), (GroupLayout.get_pREFERRED_SIZE ())))#addComponent ((Obj.magic maxGreenJTextField), (GroupLayout.get_pREFERRED_SIZE ()), (GroupLayout.get_dEFAULT_SIZE ()), (GroupLayout.get_pREFERRED_SIZE ())))#addComponent ((Obj.magic jLabel12)))))#addPreferredGap ((LayoutStyle.get_componentPlacement ())#rELATED))#addGroup (((((((Obj.magic !layout)#createParallelGroup ((GroupLayout.get_alignment ())#bASELINE))#addComponent ((Obj.magic jLabel7)))#addComponent ((Obj.magic avgBlueJTextField), (GroupLayout.get_pREFERRED_SIZE ()), (GroupLayout.get_dEFAULT_SIZE ()), (GroupLayout.get_pREFERRED_SIZE ())))#addComponent ((Obj.magic jLabel13)))#addComponent ((Obj.magic maxBlueJTextField), (GroupLayout.get_pREFERRED_SIZE ()), (GroupLayout.get_dEFAULT_SIZE ()), (GroupLayout.get_pREFERRED_SIZE ())))))))))
        end [@@warning "-7"]
    

    method updateImageColorRangeResults : 'any1. 'any1 -> unit = fun (imageAnalysisResults) ->
        let imageAnalysisResults = Obj.repr imageAnalysisResults in
        begin
        let imageColorRangeResults : ImageColorRangeResults.imageColorRangeResults ref = ref ((((Obj.magic imageAnalysisResults)#getImageColorRangeResults ()) :> ImageColorRangeResults.imageColorRangeResults)) in ();
        ignore ((Obj.magic matchingPixelsJTextField)#setText ((java_string_of (Obj.repr (Obj.obj (java_new "Long" (Obj.repr ((!imageColorRangeResults#getMatchingPixelsChecked ())))))))));
        ignore ((Obj.magic totalPixelsJTextField)#setText ((java_string_of (Obj.repr (Obj.obj (java_new "Long" (Obj.repr ((!imageColorRangeResults#getTotalPixelsChecked ())))))))));
        ignore ((Obj.magic percentMatchingJTextField)#setText ((java_string_of (Obj.repr (!imageColorRangeResults#getPercent ())))));
        let imageColorResults : ImageColorResults.imageColorResults ref = ref ((((Obj.magic imageAnalysisResults)#getImageColorResults ()) :> ImageColorResults.imageColorResults)) in ();
        ignore ((Obj.magic avgRedJTextField)#setText ((java_string_of (Obj.repr ((!imageColorResults#getColorAverage ())#getAvgRed ())))));
        ignore ((Obj.magic avgGreenJTextField)#setText ((java_string_of (Obj.repr ((!imageColorResults#getColorAverage ())#getAvgGreen ())))));
        ignore ((Obj.magic avgBlueJTextField)#setText ((java_string_of (Obj.repr ((!imageColorResults#getColorAverage ())#getAvgBlue ())))));
        ignore ((Obj.magic minRedJTextField)#setText ((java_string_of (Obj.repr (Obj.obj (java_new "Long" (Obj.repr (((!imageColorResults#getColorRange ())#getMinRed ())))))))));
        ignore ((Obj.magic minGreenJTextField)#setText ((java_string_of (Obj.repr (Obj.obj (java_new "Long" (Obj.repr (((!imageColorResults#getColorRange ())#getMinGreen ())))))))));
        ignore ((Obj.magic minBlueJTextField)#setText ((java_string_of (Obj.repr (Obj.obj (java_new "Long" (Obj.repr (((!imageColorResults#getColorRange ())#getMinBlue ())))))))));
        ignore ((Obj.magic maxRedJTextField)#setText ((java_string_of (Obj.repr (Obj.obj (java_new "Long" (Obj.repr (((!imageColorResults#getColorRange ())#getMaxRed ())))))))));
        ignore ((Obj.magic maxGreenJTextField)#setText ((java_string_of (Obj.repr (Obj.obj (java_new "Long" (Obj.repr (((!imageColorResults#getColorRange ())#getMaxGreen ())))))))));
        ignore ((Obj.magic maxBlueJTextField)#setText ((java_string_of (Obj.repr (Obj.obj (java_new "Long" (Obj.repr (((!imageColorResults#getColorRange ())#getMaxBlue ())))))))))
        end [@@warning "-7-20"]

    initializer
      begin
        avgBlueJTextField <- (Obj.repr (Obj.magic 0));
        avgGreenJTextField <- (Obj.repr (Obj.magic 0));
        avgRedJTextField <- (Obj.repr (Obj.magic 0));
        jComboBox1 <- (Obj.repr (Obj.magic 0));
        jLabel1 <- (Obj.repr (Obj.magic 0));
        jLabel10 <- (Obj.repr (Obj.magic 0));
        jLabel11 <- (Obj.repr (Obj.magic 0));
        jLabel12 <- (Obj.repr (Obj.magic 0));
        jLabel13 <- (Obj.repr (Obj.magic 0));
        jLabel2 <- (Obj.repr (Obj.magic 0));
        jLabel3 <- (Obj.repr (Obj.magic 0));
        jLabel4 <- (Obj.repr (Obj.magic 0));
        jLabel5 <- (Obj.repr (Obj.magic 0));
        jLabel6 <- (Obj.repr (Obj.magic 0));
        jLabel7 <- (Obj.repr (Obj.magic 0));
        jLabel8 <- (Obj.repr (Obj.magic 0));
        jLabel9 <- (Obj.repr (Obj.magic 0));
        matchingPixelsJTextField <- (Obj.repr (Obj.magic 0));
        maxBlueJTextField <- (Obj.repr (Obj.magic 0));
        maxGreenJTextField <- (Obj.repr (Obj.magic 0));
        maxRedJTextField <- (Obj.repr (Obj.magic 0));
        minBlueJTextField <- (Obj.repr (Obj.magic 0));
        minGreenJTextField <- (Obj.repr (Obj.magic 0));
        minRedJTextField <- (Obj.repr (Obj.magic 0));
        percentMatchingJTextField <- (Obj.repr (Obj.magic 0));
        totalPixelsJTextField <- (Obj.repr (Obj.magic 0));
        ();
        (self#initComponents ());
        let imageAnalysisResults : ImageAnalysisResults.imageAnalysisResults ref = ref ((imageAnalysisResultsArray.(0) :> ImageAnalysisResults.imageAnalysisResults)) in ();
        (self#updateImageColorRangeResults (!imageAnalysisResults))
      end
  end [@@warning "-20"]
let () = java_register_constructor "ImageAnalysisResultsJPanel" (fun arguments -> Obj.repr (new imageAnalysisResultsJPanel (Obj.obj arguments)))


