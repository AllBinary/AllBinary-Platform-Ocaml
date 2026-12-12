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
(* package org.allbinary.media.image.analysis *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.awt *)
(* import java.awt.image.BufferedImage *)
(* import org.allbinary.graphics.color.ColorCacheFactory *)
(* import org.allbinary.graphics.color.ColorCacheable *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.string.CommonLabels *)
(* import org.allbinary.string.CommonStrings *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "ImageAnalysis.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "ImageAnalysis.set_instance" (fun value' -> set_instance value'; Obj.repr ())

let processColorRangeResults : 'any1 'any2 'any3. 'any1 * 'any2 * 'any3 -> unit = fun (imageAnalysisResults, colorRangeInterface, color) ->
        let imageAnalysisResults = Obj.repr imageAnalysisResults in
        let colorRangeInterface = Obj.repr colorRangeInterface in
        let color = Obj.repr color in
        begin
        if ((Obj.magic colorRangeInterface)#isInRange ((Obj.magic color))) then begin
            ignore (((Obj.magic imageAnalysisResults)#getImageColorRangeResults ())#addMatchingPixelsChecked ())
        end else begin
            ()
        end;
        ignore (((Obj.magic imageAnalysisResults)#getImageColorRangeResults ())#addTotalPixelsChecked ())
        end [@@warning "-20"]

and processImageColorResults : 'any1 'any2 'any3. 'any1 * 'any2 * 'any3 -> unit = fun (imageColorResults, _colorRangeInterface, color) ->
        let imageColorResults = Obj.repr imageColorResults in
        let color = Obj.repr color in
        begin
        if (((Obj.magic color)#getRed ()) < (((Obj.magic imageColorResults)#getColorRange ())#getMinRed ())) then begin
            ignore (((Obj.magic imageColorResults)#getColorRange ())#setMinRed (((Obj.magic color)#getRed ())))
        end;
        if (((Obj.magic color)#getGreen ()) < (((Obj.magic imageColorResults)#getColorRange ())#getMinGreen ())) then begin
            ignore (((Obj.magic imageColorResults)#getColorRange ())#setMinGreen (((Obj.magic color)#getGreen ())))
        end;
        if (((Obj.magic color)#getBlue ()) < (((Obj.magic imageColorResults)#getColorRange ())#getMinBlue ())) then begin
            ignore (((Obj.magic imageColorResults)#getColorRange ())#setMinBlue (((Obj.magic color)#getBlue ())))
        end;
        if (((Obj.magic color)#getRed ()) > (((Obj.magic imageColorResults)#getColorRange ())#getMaxRed ())) then begin
            ignore (((Obj.magic imageColorResults)#getColorRange ())#setMaxRed (((Obj.magic color)#getRed ())))
        end;
        if (((Obj.magic color)#getGreen ()) > (((Obj.magic imageColorResults)#getColorRange ())#getMaxGreen ())) then begin
            ignore (((Obj.magic imageColorResults)#getColorRange ())#setMaxGreen (((Obj.magic color)#getGreen ())))
        end;
        if (((Obj.magic color)#getBlue ()) > (((Obj.magic imageColorResults)#getColorRange ())#getMaxBlue ())) then begin
            ignore (((Obj.magic imageColorResults)#getColorRange ())#setMaxBlue (((Obj.magic color)#getBlue ())))
        end
        end [@@warning "-20"]

let () = java_register_static "ImageAnalysis.processColorRangeResults" (fun arguments -> Obj.repr (processColorRangeResults (Obj.obj arguments)))
let () = java_register_static "ImageAnalysis.processImageColorResults" (fun arguments -> Obj.repr (processImageColorResults (Obj.obj arguments)))
class imageAnalysis () =
  object (self)
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    
    

    method process : 'any1 'any2 'return. 'any1 * 'any2 -> 'return = fun (bufferedImageArray, colorRangeInterface) ->
        let bufferedImageArray = Obj.repr bufferedImageArray in
        let colorRangeInterface = Obj.repr colorRangeInterface in
        begin
        let commonStrings : CommonStrings.commonStrings ref = ref (((CommonStrings.getInstance ()) :> CommonStrings.commonStrings)) in ();
        ignore ((Obj.magic logUtil)#putF (((CommonLabels.getInstance ())#sTART ^ (java_string_of (Obj.repr (Obj.magic colorRangeInterface)))), (Obj.magic self), (!commonStrings)#pROCESS));
        let imageAnalysisResultsArray : Obj.t ref = ref ((Obj.repr (Array.make ((Array.length (Obj.magic bufferedImageArray))) (Obj.magic 0)))) in ();
        for index = 0 to (Array.length (Obj.magic bufferedImageArray)) - 1 do
            (Obj.magic !imageAnalysisResultsArray).(index) <- (Obj.magic (java_call_static "ImageAnalysis.process" (Obj.repr ((Obj.magic bufferedImageArray).(index), (Obj.magic colorRangeInterface)))))
        done;
        (Obj.magic ((Obj.magic !imageAnalysisResultsArray)))
        end [@@warning "-20"]

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.media.image.analysis.ImageAnalysis"
  end [@@warning "-20"]
let () = java_register_constructor "ImageAnalysis" (fun arguments -> Obj.repr (new imageAnalysis (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end

and process : 'any1 'any2 'return. 'any1 * 'any2 -> 'return = fun (bufferedImage, colorRangeInterface) ->
        let bufferedImage = Obj.repr bufferedImage in
        let colorRangeInterface = Obj.repr colorRangeInterface in
        begin
        let imageAnalysisResults : Obj.t ref = ref ((Obj.repr (new ImageAnalysisResults.imageAnalysisResults ()))) in ();
        let redTotal : int ref = ref (0) in ();
        let greenTotal : int ref = ref (0) in ();
        let blueTotal : int ref = ref (0) in ();
        for indexY = 0 to ((Obj.magic bufferedImage)#getHeight ()) - 1 do
            for indexX = 0 to ((Obj.magic bufferedImage)#getWidth ()) - 1 do
                let keyInteger : int ref = ref ((((Obj.magic bufferedImage)#getRGB (indexX, indexY)))) in ();
                let colorCacheable : ColorCacheable.colorCacheable ref = ref (((Obj.magic ((ColorCacheFactory.getInstance ())#get (!keyInteger))) :> ColorCacheable.colorCacheable)) in ();
                let color : Obj.t ref = ref ((Obj.repr ((!colorCacheable)#getColor ()))) in ();
                ignore (processColorRangeResults ((Obj.magic !imageAnalysisResults), (Obj.magic colorRangeInterface), (Obj.magic !color)));
                ignore (processImageColorResults (((Obj.magic (!imageAnalysisResults))#getImageColorResults ()), (Obj.magic colorRangeInterface), (Obj.magic !color)));
                redTotal := (!redTotal + ((Obj.magic (!color))#getRed ()));
                greenTotal := (!greenTotal + ((Obj.magic (!color))#getGreen ()));
                blueTotal := (!blueTotal + ((Obj.magic (!color))#getBlue ()))
            done
        done;
        let totalPixels : int ref = ref ((((Obj.magic (!imageAnalysisResults))#getImageColorRangeResults ())#getTotalPixelsChecked ())) in ();
        let colorAverage : Obj.t ref = ref ((Obj.repr (((Obj.magic (!imageAnalysisResults))#getImageColorResults ())#getColorAverage ()))) in ();
        ignore ((Obj.magic (!colorAverage))#setAvgRed (((float_of_int (!redTotal)) /. (float_of_int (!totalPixels)))));
        ignore ((Obj.magic (!colorAverage))#setAvgGreen (((float_of_int (!greenTotal)) /. (float_of_int (!totalPixels)))));
        ignore ((Obj.magic (!colorAverage))#setAvgBlue (((float_of_int (!blueTotal)) /. (float_of_int (!totalPixels)))));
        (Obj.magic ((Obj.magic !imageAnalysisResults)))
        end [@@warning "-20"]
let () = java_register_static "ImageAnalysis.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))
let () = java_register_static "ImageAnalysis.process" (fun arguments -> Obj.repr (process (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new imageAnalysis ())))


