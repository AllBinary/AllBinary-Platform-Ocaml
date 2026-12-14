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
(* package views.admin.inventory *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.business.context.modules.storefront.StoreFrontFactory *)
(* import org.allbinary.business.context.modules.storefront.StoreFrontInterface *)
(* import org.allbinary.business.user.commerce.inventory.item.BasicItemData *)
(* import org.allbinary.business.user.commerce.inventory.item.BasicItemValidation *)
(* import org.allbinary.business.user.commerce.money.MoneyException *)
(* import org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory *)
(* import org.allbinary.globals.GLOBALS2 *)
(* import org.allbinary.globals.URLGLOBALS *)
(* import org.allbinary.logic.communication.http.file.upload.HttpFileUploadUtil *)
(* import org.allbinary.logic.communication.http.file.upload.media.UploadMediaSingleton *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.control.validate.ValidationComponentInterface *)
(* import org.allbinary.logic.io.file.AbFile *)
(* import org.allbinary.logic.io.file.FileData *)
(* import org.allbinary.logic.io.path.AbPathData *)
(* import org.allbinary.logic.string.StringMaker *)
(* import org.allbinary.logic.string.StringUtil *)
(* import org.allbinary.logic.string.StringValidationUtil *)
(* import org.allbinary.logic.visual.transform.info.TransformInfoInterface *)
(* import org.allbinary.string.CommonLabels *)
(* import org.apache.commons.fileupload.FileItem *)
(* import org.w3c.dom.Document *)
(* import org.w3c.dom.Node *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

let aDDPRODUCT : string = "Add Product"
let get_aDDPRODUCT () = aDDPRODUCT
let () = java_register_static "AddFileValidationView.get_aDDPRODUCT" (fun _ -> Obj.repr (get_aDDPRODUCT ()))
let nEXTSTEP : string = ((CommonLabels.getInstance ())#nEXT ^ " Step")
let get_nEXTSTEP () = nEXTSTEP
let () = java_register_static "AddFileValidationView.get_nEXTSTEP" (fun _ -> Obj.repr (get_nEXTSTEP ()))
class addFileValidationView ((transformInfoInterface_arg : TransformInfoInterface.transformInfoInterface)) =
  object (self)
    inherit InventoryItemView.inventoryItemView (transformInfoInterface_arg) as super
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable basicItemData : BasicItemData.basicItemData = (Obj.magic 0)
    method basicItemData = basicItemData
    method set_basicItemData value' = basicItemData <- value'
    
    

    method isValid_j0 () : bool =
        try
        begin
        (try
            let command : string ref = ref ((Obj.magic ((self#getRequestHashMap ())#get ((GLOBALS2.get_aDMINCOMMAND ()))))) in ();
            if (((StringValidationUtil.getInstance ())#isEmpty (!command)) || ((((String.compare (!command) (aDDPRODUCT)) != 0) && ((String.compare (!command) (nEXTSTEP)) != 0)))) then begin
                if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
                    let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
                    ignore ((!stringBuffer)#append ("Invalid AdminCommand: "));
                    ignore ((!stringBuffer)#append (!command));
                    ignore ((!stringBuffer)#append (" must be: "));
                    ignore ((!stringBuffer)#append (aDDPRODUCT));
                    ignore ((!stringBuffer)#append (" or "));
                    ignore ((!stringBuffer)#append (nEXTSTEP));
                    ignore ((Obj.magic logUtil)#putF ((java_string_of (Obj.repr (!stringBuffer))), (Obj.magic self), (self#commonStrings)#iS_VALID))
                end;
                raise (Java_return (Obj.repr (false)))
            end;
            let basicItemValidation : BasicItemValidation.basicItemValidation ref = ref (((new BasicItemValidation.basicItemValidation ((self#itemInterface))) :> BasicItemValidation.basicItemValidation)) in ();
            if ((Obj.repr ((!basicItemValidation)#isValid ())) == (Obj.repr false)) then begin
                if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
                    ignore ((Obj.magic logUtil)#putF (((!basicItemValidation)#validationInfo ()), (Obj.magic self), (self#commonStrings)#iS_VALID))
                end;
                raise (Java_return (Obj.repr (false)))
            end;
            let storeFrontInterface : StoreFrontInterface.storeFrontInterface ref = ref (((StoreFrontFactory.getInstance (((self#getWeblisketSession ())#getStoreName ()))) :> StoreFrontInterface.storeFrontInterface)) in ();
            ignore ((self#itemInterface)#setCategory ((((!storeFrontInterface)#getCategoryPath ()) ^ java_string_of (Obj.repr (((self#itemInterface)#getCategory ()))))));
            let fullCategory : string ref = ref ((java_string_of (Obj.repr ((((new StringMaker.stringMaker ())#append ((URLGLOBALS.getWebappPath ())))#append (((!storeFrontInterface)#getCurrentHostNamePath ())))#append (((self#itemInterface)#getCategory ())))))) in ();
            let categoryFile : Obj.t ref = ref ((Obj.repr (Obj.magic (java_call_static "AbFile.createAbFile" (Obj.repr (!fullCategory)))))) in ();
            if (not ((Obj.magic (!categoryFile))#isDirectory ())) then begin
                if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
                    ignore ((Obj.magic logUtil)#putF (("Category Does Not Exist: " ^ !fullCategory), (Obj.magic self), (self#commonStrings)#iS_VALID))
                end;
                raise (Java_return (Obj.repr (false)))
            end;
            if ((Obj.repr ((((InventoryEntityFactory.getInstance ())#getInventoryEntityInstance ())#getItem (((self#itemInterface)#getId ()))))) != (Obj.repr ((Obj.magic 0)))) then begin
                if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
                    ignore ((Obj.magic logUtil)#putF ("Item Already Exists", (Obj.magic self), (self#commonStrings)#iS_VALID))
                end;
                raise (Java_return (Obj.repr (false)))
            end;
            let imageFileItemObject : Obj.t ref = ref ((Obj.repr ((self#getRequestHashMap ())#get (basicItemData#iMAGE)))) in ();
            if ((HttpFileUploadUtil.getInstance ())#isValid (!imageFileItemObject)) then begin
                let fileItem : Obj.t ref = ref ((Obj.repr (Obj.magic !imageFileItemObject))) in ();
                let fileName : string ref = ref (((Obj.magic (!fileItem))#getName ())) in ();
                let size : int ref = ref (((Obj.magic (!fileItem))#getSize ())) in ();
                ignore (HttpFileUploadUtil.log_j1_FileItem ((Obj.magic !fileItem)));
                if ((Obj.repr (self#isValid_j2 (!fileName, !size))) == (Obj.repr false)) then begin
                    raise (Java_return (Obj.repr (false)))
                end
            end;
            true
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEWERROR)) then begin
                ignore ((Obj.magic logUtil)#put ("Exception in validation", (Obj.magic self), (self#commonStrings)#iS_VALID, e))
            end;
            false
        end)
        end
        with Java_return value -> Obj.obj value [@@warning "-7"]
    

    method toValidationInfoDoc : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic 0)))
        end [@@warning "-7"]
    

    method toValidationInfoNode : 'any1 'return. 'any1 -> 'return = fun (_document) ->
        begin
        (Obj.magic ((Obj.magic 0)))
        end [@@warning "-7-20"]
    

    method validationInfo_j0 () : string =
        try
        begin
        (try
            let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
            let command : string ref = ref ((Obj.magic ((self#getRequestHashMap ())#get ((GLOBALS2.get_aDMINCOMMAND ()))))) in ();
            if (((StringValidationUtil.getInstance ())#isEmpty (!command)) || ((((String.compare (!command) (aDDPRODUCT)) != 0) && ((String.compare (!command) (nEXTSTEP)) != 0)))) then begin
                raise (Java_return (Obj.repr ((StringUtil.getInstance ())#eMPTY_STRING)))
            end;
            let basicItemValidation : BasicItemValidation.basicItemValidation ref = ref (((new BasicItemValidation.basicItemValidation ((self#itemInterface))) :> BasicItemValidation.basicItemValidation)) in ();
            if ((Obj.repr ((!basicItemValidation)#isValid ())) == (Obj.repr false)) then begin
                ignore ((!stringBuffer)#append (((!basicItemValidation)#validationInfo ())));
                ignore ((!stringBuffer)#append ("<br/>"))
            end;
            let storeFrontInterface : StoreFrontInterface.storeFrontInterface ref = ref (((StoreFrontFactory.getInstance (((self#getWeblisketSession ())#getStoreName ()))) :> StoreFrontInterface.storeFrontInterface)) in ();
            let fullCategory : string ref = ref ((java_string_of (Obj.repr ((((new StringMaker.stringMaker ())#append ((URLGLOBALS.getWebappPath ())))#append (((!storeFrontInterface)#getCurrentHostNamePath ())))#append (((self#itemInterface)#getCategory ())))))) in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
                ignore ((Obj.magic logUtil)#putF (("Category: " ^ !fullCategory), (Obj.magic self), "validationInfo()"))
            end;
            let categoryFile : Obj.t ref = ref ((Obj.repr (Obj.magic (java_call_static "AbFile.createAbFile" (Obj.repr (!fullCategory)))))) in ();
            if (not ((Obj.magic (!categoryFile))#isDirectory ())) then begin
                ignore ((!stringBuffer)#append ("Category "));
                ignore ((!stringBuffer)#append (((self#itemInterface)#getCategory ())));
                ignore ((!stringBuffer)#append (" does not exist.<br />"))
            end;
            (try
                if ((Obj.repr ((((InventoryEntityFactory.getInstance ())#getInventoryEntityInstance ())#getItem (((self#itemInterface)#getId ()))))) != (Obj.repr ((Obj.magic 0)))) then begin
                    ignore ((!stringBuffer)#append ("Id is already in use. Refresh the page for a valid id.<br/>"))
                end
            with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
                if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
                    ignore ((Obj.magic logUtil)#putF ("Existing Item With MoneyException", (Obj.magic self), "validationInfo()"))
                end
            end);
            let anyType : Obj.t ref = ref ((Obj.repr ((self#getRequestHashMap ())#get (basicItemData#iMAGE)))) in ();
            if ((HttpFileUploadUtil.getInstance ())#isValid (!anyType)) then begin
                let fileItem : Obj.t ref = ref ((Obj.repr (Obj.magic !anyType))) in ();
                let fileName : string ref = ref (((Obj.magic (!fileItem))#getName ())) in ();
                let fileItemFieldName : string ref = ref (((Obj.magic (!fileItem))#getFieldName ())) in ();
                let size : int ref = ref (((Obj.magic (!fileItem))#getSize ())) in ();
                ignore (self#validationInfo_j4 (!stringBuffer, !fileName, !fileItemFieldName, !size))
            end;
            (java_string_of (Obj.repr (!stringBuffer)))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEWERROR)) then begin
                ignore ((Obj.magic logUtil)#put ("Failed to generate validation error info", (Obj.magic self), "validationInfo()", e))
            end;
            "Error Getting Validation Info"
        end)
        end
        with Java_return value -> Obj.obj value [@@warning "-7"]
    

    method isValid ((fileName : string), (size : int)) : bool =
        try
        begin
        let fileData : FileData.fileData ref = ref (((FileData.getInstance ()) :> FileData.fileData)) in ();
        if (size > (!fileData)#mINIMAGEFILESIZE) then begin
            if (size < (!fileData)#mAXIMAGEFILESIZE) then begin
                if (not ((StringValidationUtil.getInstance ())#isValidRequired (fileName, (!fileData)#mINLEN, (!fileData)#mAXLEN))) then begin
                    raise (Java_return (Obj.repr (false)))
                end else begin
                    let pathData : Obj.t ref = ref ((Obj.repr (Obj.magic (java_call_static "AbPathData.getInstance" (Obj.repr ()))))) in ();
                    let extension : string ref = ref (((Obj.magic (!pathData))#getExtension (fileName))) in ();
                    let uploadMedia : UploadMediaSingleton.uploadMediaSingleton ref = ref (((UploadMediaSingleton.getInstance ()) :> UploadMediaSingleton.uploadMediaSingleton)) in ();
                    if ((not ((!uploadMedia)#isWriterSupported (!extension))) && (not ((!uploadMedia)#isReaderSupported (!extension)))) then begin
                        raise (Java_return (Obj.repr (false)))
                    end
                end
            end else begin
                if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
                    let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
                    ignore ((!stringBuffer)#append ("File Size To Large: "));
                    ignore ((!stringBuffer)#appendlong (size));
                    ignore ((!stringBuffer)#append (">"));
                    ignore ((!stringBuffer)#appendint ((!fileData)#mAXIMAGEFILESIZE));
                    ignore ((Obj.magic logUtil)#putF ((java_string_of (Obj.repr (!stringBuffer))), (Obj.magic self), (self#commonStrings)#iS_VALID))
                end;
                raise (Java_return (Obj.repr (false)))
            end;
            ignore (self#processImageFiles ())
        end else begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
                let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
                ignore ((!stringBuffer)#append ("File Size To Small: "));
                ignore ((!stringBuffer)#appendlong (size));
                ignore ((!stringBuffer)#append (">"));
                ignore ((!stringBuffer)#appendint ((!fileData)#mINIMAGEFILESIZE));
                ignore ((Obj.magic logUtil)#putF ((java_string_of (Obj.repr (!stringBuffer))), (Obj.magic self), (self#commonStrings)#iS_VALID))
            end;
            raise (Java_return (Obj.repr (false)))
        end;
        true
        end
        with Java_return value -> Obj.obj value [@@warning "-7"]

    method isValid_j2 ((fileName : string), (size : int)) : bool =
        try
        begin
        let fileData : FileData.fileData ref = ref (((FileData.getInstance ()) :> FileData.fileData)) in ();
        if (size > (!fileData)#mINIMAGEFILESIZE) then begin
            if (size < (!fileData)#mAXIMAGEFILESIZE) then begin
                if (not ((StringValidationUtil.getInstance ())#isValidRequired (fileName, (!fileData)#mINLEN, (!fileData)#mAXLEN))) then begin
                    raise (Java_return (Obj.repr (false)))
                end else begin
                    let pathData : Obj.t ref = ref ((Obj.repr (Obj.magic (java_call_static "AbPathData.getInstance" (Obj.repr ()))))) in ();
                    let extension : string ref = ref (((Obj.magic (!pathData))#getExtension (fileName))) in ();
                    let uploadMedia : UploadMediaSingleton.uploadMediaSingleton ref = ref (((UploadMediaSingleton.getInstance ()) :> UploadMediaSingleton.uploadMediaSingleton)) in ();
                    if ((not ((!uploadMedia)#isWriterSupported (!extension))) && (not ((!uploadMedia)#isReaderSupported (!extension)))) then begin
                        raise (Java_return (Obj.repr (false)))
                    end
                end
            end else begin
                if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
                    let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
                    ignore ((!stringBuffer)#append ("File Size To Large: "));
                    ignore ((!stringBuffer)#appendlong (size));
                    ignore ((!stringBuffer)#append (">"));
                    ignore ((!stringBuffer)#appendint ((!fileData)#mAXIMAGEFILESIZE));
                    ignore ((Obj.magic logUtil)#putF ((java_string_of (Obj.repr (!stringBuffer))), (Obj.magic self), (self#commonStrings)#iS_VALID))
                end;
                raise (Java_return (Obj.repr (false)))
            end;
            ignore (self#processImageFiles ())
        end else begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
                let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
                ignore ((!stringBuffer)#append ("File Size To Small: "));
                ignore ((!stringBuffer)#appendlong (size));
                ignore ((!stringBuffer)#append (">"));
                ignore ((!stringBuffer)#appendint ((!fileData)#mINIMAGEFILESIZE));
                ignore ((Obj.magic logUtil)#putF ((java_string_of (Obj.repr (!stringBuffer))), (Obj.magic self), (self#commonStrings)#iS_VALID))
            end;
            raise (Java_return (Obj.repr (false)))
        end;
        true
        end
        with Java_return value -> Obj.obj value [@@warning "-7"]
    

    method validationInfo : 'any1. 'any1 * string * string * int -> unit = fun (stringBuffer, (fileName : string), (fileItemFieldName : string), (size : int)) ->
        let stringBuffer = Obj.repr stringBuffer in
        begin
        let fileData : FileData.fileData ref = ref (((FileData.getInstance ()) :> FileData.fileData)) in ();
        if (size > (!fileData)#mINIMAGEFILESIZE) then begin
            if ((String.compare fileItemFieldName (basicItemData#iMAGE)) == 0) then begin
                if (size < (!fileData)#mAXIMAGEFILESIZE) then begin
                    if (not ((StringValidationUtil.getInstance ())#isValidRequired (fileName, (!fileData)#mINLEN, (!fileData)#mAXLEN))) then begin
                        ignore ((Obj.magic stringBuffer)#append ("FileName must be >"));
                        ignore ((Obj.magic stringBuffer)#appendint ((!fileData)#mINLEN));
                        ignore ((Obj.magic stringBuffer)#append (" and <"));
                        ignore ((Obj.magic stringBuffer)#appendint ((!fileData)#mAXLEN));
                        ignore ((Obj.magic stringBuffer)#append ("<br/>"))
                    end else begin
                        let pathData : Obj.t ref = ref ((Obj.repr (Obj.magic (java_call_static "AbPathData.getInstance" (Obj.repr ()))))) in ();
                        let extension : string ref = ref (((Obj.magic (!pathData))#getExtension (fileName))) in ();
                        let uploadMedia : UploadMediaSingleton.uploadMediaSingleton ref = ref (((UploadMediaSingleton.getInstance ()) :> UploadMediaSingleton.uploadMediaSingleton)) in ();
                        if ((not ((!uploadMedia)#isWriterSupported (!extension))) && (not ((!uploadMedia)#isReaderSupported (!extension)))) then begin
                            ignore ((Obj.magic stringBuffer)#append ("Image type: "));
                            ignore ((Obj.magic stringBuffer)#append (!extension));
                            ignore ((Obj.magic stringBuffer)#append (" not supported.<br />"))
                        end
                    end
                end else begin
                    ignore ((Obj.magic stringBuffer)#append ("Image File Is To Large. "));
                    ignore ((Obj.magic stringBuffer)#appendint ((!fileData)#mINIMAGEFILESIZE));
                    ignore ((Obj.magic stringBuffer)#append (" < > "));
                    ignore ((Obj.magic stringBuffer)#appendint ((!fileData)#mAXIMAGEFILESIZE));
                    ignore ((Obj.magic stringBuffer)#append ("<br/>"))
                end
            end
        end else begin
            ignore ((Obj.magic stringBuffer)#append ("Image File Is To Small. "));
            ignore ((Obj.magic stringBuffer)#appendint ((!fileData)#mINIMAGEFILESIZE));
            ignore ((Obj.magic stringBuffer)#append (" < > "));
            ignore ((Obj.magic stringBuffer)#appendint ((!fileData)#mAXIMAGEFILESIZE));
            ignore ((Obj.magic stringBuffer)#append ("<br/>"))
        end
        end [@@warning "-7-20"]

    method validationInfo_j4 : 'any1. 'any1 * string * string * int -> unit = fun (stringBuffer, (fileName : string), (fileItemFieldName : string), (size : int)) ->
        let stringBuffer = Obj.repr stringBuffer in
        begin
        let fileData : FileData.fileData ref = ref (((FileData.getInstance ()) :> FileData.fileData)) in ();
        if (size > (!fileData)#mINIMAGEFILESIZE) then begin
            if ((String.compare fileItemFieldName (basicItemData#iMAGE)) == 0) then begin
                if (size < (!fileData)#mAXIMAGEFILESIZE) then begin
                    if (not ((StringValidationUtil.getInstance ())#isValidRequired (fileName, (!fileData)#mINLEN, (!fileData)#mAXLEN))) then begin
                        ignore ((Obj.magic stringBuffer)#append ("FileName must be >"));
                        ignore ((Obj.magic stringBuffer)#appendint ((!fileData)#mINLEN));
                        ignore ((Obj.magic stringBuffer)#append (" and <"));
                        ignore ((Obj.magic stringBuffer)#appendint ((!fileData)#mAXLEN));
                        ignore ((Obj.magic stringBuffer)#append ("<br/>"))
                    end else begin
                        let pathData : Obj.t ref = ref ((Obj.repr (Obj.magic (java_call_static "AbPathData.getInstance" (Obj.repr ()))))) in ();
                        let extension : string ref = ref (((Obj.magic (!pathData))#getExtension (fileName))) in ();
                        let uploadMedia : UploadMediaSingleton.uploadMediaSingleton ref = ref (((UploadMediaSingleton.getInstance ()) :> UploadMediaSingleton.uploadMediaSingleton)) in ();
                        if ((not ((!uploadMedia)#isWriterSupported (!extension))) && (not ((!uploadMedia)#isReaderSupported (!extension)))) then begin
                            ignore ((Obj.magic stringBuffer)#append ("Image type: "));
                            ignore ((Obj.magic stringBuffer)#append (!extension));
                            ignore ((Obj.magic stringBuffer)#append (" not supported.<br />"))
                        end
                    end
                end else begin
                    ignore ((Obj.magic stringBuffer)#append ("Image File Is To Large. "));
                    ignore ((Obj.magic stringBuffer)#appendint ((!fileData)#mINIMAGEFILESIZE));
                    ignore ((Obj.magic stringBuffer)#append (" < > "));
                    ignore ((Obj.magic stringBuffer)#appendint ((!fileData)#mAXIMAGEFILESIZE));
                    ignore ((Obj.magic stringBuffer)#append ("<br/>"))
                end
            end
        end else begin
            ignore ((Obj.magic stringBuffer)#append ("Image File Is To Small. "));
            ignore ((Obj.magic stringBuffer)#appendint ((!fileData)#mINIMAGEFILESIZE));
            ignore ((Obj.magic stringBuffer)#append (" < > "));
            ignore ((Obj.magic stringBuffer)#appendint ((!fileData)#mAXIMAGEFILESIZE));
            ignore ((Obj.magic stringBuffer)#append ("<br/>"))
        end
        end [@@warning "-7-20"]
    

    method getTransformInfoInterface : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((super#getTransformInfoInterface ())))
        end [@@warning "-7"]

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        basicItemData <- ((BasicItemData.getInstance ()) :> BasicItemData.basicItemData);
        ();
        (* super(...) is the inherit clause *) ()
      end
    method jvmBinaryClassName () = "views.admin.inventory.AddFileValidationView"
  end [@@warning "-20"]
let () = java_register_constructor "AddFileValidationView" (fun arguments -> Obj.repr (new addFileValidationView (Obj.obj arguments)))


