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
(* package views.admin.inventory.download *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.util.HashMap *)
(* import org.allbinary.business.context.modules.storefront.StoreFrontFactory *)
(* import org.allbinary.business.context.modules.storefront.StoreFrontInterface *)
(* import org.allbinary.business.user.commerce.inventory.item.BasicItemData *)
(* import org.allbinary.business.user.commerce.inventory.item.BasicItemValidation *)
(* import org.allbinary.business.user.commerce.inventory.item.download.DownloadItemData *)
(* import org.allbinary.business.user.commerce.inventory.item.download.DownloadableItem *)
(* import org.allbinary.business.user.commerce.inventory.item.download.DownloadableItemValidation *)
(* import org.allbinary.business.user.commerce.money.MoneyException *)
(* import org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntity *)
(* import org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory *)
(* import org.allbinary.globals.GLOBALS2 *)
(* import org.allbinary.globals.URLGLOBALS *)
(* import org.allbinary.logic.communication.http.file.upload.HttpFileUploadUtil *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.control.validate.ValidationComponentInterface *)
(* import org.allbinary.logic.io.file.AbFile *)
(* import org.allbinary.logic.io.file.FileData *)
(* import org.allbinary.logic.string.StringMaker *)
(* import org.allbinary.logic.string.StringUtil *)
(* import org.allbinary.logic.string.StringValidationUtil *)
(* import org.allbinary.logic.visual.transform.info.TransformInfoInterface *)
(* import org.apache.commons.fileupload.FileItem *)
(* import org.w3c.dom.Document *)
(* import org.w3c.dom.Node *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

let aDDPRODUCT : string = "Finish"
let get_aDDPRODUCT () = aDDPRODUCT
let () = java_register_static "AddFileValidationView.get_aDDPRODUCT" (fun _ -> Obj.repr (get_aDDPRODUCT ()))
let aDDANOTHERDOWNLOADABLE : string = "Add Another"
let get_aDDANOTHERDOWNLOADABLE () = aDDANOTHERDOWNLOADABLE
let () = java_register_static "AddFileValidationView.get_aDDANOTHERDOWNLOADABLE" (fun _ -> Obj.repr (get_aDDANOTHERDOWNLOADABLE ()))
class addFileValidationView ((transformInfoInterface_arg : TransformInfoInterface.transformInfoInterface)) =
  object (self)
    inherit DownloadableInventoryItemView.downloadableInventoryItemView (transformInfoInterface_arg) as super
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
            if (((StringValidationUtil.getInstance ())#isEmpty (!command)) || ((((String.compare (!command) (aDDPRODUCT)) != 0) && ((String.compare (!command) (aDDANOTHERDOWNLOADABLE)) != 0)))) then begin
                if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
                    ignore ((Obj.magic logUtil)#putF (("Invalid AdminCommand=" ^ !command), (Obj.magic self), (self#commonStrings)#iS_VALID))
                end;
                raise (Java_return (Obj.repr (false)))
            end;
            (try
                let inventoryEntity : InventoryEntity.inventoryEntity ref = ref ((((InventoryEntityFactory.getInstance ())#getInventoryEntityInstance ()) :> InventoryEntity.inventoryEntity)) in ();
                (self#set_itemInterface) (Obj.magic (((!inventoryEntity)#getItem ((self#id)))))
            with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
                if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
                    ignore ((Obj.magic logUtil)#put ("Existing Item With MoneyException", (Obj.magic self), (self#commonStrings)#iS_VALID, e))
                end
            end);
            if ((Obj.repr ((self#itemInterface))) == (Obj.repr ((Obj.magic 0)))) then begin
                if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
                    ignore ((Obj.magic logUtil)#putF ("Item Does Not Exist", (Obj.magic self), (self#commonStrings)#iS_VALID))
                end;
                raise (Java_return (Obj.repr (false)))
            end;
            if ((Obj.repr ((new BasicItemValidation.basicItemValidation ((self#itemInterface)))#isValid ())) == (Obj.repr false)) then begin
                if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
                    ignore ((Obj.magic logUtil)#putF ("BasicItem is not valid", (Obj.magic self), (self#commonStrings)#iS_VALID))
                end;
                raise (Java_return (Obj.repr (false)))
            end;
            let storeFrontInterface : StoreFrontInterface.storeFrontInterface ref = ref (((StoreFrontFactory.getInstance (((self#getWeblisketSession ())#getStoreName ()))) :> StoreFrontInterface.storeFrontInterface)) in ();
            let fullCategory : string ref = ref ((java_string_of (Obj.repr ((((new StringMaker.stringMaker ())#append ((URLGLOBALS.getWebappPath ())))#append (((!storeFrontInterface)#getCurrentHostNamePath ())))#append (((self#itemInterface)#getCategory ())))))) in ();
            let categoryFile : Obj.t ref = ref ((Obj.repr (Obj.magic (java_call_static "AbFile.createAbFile" (Obj.repr (!fullCategory)))))) in ();
            if (not ((Obj.magic (!categoryFile))#isDirectory ())) then begin
                if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
                    ignore ((Obj.magic logUtil)#putF (("Category Does Not Exist: " ^ !fullCategory), (Obj.magic self), (self#commonStrings)#iS_VALID))
                end;
                raise (Java_return (Obj.repr (false)))
            end;
            let downloadableFileObject : Obj.t ref = ref ((Obj.repr ((self#getRequestHashMap ())#get ((DownloadItemData.get_fILE ()))))) in ();
            if ((HttpFileUploadUtil.getInstance ())#isValid (!downloadableFileObject)) then begin
                let fileItem : Obj.t ref = ref ((Obj.repr (Obj.magic !downloadableFileObject))) in ();
                let fileName : string ref = ref (((Obj.magic (!fileItem))#getName ())) in ();
                let size : int ref = ref (((Obj.magic (!fileItem))#getSize ())) in ();
                ignore (HttpFileUploadUtil.log_j1_FileItem ((Obj.magic !fileItem)));
                if ((Obj.repr (self#isValid_j2 (!fileName, !size))) == (Obj.repr false)) then begin
                    raise (Java_return (Obj.repr (false)))
                end else begin
                    ignore (self#processFile ((Obj.magic !fileItem)));
                    ignore ((self#getRequestHashMap ())#put ((DownloadItemData.get_sIZE ()), (string_of_int (!size))))
                end
            end else begin
                ignore ((self#getRequestHashMap ())#remove ((DownloadItemData.get_fILE ())))
            end;
            let licenseFileObject : Obj.t ref = ref ((Obj.repr ((self#getRequestHashMap ())#get ((DownloadItemData.get_lICENSE_FILE ()))))) in ();
            if ((HttpFileUploadUtil.getInstance ())#isValid (!licenseFileObject)) then begin
                let fileItem : Obj.t ref = ref ((Obj.repr (Obj.magic !licenseFileObject))) in ();
                let fileName : string ref = ref (((Obj.magic (!fileItem))#getName ())) in ();
                let size : int ref = ref (((Obj.magic (!fileItem))#getSize ())) in ();
                ignore (HttpFileUploadUtil.log_j1_FileItem ((Obj.magic !fileItem)));
                if ((Obj.repr (self#isValid_j2 (!fileName, !size))) == (Obj.repr false)) then begin
                    ()
                end else begin
                    ignore (self#processFile ((Obj.magic !fileItem)))
                end
            end else begin
                ignore ((self#getRequestHashMap ())#remove ((DownloadItemData.get_lICENSE_FILE ())))
            end;
            let extraFilesObject : Obj.t ref = ref ((Obj.repr ((self#getRequestHashMap ())#get ((DownloadItemData.get_eXTRA_FILES ()))))) in ();
            if ((HttpFileUploadUtil.getInstance ())#isValid (!extraFilesObject)) then begin
                let fileItem : Obj.t ref = ref ((Obj.repr (Obj.magic !extraFilesObject))) in ();
                let fileName : string ref = ref (((Obj.magic (!fileItem))#getName ())) in ();
                let size : int ref = ref (((Obj.magic (!fileItem))#getSize ())) in ();
                ignore (HttpFileUploadUtil.log_j1_FileItem ((Obj.magic !fileItem)));
                if ((Obj.repr (self#isValid_j2 (!fileName, !size))) == (Obj.repr false)) then begin
                    ()
                end else begin
                    ignore (self#processFile ((Obj.magic !fileItem)));
                    ignore (self#unzip ((Obj.magic !fileItem)))
                end
            end else begin
                ignore ((self#getRequestHashMap ())#remove ((DownloadItemData.get_eXTRA_FILES ())))
            end;
            let hashMap : java_hash_map ref = ref (((self#getRequestHashMap ()) :> java_hash_map)) in ();
            ignore ((!hashMap)#put (basicItemData#iD, ((self#itemInterface)#getId ())));
            let licenseObject : Obj.t ref = ref ((Obj.repr ((!hashMap)#get ((DownloadItemData.get_lICENSE_FILE ()))))) in ();
            if ((Obj.repr (!licenseObject)) != (Obj.repr ((Obj.magic 0)))) then begin
                ignore ((!hashMap)#put ((DownloadItemData.get_lICENSE_FILE ()), (((Obj.magic !licenseObject))#getName ())))
            end else begin
                ignore ((!hashMap)#put ((DownloadItemData.get_lICENSE_FILE ()), (StringUtil.getInstance ())#eMPTY_STRING))
            end;
            let fileObject : Obj.t ref = ref ((Obj.repr ((!hashMap)#get ((DownloadItemData.get_fILE ()))))) in ();
            if ((Obj.repr (!fileObject)) != (Obj.repr ((Obj.magic 0)))) then begin
                ignore ((!hashMap)#put ((DownloadItemData.get_fILE ()), (((Obj.magic !fileObject))#getName ())))
            end else begin
                ignore ((!hashMap)#put ((DownloadItemData.get_fILE ()), (StringUtil.getInstance ())#eMPTY_STRING))
            end;
            (self#set_downloadableItem) (Obj.magic ((DownloadableItem.new_downloadableItem_1_HashMap (!hashMap))));
            let downloadableItemValidation : DownloadableItemValidation.downloadableItemValidation ref = ref (((new DownloadableItemValidation.downloadableItemValidation ((self#downloadableItem))) :> DownloadableItemValidation.downloadableItemValidation)) in ();
            if ((Obj.repr ((!downloadableItemValidation)#isValid ())) == (Obj.repr false)) then begin
                if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
                    ignore ((Obj.magic logUtil)#putF ("DownloadableItem is not valid", (Obj.magic self), (self#commonStrings)#iS_VALID))
                end;
                raise (Java_return (Obj.repr (false)))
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
            if (((StringValidationUtil.getInstance ())#isEmpty (!command)) || ((((String.compare (!command) (aDDPRODUCT)) != 0) && ((String.compare (!command) (aDDANOTHERDOWNLOADABLE)) != 0)))) then begin
                raise (Java_return (Obj.repr ((StringUtil.getInstance ())#eMPTY_STRING)))
            end;
            if ((Obj.repr ((self#itemInterface))) == (Obj.repr ((Obj.magic 0)))) then begin
                let iTEM_NOT_FOUND : string ref = ref ("Item Does Not Exist") in ();
                if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
                    ignore ((Obj.magic logUtil)#putF (!iTEM_NOT_FOUND, (Obj.magic self), "validationInfo()"))
                end;
                raise (Java_return (Obj.repr (!iTEM_NOT_FOUND)))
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
                ignore ((!stringBuffer)#append (" does not exist."));
                ignore ((!stringBuffer)#append ("<br />"))
            end;
            let downloadableFileObject : Obj.t ref = ref ((Obj.repr ((self#getRequestHashMap ())#get ((DownloadItemData.get_fILE ()))))) in ();
            if ((HttpFileUploadUtil.getInstance ())#isValid (!downloadableFileObject)) then begin
                let fileItem : Obj.t ref = ref ((Obj.repr (Obj.magic !downloadableFileObject))) in ();
                let fileName : string ref = ref (((Obj.magic (!fileItem))#getName ())) in ();
                let size : int ref = ref (((Obj.magic (!fileItem))#getSize ())) in ();
                ignore (self#validationInfo_j3 (!stringBuffer, !fileName, !size))
            end else begin
                ignore ((!stringBuffer)#append ("Download File Missing"));
                ignore ((!stringBuffer)#append ("<br/>"))
            end;
            let licenseFileObject : Obj.t ref = ref ((Obj.repr ((self#getRequestHashMap ())#get ((DownloadItemData.get_lICENSE_FILE ()))))) in ();
            if ((HttpFileUploadUtil.getInstance ())#isValid (!licenseFileObject)) then begin
                let fileItem : Obj.t ref = ref ((Obj.repr (Obj.magic !licenseFileObject))) in ();
                let fileName : string ref = ref (((Obj.magic (!fileItem))#getName ())) in ();
                let size : int ref = ref (((Obj.magic (!fileItem))#getSize ())) in ();
                ignore (self#validationInfo_j3 (!stringBuffer, !fileName, !size))
            end else begin
                ()
            end;
            let extraFilesObject : Obj.t ref = ref ((Obj.repr ((self#getRequestHashMap ())#get ((DownloadItemData.get_eXTRA_FILES ()))))) in ();
            if ((HttpFileUploadUtil.getInstance ())#isValid (!extraFilesObject)) then begin
                let fileItem : Obj.t ref = ref ((Obj.repr (Obj.magic !extraFilesObject))) in ();
                let fileName : string ref = ref (((Obj.magic (!fileItem))#getName ())) in ();
                let size : int ref = ref (((Obj.magic (!fileItem))#getSize ())) in ();
                ignore (self#validationInfo_j3 (!stringBuffer, !fileName, !size))
            end else begin
                ()
            end;
            if ((Obj.repr ((self#downloadableItem))) != (Obj.repr ((Obj.magic 0)))) then begin
                let downloadableItemValidation : DownloadableItemValidation.downloadableItemValidation ref = ref (((new DownloadableItemValidation.downloadableItemValidation ((self#downloadableItem))) :> DownloadableItemValidation.downloadableItemValidation)) in ();
                if ((Obj.repr ((!downloadableItemValidation)#isValid ())) == (Obj.repr false)) then begin
                    let log : string ref = ref (((!downloadableItemValidation)#validationInfo ())) in ();
                    if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
                        ignore ((Obj.magic logUtil)#putF (!log, (Obj.magic self), (self#commonStrings)#iS_VALID))
                    end;
                    ignore ((!stringBuffer)#append (!log));
                    ignore ((!stringBuffer)#append ("<br/>"))
                end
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
        if (size > (!fileData)#mINDOWNLOADABLEFILESIZE) then begin
            if (size < (!fileData)#mAXDOWNLOADABLEFILESIZE) then begin
                if (not ((StringValidationUtil.getInstance ())#isValidRequired (fileName, (!fileData)#mINLEN, (!fileData)#mAXLEN))) then begin
                    if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
                        let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
                        ignore ((!stringBuffer)#append ("File name is not valid: "));
                        ignore ((!stringBuffer)#append (fileName));
                        ignore ((Obj.magic logUtil)#putF ((java_string_of (Obj.repr (!stringBuffer))), (Obj.magic self), (self#commonStrings)#iS_VALID))
                    end;
                    raise (Java_return (Obj.repr (false)))
                end else begin
                    ()
                end
            end else begin
                if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
                    let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
                    ignore ((!stringBuffer)#append ("File Size To Large: "));
                    ignore ((!stringBuffer)#appendlong (size));
                    ignore ((!stringBuffer)#append (">"));
                    ignore ((!stringBuffer)#appendint ((!fileData)#mAXDOWNLOADABLEFILESIZE));
                    ignore ((Obj.magic logUtil)#putF ((java_string_of (Obj.repr (!stringBuffer))), (Obj.magic self), (self#commonStrings)#iS_VALID))
                end;
                raise (Java_return (Obj.repr (false)))
            end
        end else begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
                let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
                ignore ((!stringBuffer)#append ("File Size To Small: "));
                ignore ((!stringBuffer)#appendlong (size));
                ignore ((!stringBuffer)#append (">"));
                ignore ((!stringBuffer)#appendint ((!fileData)#mINDOWNLOADABLEFILESIZE));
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
        if (size > (!fileData)#mINDOWNLOADABLEFILESIZE) then begin
            if (size < (!fileData)#mAXDOWNLOADABLEFILESIZE) then begin
                if (not ((StringValidationUtil.getInstance ())#isValidRequired (fileName, (!fileData)#mINLEN, (!fileData)#mAXLEN))) then begin
                    if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
                        let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
                        ignore ((!stringBuffer)#append ("File name is not valid: "));
                        ignore ((!stringBuffer)#append (fileName));
                        ignore ((Obj.magic logUtil)#putF ((java_string_of (Obj.repr (!stringBuffer))), (Obj.magic self), (self#commonStrings)#iS_VALID))
                    end;
                    raise (Java_return (Obj.repr (false)))
                end else begin
                    ()
                end
            end else begin
                if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
                    let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
                    ignore ((!stringBuffer)#append ("File Size To Large: "));
                    ignore ((!stringBuffer)#appendlong (size));
                    ignore ((!stringBuffer)#append (">"));
                    ignore ((!stringBuffer)#appendint ((!fileData)#mAXDOWNLOADABLEFILESIZE));
                    ignore ((Obj.magic logUtil)#putF ((java_string_of (Obj.repr (!stringBuffer))), (Obj.magic self), (self#commonStrings)#iS_VALID))
                end;
                raise (Java_return (Obj.repr (false)))
            end
        end else begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
                let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
                ignore ((!stringBuffer)#append ("File Size To Small: "));
                ignore ((!stringBuffer)#appendlong (size));
                ignore ((!stringBuffer)#append (">"));
                ignore ((!stringBuffer)#appendint ((!fileData)#mINDOWNLOADABLEFILESIZE));
                ignore ((Obj.magic logUtil)#putF ((java_string_of (Obj.repr (!stringBuffer))), (Obj.magic self), (self#commonStrings)#iS_VALID))
            end;
            raise (Java_return (Obj.repr (false)))
        end;
        true
        end
        with Java_return value -> Obj.obj value [@@warning "-7"]
    

    method validationInfo : 'any1. 'any1 * string * int -> unit = fun (stringBuffer, (fileName : string), (size : int)) ->
        let stringBuffer = Obj.repr stringBuffer in
        begin
        let fileData : FileData.fileData ref = ref (((FileData.getInstance ()) :> FileData.fileData)) in ();
        if (size > (!fileData)#mINDOWNLOADABLEFILESIZE) then begin
            if (size < (!fileData)#mAXDOWNLOADABLEFILESIZE) then begin
                if (not ((StringValidationUtil.getInstance ())#isValidRequired (fileName, (!fileData)#mINLEN, (!fileData)#mAXLEN))) then begin
                    ignore ((Obj.magic stringBuffer)#append ("File Name must be more than "));
                    ignore ((Obj.magic stringBuffer)#appendint ((!fileData)#mINLEN));
                    ignore ((Obj.magic stringBuffer)#append (" and less than "));
                    ignore ((Obj.magic stringBuffer)#appendint ((!fileData)#mAXLEN));
                    ignore ((Obj.magic stringBuffer)#append (" characters in length: "));
                    ignore ((Obj.magic stringBuffer)#append (fileName));
                    ignore ((Obj.magic stringBuffer)#append ("<br/>"))
                end else begin
                    ()
                end
            end else begin
                ignore ((Obj.magic stringBuffer)#append ("File Is Not The Right Size. "));
                ignore ((Obj.magic stringBuffer)#appendint ((!fileData)#mINDOWNLOADABLEFILESIZE));
                ignore ((Obj.magic stringBuffer)#append ("< >"));
                ignore ((Obj.magic stringBuffer)#appendint ((!fileData)#mAXDOWNLOADABLEFILESIZE));
                ignore ((Obj.magic stringBuffer)#append ("<br/>"))
            end
        end
        end [@@warning "-7-20"]

    method validationInfo_j3 : 'any1. 'any1 * string * int -> unit = fun (stringBuffer, (fileName : string), (size : int)) ->
        let stringBuffer = Obj.repr stringBuffer in
        begin
        let fileData : FileData.fileData ref = ref (((FileData.getInstance ()) :> FileData.fileData)) in ();
        if (size > (!fileData)#mINDOWNLOADABLEFILESIZE) then begin
            if (size < (!fileData)#mAXDOWNLOADABLEFILESIZE) then begin
                if (not ((StringValidationUtil.getInstance ())#isValidRequired (fileName, (!fileData)#mINLEN, (!fileData)#mAXLEN))) then begin
                    ignore ((Obj.magic stringBuffer)#append ("File Name must be more than "));
                    ignore ((Obj.magic stringBuffer)#appendint ((!fileData)#mINLEN));
                    ignore ((Obj.magic stringBuffer)#append (" and less than "));
                    ignore ((Obj.magic stringBuffer)#appendint ((!fileData)#mAXLEN));
                    ignore ((Obj.magic stringBuffer)#append (" characters in length: "));
                    ignore ((Obj.magic stringBuffer)#append (fileName));
                    ignore ((Obj.magic stringBuffer)#append ("<br/>"))
                end else begin
                    ()
                end
            end else begin
                ignore ((Obj.magic stringBuffer)#append ("File Is Not The Right Size. "));
                ignore ((Obj.magic stringBuffer)#appendint ((!fileData)#mINDOWNLOADABLEFILESIZE));
                ignore ((Obj.magic stringBuffer)#append ("< >"));
                ignore ((Obj.magic stringBuffer)#appendint ((!fileData)#mAXDOWNLOADABLEFILESIZE));
                ignore ((Obj.magic stringBuffer)#append ("<br/>"))
            end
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
    method jvmBinaryClassName () = "views.admin.inventory.download.AddFileValidationView"
  end [@@warning "-20"]
let () = java_register_constructor "AddFileValidationView" (fun arguments -> Obj.repr (new addFileValidationView (Obj.obj arguments)))


