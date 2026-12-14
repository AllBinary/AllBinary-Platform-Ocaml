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
(* import java.awt.image.BufferedImage *)
(* import java.awt.image.Raster *)
(* import java.io.File *)
(* import org.allbinary.graphics.displayable.CanvasStrings *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.io.file.AbFile *)
(* import org.allbinary.logic.string.StringMaker *)
(* import org.allbinary.media.image.ImagePersistanceUtil *)
(* import org.allbinary.media.image.ImageProcessorInput *)
(* import org.allbinary.media.image.ImageProcessorInputCompositeInterface *)
(* import org.allbinary.media.image.ImageUtil *)
(* import org.allbinary.string.CommonStrings *)
(* import org.allbinary.util.BasicArrayList *)
(* import org.allbinary.util.BasicArrayListD *)
(* import java.awt.event.ActionEvent *)
(* import java.awt.event.ActionListener *)
(* import javax.swing.GroupLayout *)
(* import javax.swing.JButton *)
(* import javax.swing.JPanel *)

class createIconImagesJPanel ((imageProcessorInput_arg : ImageProcessorInput.imageProcessorInput)) =
  object (self)
    inherit JPanel.jPanel ()
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable commonStrings : CommonStrings.commonStrings = (Obj.magic 0)
    method commonStrings = commonStrings
    method set_commonStrings value' = commonStrings <- value'
    val mutable imageProcessorInput : ImageProcessorInput.imageProcessorInput = (Obj.magic 0)
    method imageProcessorInput = imageProcessorInput
    method set_imageProcessorInput value' = imageProcessorInput <- value'
    val mutable aboveJButton : Obj.t = Obj.repr 0
    method aboveJButton : 'r. 'r = Obj.magic aboveJButton
    method set_aboveJButton : 'v. 'v -> unit = fun value' -> aboveJButton <- Obj.repr value'
    
    

    method process () : unit =
        begin
        ignore ((let outer_self = self in object (self)
            (* late bound Thread *)
            

            method run () : unit =
                begin
                let logUtil_arg : Obj.t ref = ref ((Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))))) in ();
                (try
                    let imageUtil : Obj.t ref = ref ((Obj.repr (Obj.magic (java_call_static "ImageUtil.getInstance" (Obj.repr ()))))) in ();
                    let stringMaker : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
                    let imageProcessorInput_arg : ImageProcessorInput.imageProcessorInput ref = ref (((outer_self#getImageProcessorInput ()) :> ImageProcessorInput.imageProcessorInput)) in ();
                    let files : java_file array ref = ref (((!imageProcessorInput_arg)#getFiles ())) in ();
                    let iconWidthList : BasicArrayList.basicArrayList ref = ref (((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList)) in ();
                    let iconHeightList : BasicArrayList.basicArrayList ref = ref (((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList)) in ();
                    ignore ((!iconWidthList)#add (864));
                    ignore ((!iconHeightList)#add (864));
                    let aNDROID : string ref = ref ("android-icon-") in ();
                    let iOS : string ref = ref ("ios-icon-") in ();
                    let size : int ref = ref (((!iconWidthList)#size ())) in ();
                    let width : int ref = ref (0) in ();
                    let height : int ref = ref (0) in ();
                    for index2 = 0 to !size - 1 do
                        width := (java_int_value (Obj.repr ((Obj.magic ((!iconWidthList)#get (index2))))));
                        height := (java_int_value (Obj.repr ((Obj.magic ((!iconHeightList)#get (index2))))));
                        let generatedBufferedImageArray : Obj.t ref = ref ((Obj.repr ((Obj.magic (!imageUtil))#createBufferedImage3 (((!imageProcessorInput_arg)#getBufferedImageArray ()), !width, !height, true)))) in ();
                        let imagePersistanceUtil : ImagePersistanceUtil.imagePersistanceUtil ref = ref (((ImagePersistanceUtil.getInstance ()) :> ImagePersistanceUtil.imagePersistanceUtil)) in ();
                        for index = 0 to (Array.length (Obj.magic (!generatedBufferedImageArray))) - 1 do
                            let filePath : string ref = ref ((!files.(index)#getAbsolutePath ())) in ();
                            let endIndex : int ref = ref ((java_string_last_index_of (!filePath) (Obj.repr ('\\')))) in ();
                            let path : string ref = ref ((String.sub (!filePath) (0) (((!endIndex + 1)) - (0)))) in ();
                            ignore ((!stringMaker)#delete (0, ((!stringMaker)#length ())));
                            ignore (((((!stringMaker)#append (!path))#append (!aNDROID))#appendint (!width))#append ((CanvasStrings.getInstance ())#_PNG));
                            let newFilePath : string ref = ref ((java_string_of (Obj.repr (!stringMaker)))) in ();
                            ignore ((!imagePersistanceUtil)#saveWithBatik ((Obj.magic (java_call_static "AbFile.createAbFile" (Obj.repr (!newFilePath)))), (Obj.magic !generatedBufferedImageArray).(index)));
                            ignore ((!stringMaker)#delete (0, ((!stringMaker)#length ())));
                            ignore (((((!stringMaker)#append (!path))#append (!iOS))#appendint (!width))#append ((CanvasStrings.getInstance ())#_PNG));
                            newFilePath := (java_string_of (Obj.repr (!stringMaker)));
                            ignore ((!imagePersistanceUtil)#saveWithBatik ((Obj.magic (java_call_static "AbFile.createAbFile" (Obj.repr (!newFilePath)))), (Obj.magic !generatedBufferedImageArray).(index)))
                        done
                    done;
                    ignore ((outer_self#getParent ())#repaint ())
                with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
                    ignore ((Obj.magic (!logUtil_arg))#put (commonStrings#eXCEPTION, (Obj.magic self), commonStrings#rUN, e))
                end)
                end
        end)#start ())
        end [@@warning "-7"]
    

    method getImageProcessorInput : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic (imageProcessorInput))
        end [@@warning "-7"]
    

    method setImageProcessorInput : 'any1. 'any1 -> unit = fun (imageProcessorInput_arg) ->
        let imageProcessorInput_arg = Obj.repr imageProcessorInput_arg in
        begin
        imageProcessorInput <- (Obj.magic imageProcessorInput_arg)
        end [@@warning "-7-20"]
    

    method initComponents () : unit =
        begin
        aboveJButton <- Obj.repr ((new JButton.jButton ()));
        ignore ((Obj.magic aboveJButton)#setText ("Process"));
        ignore ((Obj.magic aboveJButton)#addActionListener ((Obj.magic (let outer_self = self in object (self)
            inherit ActionListener.actionListener () as super
            

            method actionPerformed : 'any1. 'any1 -> unit = fun (evt) ->
                let evt = Obj.repr evt in
                begin
                (outer_self#aboveJButtonActionPerformed ((Obj.magic evt)))
                end [@@warning "-20"]
        end))));
        let layout : Obj.t ref = ref ((Obj.repr (new GroupLayout.groupLayout ((Obj.magic self))))) in ();
        ignore (self#setLayout ((Obj.magic !layout)));
        ignore ((Obj.magic (!layout))#setHorizontalGroup ((((Obj.magic (!layout))#createParallelGroup ((GroupLayout.get_alignment ())#lEADING))#addGroup (((((Obj.magic (!layout))#createSequentialGroup ())#addComponent ((Obj.magic aboveJButton)))#addGap (0, 335, 32767))))));
        ignore ((Obj.magic (!layout))#setVerticalGroup ((((Obj.magic (!layout))#createParallelGroup ((GroupLayout.get_alignment ())#lEADING))#addGroup ((((((Obj.magic (!layout))#createSequentialGroup ())#addContainerGap ())#addComponent ((Obj.magic aboveJButton)))#addContainerGap (286, 32767))))))
        end [@@warning "-7"]
    

    method aboveJButtonActionPerformed : 'any1. 'any1 -> unit = fun (_evt) ->
        begin
        (self#process ())
        end [@@warning "-7-20"]

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        commonStrings <- ((CommonStrings.getInstance ()) :> CommonStrings.commonStrings);
        ();
        (* super(...) is the inherit clause *) ();
        (self#initComponents ());
        imageProcessorInput <- imageProcessorInput_arg;
        let numberStringArray : string array ref = ref ((Array.make (101) (Obj.magic 0))) in ();
        !numberStringArray.(0) <- (string_of_int ((- 1)));
        for index = 1 to 100 - 1 do
            !numberStringArray.(index) <- (string_of_int (index))
        done;
        let araster : Obj.t ref = ref ((Obj.repr ((imageProcessorInput#getBufferedImageArray ()).(0)#getAlphaRaster ()))) in ();
        if ((Obj.repr ((Obj.magic !araster))) == (Obj.repr ((Obj.magic 0)))) then begin
            (print_endline (java_string_of (Obj.repr ("there is no Alpha channel!!!!!!!!!"))))
        end else begin
            (print_endline (java_string_of (Obj.repr ("Alpha channel found !"))))
        end
      end
    method jvmBinaryClassName () = "org.allbinary.image.gui.CreateIconImagesJPanel"
  end [@@warning "-20"]
let () = java_register_constructor "CreateIconImagesJPanel" (fun arguments -> Obj.repr (new createIconImagesJPanel (Obj.obj arguments)))


