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
(* import org.allbinary.logic.string.StringValidationUtil *)
(* import org.allbinary.logic.visual.transform.info.TransformInfoInterface *)
(* import org.allbinary.string.CommonSeps *)
(* import org.allbinary.string.CommonStrings *)
(* import org.apache.commons.fileupload.FileItem *)
(* import org.w3c.dom.Document *)
(* import org.w3c.dom.Node *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

let uPDATEPRODUCT : string = (CommonStrings.getInstance ())#uPDATE
let get_uPDATEPRODUCT () = uPDATEPRODUCT
let () = java_register_static "UpdateFileValidationView.get_uPDATEPRODUCT" (fun _ -> Obj.repr (get_uPDATEPRODUCT ()))
class updateFileValidationView ((transformInfoInterface_arg : TransformInfoInterface.transformInfoInterface)) =
  object (self)
    inherit InventoryItemView.inventoryItemView (transformInfoInterface_arg) as super
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    
    

    method isValid_j0 () : bool =
        try
        begin
        (try
            let command : string ref = ref ((Obj.magic ((self#getRequestHashMap ())#get ((GLOBALS2.get_aDMINCOMMAND ()))))) in ();
            if (((Obj.repr (!command)) == (Obj.repr ((Obj.magic 0)))) || ((String.compare (!command) (uPDATEPRODUCT)) != 0)) then begin
                if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
                    ignore ((Obj.magic logUtil)#putF (("Invalid AdminCommand=" ^ !command), (Obj.magic self), (self#commonStrings)#iS_VALID))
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
            let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
            ignore ((!stringBuffer)#append ((URLGLOBALS.getWebappPath ())));
            ignore ((!stringBuffer)#append (((!storeFrontInterface)#getCurrentHostNamePath ())));
            ignore ((!stringBuffer)#append (((self#itemInterface)#getCategory ())));
            let fullCategory : string ref = ref ((java_string_of (Obj.repr (!stringBuffer)))) in ();
            let categoryFile : Obj.t ref = ref ((Obj.repr (Obj.magic (java_call_static "AbFile.createAbFile" (Obj.repr (!fullCategory)))))) in ();
            if (not ((Obj.magic (!categoryFile))#isDirectory ())) then begin
                if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
                    ignore ((Obj.magic logUtil)#putF (("Category Does Not Exist: " ^ !fullCategory), (Obj.magic self), (self#commonStrings)#iS_VALID))
                end;
                raise (Java_return (Obj.repr (false)))
            end;
            let inventoryEntity : InventoryEntity.inventoryEntity ref = ref ((((InventoryEntityFactory.getInstance ())#getInventoryEntityInstance ()) :> InventoryEntity.inventoryEntity)) in ();
            if ((Obj.repr (((!inventoryEntity)#getItem (((self#itemInterface)#getId ()))))) == (Obj.repr ((Obj.magic 0)))) then begin
                raise (Java_return (Obj.repr (false)))
            end;
            let anyType : Obj.t ref = ref ((Obj.repr ((self#getRequestHashMap ())#get ((Obj.magic basicItemData)#iMAGE)))) in ();
            if ((HttpFileUploadUtil.getInstance ())#isValid (!anyType)) then begin
                let fileItem : Obj.t ref = ref ((Obj.repr (Obj.magic !anyType))) in ();
                let size : int ref = ref (((Obj.magic (!fileItem))#getSize ())) in ();
                let fileName : string ref = ref (((Obj.magic (!fileItem))#getName ())) in ();
                ignore (HttpFileUploadUtil.log_j1_FileItem ((Obj.magic !fileItem)));
                if ((Obj.repr (self#isValid_j2 (!fileName, !size))) == (Obj.repr false)) then begin
                    raise (Java_return (Obj.repr (false)))
                end
            end;
            true
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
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
        let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
        let command : string ref = ref ((Obj.magic ((self#getRequestHashMap ())#get ((GLOBALS2.get_aDMINCOMMAND ()))))) in ();
        if (((Obj.repr (!command)) == (Obj.repr ((Obj.magic 0)))) || ((String.compare (!command) (uPDATEPRODUCT)) != 0)) then begin
            raise (Java_return (Obj.repr ((CommonSeps.getInstance ())#sPACE)))
        end;
        ignore ((!stringBuffer)#append (((new BasicItemValidation.basicItemValidation ((self#itemInterface)))#validationInfo ())));
        let storeFrontInterface : StoreFrontInterface.storeFrontInterface ref = ref (((StoreFrontFactory.getInstance (((self#getWeblisketSession ())#getStoreName ()))) :> StoreFrontInterface.storeFrontInterface)) in ();
        let fullCategory : string ref = ref ((((Obj.magic (URLGLOBALS.getWebappPath ())) ^ ((!storeFrontInterface)#getCurrentHostNamePath ())) ^ java_string_of (Obj.repr (((self#itemInterface)#getCategory ()))))) in ();
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
            ignore ((Obj.magic logUtil)#putF (("Category: " ^ !fullCategory), (Obj.magic self), "validationInfo()"))
        end;
        (try
            if ((Obj.repr ((((InventoryEntityFactory.getInstance ())#getInventoryEntityInstance ())#getItem (((self#itemInterface)#getId ()))))) == (Obj.repr ((Obj.magic 0)))) then begin
                ignore ((!stringBuffer)#append ("Item does not exist.<br>"))
            end
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
                ignore ((Obj.magic logUtil)#putF ("Existing Item With MoneyException", (Obj.magic self), "validationInfo()"))
            end
        end);
        let anyType : Obj.t ref = ref ((Obj.repr ((self#getRequestHashMap ())#get ((Obj.magic basicItemData)#iMAGE)))) in ();
        if ((HttpFileUploadUtil.getInstance ())#isValid (!anyType)) then begin
            let fileItem : Obj.t ref = ref ((Obj.repr (Obj.magic !anyType))) in ();
            let size : int ref = ref (((Obj.magic (!fileItem))#getSize ())) in ();
            let fileName : string ref = ref (((Obj.magic (!fileItem))#getName ())) in ();
            let fileItemFieldName : string ref = ref (((Obj.magic (!fileItem))#getFieldName ())) in ();
            ignore (self#validationInfo_j4 (!stringBuffer, !fileName, !fileItemFieldName, !size))
        end;
        (java_string_of (Obj.repr (!stringBuffer)))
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
        end;
        true
        end
        with Java_return value -> Obj.obj value [@@warning "-7"]
    

    method validationInfo : 'any1. 'any1 * string * string * int -> unit = fun (stringBuffer, (fileName : string), (fileItemFieldName : string), (size : int)) ->
        let stringBuffer = Obj.repr stringBuffer in
        begin
        let fileData : FileData.fileData ref = ref (((FileData.getInstance ()) :> FileData.fileData)) in ();
        if (size > (!fileData)#mINIMAGEFILESIZE) then begin
            if ((String.compare fileItemFieldName ((Obj.magic basicItemData)#iMAGE)) == 0) then begin
                if (size < (!fileData)#mAXIMAGEFILESIZE) then begin
                    if (not ((StringValidationUtil.getInstance ())#isValidRequired (fileName, (!fileData)#mINLEN, (!fileData)#mAXLEN))) then begin
                        ignore ((Obj.magic stringBuffer)#append ("FileName must be >"));
                        ignore ((Obj.magic stringBuffer)#appendint ((!fileData)#mINLEN));
                        ignore ((Obj.magic stringBuffer)#append ("and <"));
                        ignore ((Obj.magic stringBuffer)#appendint ((!fileData)#mAXLEN));
                        ignore ((Obj.magic stringBuffer)#append ("<br />"))
                    end
                end else begin
                    ignore ((Obj.magic stringBuffer)#append ("Image File Is Not The Right Size. "));
                    ignore ((Obj.magic stringBuffer)#appendint ((!fileData)#mINIMAGEFILESIZE));
                    ignore ((Obj.magic stringBuffer)#append ("< > "));
                    ignore ((Obj.magic stringBuffer)#appendint ((!fileData)#mAXIMAGEFILESIZE));
                    ignore ((Obj.magic stringBuffer)#append ("<br />"))
                end
            end
        end
        end [@@warning "-7-20"]

    method validationInfo_j4 : 'any1. 'any1 * string * string * int -> unit = fun (stringBuffer, (fileName : string), (fileItemFieldName : string), (size : int)) ->
        let stringBuffer = Obj.repr stringBuffer in
        begin
        let fileData : FileData.fileData ref = ref (((FileData.getInstance ()) :> FileData.fileData)) in ();
        if (size > (!fileData)#mINIMAGEFILESIZE) then begin
            if ((String.compare fileItemFieldName ((Obj.magic basicItemData)#iMAGE)) == 0) then begin
                if (size < (!fileData)#mAXIMAGEFILESIZE) then begin
                    if (not ((StringValidationUtil.getInstance ())#isValidRequired (fileName, (!fileData)#mINLEN, (!fileData)#mAXLEN))) then begin
                        ignore ((Obj.magic stringBuffer)#append ("FileName must be >"));
                        ignore ((Obj.magic stringBuffer)#appendint ((!fileData)#mINLEN));
                        ignore ((Obj.magic stringBuffer)#append ("and <"));
                        ignore ((Obj.magic stringBuffer)#appendint ((!fileData)#mAXLEN));
                        ignore ((Obj.magic stringBuffer)#append ("<br />"))
                    end
                end else begin
                    ignore ((Obj.magic stringBuffer)#append ("Image File Is Not The Right Size. "));
                    ignore ((Obj.magic stringBuffer)#appendint ((!fileData)#mINIMAGEFILESIZE));
                    ignore ((Obj.magic stringBuffer)#append ("< > "));
                    ignore ((Obj.magic stringBuffer)#appendint ((!fileData)#mAXIMAGEFILESIZE));
                    ignore ((Obj.magic stringBuffer)#append ("<br />"))
                end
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
        ();
        (* super(...) is the inherit clause *) ()
      end
    method jvmBinaryClassName () = "views.admin.inventory.UpdateFileValidationView"
  end [@@warning "-20"]
let () = java_register_constructor "UpdateFileValidationView" (fun arguments -> Obj.repr (new updateFileValidationView (Obj.obj arguments)))


