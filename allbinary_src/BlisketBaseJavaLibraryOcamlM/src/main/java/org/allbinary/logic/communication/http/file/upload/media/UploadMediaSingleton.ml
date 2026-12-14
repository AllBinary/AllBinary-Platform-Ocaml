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
(* package org.allbinary.logic.communication.http.file.upload.media *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.util.HashMap *)
(* import java.util.Set *)
(* import org.allbinary.logic.StdUtil *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.string.StringMaker *)
(* import org.allbinary.logic.visual.media.MediaData *)
(* import org.allbinary.logic.visual.media.MediaIOUtil *)
(* import org.allbinary.logic.visual.media.MediaTypeData *)
(* import org.allbinary.string.CommonStrings *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

let uploadMedia : Obj.t ref = ref ((Obj.repr (Obj.magic 0)))
let get_uploadMedia () = Obj.magic !uploadMedia
let set_uploadMedia value' = uploadMedia := Obj.repr value'
let () = java_register_static "UploadMediaSingleton.get_uploadMedia" (fun _ -> Obj.repr (get_uploadMedia ()))
let () = java_register_static "UploadMediaSingleton.set_uploadMedia" (fun value' -> set_uploadMedia (Obj.obj value'); Obj.repr ())
class uploadMediaSingleton () =
  object (self)
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable commonStrings : CommonStrings.commonStrings = (Obj.magic 0)
    method commonStrings = commonStrings
    method set_commonStrings value' = commonStrings <- value'
    val mutable readerFileTypesHashMap : java_hash_map = (Obj.magic 0)
    method readerFileTypesHashMap = readerFileTypesHashMap
    method set_readerFileTypesHashMap value' = readerFileTypesHashMap <- value'
    val mutable writerFileTypesHashMap : java_hash_map = (Obj.magic 0)
    method writerFileTypesHashMap = writerFileTypesHashMap
    method set_writerFileTypesHashMap value' = writerFileTypesHashMap <- value'
    
    

    method isReaderSupported ((mediaFileType : string)) : bool =
        begin
        (readerFileTypesHashMap#containsKey (mediaFileType))
        end
    

    method isWriterSupported ((mediaFileType : string)) : bool =
        begin
        (readerFileTypesHashMap#containsKey (mediaFileType))
        end
    

    method isSupported ((mediaFileType : string)) : bool =
        begin
        ((self#isReaderSupported (mediaFileType)) && (self#isWriterSupported (mediaFileType)))
        end
    

    method isMedia ((mediaFileType : string), (aMediaType : string)) : bool =
        begin
        ((self#isReaderMedia (mediaFileType, aMediaType)) && (self#isWriterMedia (mediaFileType, aMediaType)))
        end

    method isMedia_j2 ((mediaFileType : string), (aMediaType : string)) : bool =
        begin
        ((self#isReaderMedia (mediaFileType, aMediaType)) && (self#isWriterMedia (mediaFileType, aMediaType)))
        end
    

    method isReaderMedia ((mediaFileType : string), (aMediaType : string)) : bool =
        begin
        (self#isMedia_j3 (mediaFileType, aMediaType, readerFileTypesHashMap))
        end
    

    method isWriterMedia ((mediaFileType : string), (aMediaType : string)) : bool =
        begin
        (self#isMedia_j3 (mediaFileType, aMediaType, writerFileTypesHashMap))
        end
    

    method isMedia_j3 ((mediaFileType : string), (aMediaType : string), (hashMap : java_hash_map)) : bool =
        try
        begin
        if (hashMap#containsKey (mediaFileType)) then begin
            let mediaType : string ref = ref ((Obj.magic (hashMap#get (mediaFileType)))) in ();
            if ((String.compare (!mediaType) (aMediaType)) == 0) then begin
                raise (Java_return (Obj.repr (true)))
            end else begin
                raise (Java_return (Obj.repr (false)))
            end
        end else begin
            raise (Java_return (Obj.repr (false)))
        end
        end
        with Java_return value -> Obj.obj value

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        commonStrings <- ((CommonStrings.getInstance ()) :> CommonStrings.commonStrings);
        ();
        readerFileTypesHashMap <- ((Obj.magic (Allbinary_java_null.java_non_null "StdUtil.getInstance" (java_call_static "StdUtil.getInstance" (Obj.repr ()))))#createHashMap ());
        writerFileTypesHashMap <- ((Obj.magic (Allbinary_java_null.java_non_null "StdUtil.getInstance" (java_call_static "StdUtil.getInstance" (Obj.repr ()))))#createHashMap ());
        let hashMap : java_hash_map ref = ref (((MediaData.toHashMap ()) :> java_hash_map)) in ();
        let set : Obj.t ref = ref ((Obj.repr ((!hashMap)#keySet ()))) in ();
        let mediaDataNameArray : Obj.t array ref = ref (((Obj.magic (!set))#toArray ())) in ();
        let size : int ref = ref ((Array.length (!mediaDataNameArray))) in ();
        for index = 0 to !size - 1 do
            let mediaDataName : string ref = ref ((Obj.magic !mediaDataNameArray.(index))) in ();
            let mediaData : MediaData.mediaData ref = ref (((Obj.magic ((!hashMap)#get (!mediaDataName))) :> MediaData.mediaData)) in ();
            ignore (readerFileTypesHashMap#put (((!mediaData)#getName ()), ((!mediaData)#getType ())))
        done;
        let mediaIOUtil : Obj.t ref = ref ((Obj.repr (Obj.magic (java_call_static "MediaIOUtil.getInstance" (Obj.repr ()))))) in ();
        let rESIZABLE_MEDIA : string ref = ref ((MediaTypeData.getInstance ())#rESIZABLE_MEDIA) in ();
        let readerFileTypes : string array ref = ref (((Obj.magic (!mediaIOUtil))#getReaderFormatNames ())) in ();
        for index = 0 to (Array.length (!readerFileTypes)) - 1 do
            ignore (readerFileTypesHashMap#put (!readerFileTypes.(index), !rESIZABLE_MEDIA))
        done;
        let writerFileTypes : string array ref = ref (((Obj.magic (!mediaIOUtil))#getWriterFormatNames ())) in ();
        for index = 0 to (Array.length (!writerFileTypes)) - 1 do
            ignore (writerFileTypesHashMap#put (!writerFileTypes.(index), !rESIZABLE_MEDIA))
        done;
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#hTTPREQUEST)) then begin
            let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
            ignore ((!stringBuffer)#append ("Supported Media Readers: "));
            ignore ((!stringBuffer)#append ((java_string_of (Obj.repr readerFileTypesHashMap))));
            ignore ((!stringBuffer)#append (" Writers: "));
            ignore ((!stringBuffer)#append ((java_string_of (Obj.repr writerFileTypesHashMap))));
            ignore ((Obj.magic logUtil)#putF ((java_string_of (Obj.repr (!stringBuffer))), (Obj.magic self), commonStrings#cONSTRUCTOR))
        end
      end
    method jvmBinaryClassName () = "org.allbinary.logic.communication.http.file.upload.media.UploadMediaSingleton"
  end [@@warning "-20"]
let () = java_register_constructor "UploadMediaSingleton" (fun arguments -> Obj.repr (new uploadMediaSingleton (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        if ((Obj.repr ((Obj.magic !uploadMedia))) == (Obj.repr ((Obj.magic 0)))) then begin
            uploadMedia := Obj.repr ((new uploadMediaSingleton ()))
        end;
        (Obj.magic ((Obj.magic !uploadMedia)))
        end
let () = java_register_static "UploadMediaSingleton.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))


