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
(* package org.allbinary.media.image.comparison *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.awt.image.BufferedImage *)
(* import org.allbinary.input.automation.ImageOutputData *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.java.number.LongUtil *)
(* import org.allbinary.logic.string.StringMaker *)
(* import org.allbinary.logic.util.cache.AutomaticCacheInterface *)
(* import org.allbinary.logic.visual.media.MediaDataFactory *)
(* import org.allbinary.media.image.ImagePersistanceUtil *)
(* import org.allbinary.media.image.cache.BufferedImageCacheable *)
(* import org.allbinary.media.image.io.ImageIOInterface *)
(* import org.allbinary.string.CommonStrings *)

let rOOT_NAME : string = "_Changed_"
let get_rOOT_NAME () = rOOT_NAME
let () = java_register_static "ComparisonImageInputOutput.get_rOOT_NAME" (fun _ -> Obj.repr (get_rOOT_NAME ()))
class comparisonImageInputOutput () =
  object (self)
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    
    

    method save_j1 ((frame : int)) : unit =
        begin
        let commonStrings : CommonStrings.commonStrings ref = ref (((CommonStrings.getInstance ()) :> CommonStrings.commonStrings)) in ();
        if (frame > 0) then begin
            let imageComparisonResultFrameCacheable : ImageComparisonResultFrameCacheable.imageComparisonResultFrameCacheable ref = ref (((Obj.magic (((Obj.magic (ImageComparisonResultCacheSingleton.getInstance ())))#get (frame))) :> ImageComparisonResultFrameCacheable.imageComparisonResultFrameCacheable)) in ();
            if ((Obj.repr (!imageComparisonResultFrameCacheable)) != (Obj.repr ((Obj.magic 0)))) then begin
                let imageComparisonResult : ImageComparisonResult.imageComparisonResult ref = ref ((((!imageComparisonResultFrameCacheable)#getImageComparisonResult ()) :> ImageComparisonResult.imageComparisonResult)) in ();
                (self#save_j2 (!imageComparisonResult, ((!imageComparisonResultFrameCacheable)#getFrame ())))
            end else begin
                ignore ((Obj.magic logUtil)#putF (("Comparison Results Not Available for Output: " ^ java_string_of (Obj.repr (frame))), (Obj.magic self), (!commonStrings)#sAVE))
            end
        end else begin
            ignore ((Obj.magic logUtil)#putF (("No Comparison Results: for first frame: " ^ java_string_of (Obj.repr (frame))), (Obj.magic self), (!commonStrings)#sAVE))
        end
        end
    

    method save : 'any1. 'any1 * int -> unit = fun (imageComparisonResult, (frame : int)) ->
        let imageComparisonResult = Obj.repr imageComparisonResult in
        begin
        let commonStrings : CommonStrings.commonStrings ref = ref (((CommonStrings.getInstance ()) :> CommonStrings.commonStrings)) in ();
        let filePathStringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
        ignore ((!filePathStringBuffer)#append ((ImageOutputData.get_sAVE_PATH ())));
        ignore ((!filePathStringBuffer)#append ((LongUtil.fillIn ((string_of_int frame)))));
        ignore ((!filePathStringBuffer)#append (rOOT_NAME));
        let filePathStringBuffer1 : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
        ignore ((!filePathStringBuffer1)#append ((java_string_of (Obj.repr (!filePathStringBuffer)))));
        ignore ((!filePathStringBuffer1)#append ("_1"));
        ignore ((!filePathStringBuffer1)#append (((MediaDataFactory.getInstance ())#jPG#getExtension ())));
        let filePath1 : string ref = ref ((java_string_of (Obj.repr (!filePathStringBuffer1)))) in ();
        let filePathStringBuffer2 : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
        ignore ((!filePathStringBuffer2)#append ((java_string_of (Obj.repr (!filePathStringBuffer)))));
        ignore ((!filePathStringBuffer2)#append ("_2"));
        ignore ((!filePathStringBuffer2)#append (((MediaDataFactory.getInstance ())#jPG#getExtension ())));
        let filePath2 : string ref = ref ((java_string_of (Obj.repr (!filePathStringBuffer2)))) in ();
        let bufferedImageCacheables : BufferedImageCacheable.bufferedImageCacheable array ref = ref ((ChangedPixelsUtil.generateBufferedImageChacheables ((Obj.magic imageComparisonResult)))) in ();
        ignore ((Obj.magic logUtil)#putF (("Comparison Image File Path 1: " ^ !filePath1), (Obj.magic self), (!commonStrings)#sAVE));
        ignore ((Obj.magic logUtil)#putF (("Comparison Image File Path 2: " ^ !filePath2), (Obj.magic self), (!commonStrings)#sAVE));
        let bufferedImageArray : Obj.t ref = ref ((Obj.repr (Array.make (2) (Obj.magic 0)))) in ();
        (Obj.magic !bufferedImageArray).(0) <- (!bufferedImageCacheables.(0)#getBufferedImage ());
        (Obj.magic !bufferedImageArray).(1) <- (!bufferedImageCacheables.(1)#getBufferedImage ());
        let imagePersistanceUtil : ImagePersistanceUtil.imagePersistanceUtil ref = ref (((ImagePersistanceUtil.getInstance ()) :> ImagePersistanceUtil.imagePersistanceUtil)) in ();
        ignore ((!imagePersistanceUtil)#saveWithImageIO_j2_String_BufferedImage (!filePath1, (Obj.magic !bufferedImageArray).(0)));
        ignore ((!imagePersistanceUtil)#saveWithImageIO_j2_String_BufferedImage (!filePath2, (Obj.magic !bufferedImageArray).(1)))
        end [@@warning "-20"]

    method save_j2 : 'any1. 'any1 * int -> unit = fun (imageComparisonResult, (frame : int)) ->
        let imageComparisonResult = Obj.repr imageComparisonResult in
        begin
        let commonStrings : CommonStrings.commonStrings ref = ref (((CommonStrings.getInstance ()) :> CommonStrings.commonStrings)) in ();
        let filePathStringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
        ignore ((!filePathStringBuffer)#append ((ImageOutputData.get_sAVE_PATH ())));
        ignore ((!filePathStringBuffer)#append ((LongUtil.fillIn ((string_of_int frame)))));
        ignore ((!filePathStringBuffer)#append (rOOT_NAME));
        let filePathStringBuffer1 : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
        ignore ((!filePathStringBuffer1)#append ((java_string_of (Obj.repr (!filePathStringBuffer)))));
        ignore ((!filePathStringBuffer1)#append ("_1"));
        ignore ((!filePathStringBuffer1)#append (((MediaDataFactory.getInstance ())#jPG#getExtension ())));
        let filePath1 : string ref = ref ((java_string_of (Obj.repr (!filePathStringBuffer1)))) in ();
        let filePathStringBuffer2 : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
        ignore ((!filePathStringBuffer2)#append ((java_string_of (Obj.repr (!filePathStringBuffer)))));
        ignore ((!filePathStringBuffer2)#append ("_2"));
        ignore ((!filePathStringBuffer2)#append (((MediaDataFactory.getInstance ())#jPG#getExtension ())));
        let filePath2 : string ref = ref ((java_string_of (Obj.repr (!filePathStringBuffer2)))) in ();
        let bufferedImageCacheables : BufferedImageCacheable.bufferedImageCacheable array ref = ref ((ChangedPixelsUtil.generateBufferedImageChacheables ((Obj.magic imageComparisonResult)))) in ();
        ignore ((Obj.magic logUtil)#putF (("Comparison Image File Path 1: " ^ !filePath1), (Obj.magic self), (!commonStrings)#sAVE));
        ignore ((Obj.magic logUtil)#putF (("Comparison Image File Path 2: " ^ !filePath2), (Obj.magic self), (!commonStrings)#sAVE));
        let bufferedImageArray : Obj.t ref = ref ((Obj.repr (Array.make (2) (Obj.magic 0)))) in ();
        (Obj.magic !bufferedImageArray).(0) <- (!bufferedImageCacheables.(0)#getBufferedImage ());
        (Obj.magic !bufferedImageArray).(1) <- (!bufferedImageCacheables.(1)#getBufferedImage ());
        let imagePersistanceUtil : ImagePersistanceUtil.imagePersistanceUtil ref = ref (((ImagePersistanceUtil.getInstance ()) :> ImagePersistanceUtil.imagePersistanceUtil)) in ();
        ignore ((!imagePersistanceUtil)#saveWithImageIO_j2_String_BufferedImage (!filePath1, (Obj.magic !bufferedImageArray).(0)));
        ignore ((!imagePersistanceUtil)#saveWithImageIO_j2_String_BufferedImage (!filePath2, (Obj.magic !bufferedImageArray).(1)))
        end [@@warning "-20"]

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.media.image.comparison.ComparisonImageInputOutput"
  end [@@warning "-20"]
let () = java_register_constructor "ComparisonImageInputOutput" (fun arguments -> Obj.repr (new comparisonImageInputOutput (Obj.obj arguments)))


