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
(* package org.allbinary.business.user.commerce.inventory.item *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.communication.sql.AbSqlData *)
(* import org.allbinary.logic.control.validate.Validation *)
(* import org.allbinary.logic.string.StringMaker *)
(* import org.allbinary.logic.string.StringValidationUtil *)
(* import org.w3c.dom.Document *)
(* import org.w3c.dom.Node *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

class basicItemValidation ((itemInterface_arg : ItemInterface.itemInterface)) =
  object (self)
    inherit Validation.validation ()
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable mAXWEIGHT : int = 0
    method mAXWEIGHT = mAXWEIGHT
    method set_mAXWEIGHT value' = mAXWEIGHT <- value'
    val mutable mAXPRICE : int = 0
    method mAXPRICE = mAXPRICE
    method set_mAXPRICE value' = mAXPRICE <- value'
    val mutable itemInterface : ItemInterface.itemInterface = (Obj.magic 0)
    method itemInterface = itemInterface
    method set_itemInterface value' = itemInterface <- value'
    
    

    method isValid () : bool =
        try
        begin
        (try
            if ((((Obj.repr ((itemInterface#getId ()))) == (Obj.repr ((Obj.magic 0)))) || ((String.length (itemInterface#getId ())) < 1)) || ((String.length (itemInterface#getId ())) > (AbSqlData.get_mAXNUM ()))) then begin
                raise (Java_return (Obj.repr (false)))
            end;
            let stringValidationUtil : StringValidationUtil.stringValidationUtil ref = ref (((StringValidationUtil.getInstance ()) :> StringValidationUtil.stringValidationUtil)) in ();
            if (((Obj.repr ((itemInterface#getId ()))) != (Obj.repr ((Obj.magic 0)))) && (not ((!stringValidationUtil)#isNumber ((itemInterface#getId ()))))) then begin
                raise (Java_return (Obj.repr (false)))
            end;
            if ((((Obj.repr ((itemInterface#getNumber ()))) == (Obj.repr ((Obj.magic 0)))) || ((String.length (itemInterface#getNumber ())) < 1)) || ((String.length (itemInterface#getNumber ())) > (AbSqlData.get_mAXNUM ()))) then begin
                raise (Java_return (Obj.repr (false)))
            end;
            if (((Obj.repr ((itemInterface#getNumber ()))) != (Obj.repr ((Obj.magic 0)))) && (not ((!stringValidationUtil)#isNumber ((itemInterface#getNumber ()))))) then begin
                raise (Java_return (Obj.repr (false)))
            end;
            if ((((Obj.repr ((itemInterface#getInBaskets ()))) == (Obj.repr ((Obj.magic 0)))) || ((String.length (itemInterface#getInBaskets ())) < 1)) || ((String.length (itemInterface#getInBaskets ())) > (AbSqlData.get_mAXNUM ()))) then begin
                raise (Java_return (Obj.repr (false)))
            end;
            if (((Obj.repr ((itemInterface#getInBaskets ()))) != (Obj.repr ((Obj.magic 0)))) && (not ((!stringValidationUtil)#isNumber ((itemInterface#getInBaskets ()))))) then begin
                raise (Java_return (Obj.repr (false)))
            end;
            if ((((Obj.repr ((itemInterface#getWeight ()))) == (Obj.repr ((Obj.magic 0)))) || ((String.length (itemInterface#getWeight ())) < 1)) || ((String.length (itemInterface#getWeight ())) > mAXWEIGHT)) then begin
                raise (Java_return (Obj.repr (false)))
            end;
            if (((Obj.repr ((itemInterface#getWeight ()))) != (Obj.repr ((Obj.magic 0)))) && (not ((!stringValidationUtil)#isNumber ((itemInterface#getWeight ()))))) then begin
                raise (Java_return (Obj.repr (false)))
            end;
            if ((((Obj.repr ((itemInterface#getEnabled ()))) == (Obj.repr ((Obj.magic 0)))) || ((String.length (itemInterface#getEnabled ())) < 1)) || ((String.length (itemInterface#getEnabled ())) > (AbSqlData.get_mAXSTRING ()))) then begin
                raise (Java_return (Obj.repr (false)))
            end;
            if ((((Obj.repr ((itemInterface#getNewOrUsed ()))) == (Obj.repr ((Obj.magic 0)))) || ((String.length (itemInterface#getNewOrUsed ())) < 1)) || ((String.length (itemInterface#getNewOrUsed ())) > (AbSqlData.get_mAXSTRING ()))) then begin
                raise (Java_return (Obj.repr (false)))
            end;
            if ((((Obj.repr ((itemInterface#getSummary ()))) == (Obj.repr ((Obj.magic 0)))) || ((String.length (itemInterface#getSummary ())) < 1)) || ((String.length (itemInterface#getSummary ())) > (AbSqlData.get_mAXSTRING ()))) then begin
                raise (Java_return (Obj.repr (false)))
            end;
            if ((((Obj.repr ((itemInterface#getDescription ()))) == (Obj.repr ((Obj.magic 0)))) || ((String.length (itemInterface#getDescription ())) < 1)) || ((String.length (itemInterface#getDescription ())) > (AbSqlData.get_mAXBLOB ()))) then begin
                raise (Java_return (Obj.repr (false)))
            end;
            if ((((Obj.repr ((itemInterface#getKeywords ()))) == (Obj.repr ((Obj.magic 0)))) || ((String.length (itemInterface#getKeywords ())) < 1)) || ((String.length (itemInterface#getKeywords ())) > (AbSqlData.get_mAXSTRING ()))) then begin
                raise (Java_return (Obj.repr (false)))
            end;
            if ((((Obj.repr ((itemInterface#getCategory ()))) == (Obj.repr ((Obj.magic 0)))) || ((String.length (itemInterface#getCategory ())) < 1)) || ((String.length (itemInterface#getCategory ())) > (AbSqlData.get_mAXSTRING ()))) then begin
                raise (Java_return (Obj.repr (false)))
            end;
            if ((((Obj.repr ((itemInterface#getType ()))) == (Obj.repr ((Obj.magic 0)))) || ((String.length (itemInterface#getType ())) < 1)) || ((String.length (itemInterface#getType ())) > (AbSqlData.get_mAXSTRING ()))) then begin
                raise (Java_return (Obj.repr (false)))
            end;
            if (((Obj.repr ((itemInterface#getPrice ()))) == (Obj.repr ((Obj.magic 0)))) || (not ((itemInterface#getPrice ())#isValid ()))) then begin
                raise (Java_return (Obj.repr (false)))
            end;
            if ((((Obj.repr ((itemInterface#getCustoms ()))) == (Obj.repr ((Obj.magic 0)))) || ((String.length (itemInterface#getCustoms ())) < 1)) || ((String.length (itemInterface#getCustoms ())) > (AbSqlData.get_mAXNUM ()))) then begin
                raise (Java_return (Obj.repr (false)))
            end;
            if ((((Obj.repr ((itemInterface#getDownloads ()))) == (Obj.repr ((Obj.magic 0)))) || ((String.length (itemInterface#getDownloads ())) < 1)) || ((String.length (itemInterface#getDownloads ())) > (AbSqlData.get_mAXNUM ()))) then begin
                raise (Java_return (Obj.repr (false)))
            end;
            if ((((Obj.repr ((itemInterface#getGroups ()))) == (Obj.repr ((Obj.magic 0)))) || ((String.length (itemInterface#getGroups ())) < 1)) || ((String.length (itemInterface#getGroups ())) > (AbSqlData.get_mAXNUM ()))) then begin
                raise (Java_return (Obj.repr (false)))
            end;
            if ((((Obj.repr ((itemInterface#getOptions ()))) == (Obj.repr ((Obj.magic 0)))) || ((String.length (itemInterface#getOptions ())) < 1)) || ((String.length (itemInterface#getOptions ())) > (AbSqlData.get_mAXNUM ()))) then begin
                raise (Java_return (Obj.repr (false)))
            end;
            if ((((Obj.repr ((itemInterface#getPermissions ()))) == (Obj.repr ((Obj.magic 0)))) || ((String.length (itemInterface#getPermissions ())) < 1)) || ((String.length (itemInterface#getPermissions ())) > (AbSqlData.get_mAXNUM ()))) then begin
                raise (Java_return (Obj.repr (false)))
            end;
            if ((((Obj.repr ((itemInterface#getSpecials ()))) == (Obj.repr ((Obj.magic 0)))) || ((String.length (itemInterface#getSpecials ())) < 1)) || ((String.length (itemInterface#getSpecials ())) > (AbSqlData.get_mAXNUM ()))) then begin
                raise (Java_return (Obj.repr (false)))
            end;
            true
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLTAGSERROR)) then begin
                ignore ((Obj.magic logUtil)#put ("Failed to validate form", (Obj.magic self), (self#commonStrings)#iS_VALID, e))
            end;
            false
        end)
        end
        with Java_return value -> Obj.obj value [@@warning "-7"]
    

    method validationInfo () : string =
        begin
        (try
            let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
            if ((((Obj.repr ((itemInterface#getId ()))) == (Obj.repr ((Obj.magic 0)))) || ((String.length (itemInterface#getId ())) < 1)) || ((String.length (itemInterface#getId ())) > (AbSqlData.get_mAXNUM ()))) then begin
                ignore ((!stringBuffer)#append ((("Id is invalid. Must be number < " ^ java_string_of (Obj.repr ((AbSqlData.get_mAXNUM ())))) ^ " and > 0 digits.<br />")))
            end;
            let stringValidationUtil : StringValidationUtil.stringValidationUtil ref = ref (((StringValidationUtil.getInstance ()) :> StringValidationUtil.stringValidationUtil)) in ();
            if (((Obj.repr ((itemInterface#getId ()))) != (Obj.repr ((Obj.magic 0)))) && (not ((!stringValidationUtil)#isNumber ((itemInterface#getId ()))))) then begin
                ignore ((!stringBuffer)#append ("Id is invalid. Must be > 0.<br />"))
            end;
            if ((((Obj.repr ((itemInterface#getNumber ()))) == (Obj.repr ((Obj.magic 0)))) || ((String.length (itemInterface#getNumber ())) < 1)) || ((String.length (itemInterface#getNumber ())) > (AbSqlData.get_mAXNUM ()))) then begin
                ignore ((!stringBuffer)#append ((("Number of items is invalid. Must be number < " ^ java_string_of (Obj.repr ((AbSqlData.get_mAXNUM ())))) ^ " and > 0 digits.<br />")))
            end;
            if (((Obj.repr ((itemInterface#getNumber ()))) != (Obj.repr ((Obj.magic 0)))) && (not ((!stringValidationUtil)#isNumber ((itemInterface#getNumber ()))))) then begin
                ignore ((!stringBuffer)#append ("Number of items value is not a valid number.<br />"))
            end;
            if ((((Obj.repr ((itemInterface#getInBaskets ()))) == (Obj.repr ((Obj.magic 0)))) || ((String.length (itemInterface#getInBaskets ())) < 1)) || ((String.length (itemInterface#getInBaskets ())) > (AbSqlData.get_mAXNUM ()))) then begin
                ignore ((!stringBuffer)#append ((("Number in baskets is invalid. Must be < " ^ java_string_of (Obj.repr ((AbSqlData.get_mAXNUM ())))) ^ " and > 0 digits.<br />")))
            end;
            if (((Obj.repr ((itemInterface#getInBaskets ()))) != (Obj.repr ((Obj.magic 0)))) && (not ((!stringValidationUtil)#isNumber ((itemInterface#getInBaskets ()))))) then begin
                ignore ((!stringBuffer)#append ("In Baskets value is not a valid number.<br />"))
            end;
            if ((((Obj.repr ((itemInterface#getWeight ()))) == (Obj.repr ((Obj.magic 0)))) || ((String.length (itemInterface#getWeight ())) < 1)) || ((String.length (itemInterface#getWeight ())) > mAXWEIGHT)) then begin
                ignore ((!stringBuffer)#append ((("Weight value is invalid. Must be < " ^ java_string_of (Obj.repr (mAXWEIGHT))) ^ " and > 0 digits.<br />")))
            end;
            if (((Obj.repr ((itemInterface#getWeight ()))) != (Obj.repr ((Obj.magic 0)))) && (not ((!stringValidationUtil)#isNumber ((itemInterface#getWeight ()))))) then begin
                ignore ((!stringBuffer)#append ("Weight value is not a valid number.<br />"))
            end;
            if ((((Obj.repr ((itemInterface#getEnabled ()))) == (Obj.repr ((Obj.magic 0)))) || ((String.length (itemInterface#getEnabled ())) < 1)) || ((String.length (itemInterface#getEnabled ())) > (AbSqlData.get_mAXSTRING ()))) then begin
                ignore ((!stringBuffer)#append ((("For Sale value is invalid. Must be < " ^ java_string_of (Obj.repr ((AbSqlData.get_mAXSTRING ())))) ^ " and > 0 characters long.<br />")))
            end;
            if ((((Obj.repr ((itemInterface#getNewOrUsed ()))) == (Obj.repr ((Obj.magic 0)))) || ((String.length (itemInterface#getNewOrUsed ())) < 1)) || ((String.length (itemInterface#getNewOrUsed ())) > (AbSqlData.get_mAXSTRING ()))) then begin
                ignore ((!stringBuffer)#append ((("New Or Used value is invalid. Must be < " ^ java_string_of (Obj.repr ((AbSqlData.get_mAXSTRING ())))) ^ " and > 0 characters long.<br />")))
            end;
            if ((((Obj.repr ((itemInterface#getSummary ()))) == (Obj.repr ((Obj.magic 0)))) || ((String.length (itemInterface#getSummary ())) < 1)) || ((String.length (itemInterface#getSummary ())) > (AbSqlData.get_mAXSTRING ()))) then begin
                ignore ((!stringBuffer)#append ((("Summary value is invalid. Must be < " ^ java_string_of (Obj.repr ((AbSqlData.get_mAXSTRING ())))) ^ " and > 0 characters long.<br />")))
            end;
            if ((((Obj.repr ((itemInterface#getDescription ()))) == (Obj.repr ((Obj.magic 0)))) || ((String.length (itemInterface#getDescription ())) < 1)) || ((String.length (itemInterface#getDescription ())) > (AbSqlData.get_mAXBLOB ()))) then begin
                ignore ((!stringBuffer)#append ((("Description value is invalid. Must be < " ^ java_string_of (Obj.repr ((AbSqlData.get_mAXBLOB ())))) ^ " and > 0 characters long.<br />")))
            end;
            if ((((Obj.repr ((itemInterface#getKeywords ()))) == (Obj.repr ((Obj.magic 0)))) || ((String.length (itemInterface#getKeywords ())) < 1)) || ((String.length (itemInterface#getKeywords ())) > (AbSqlData.get_mAXSTRING ()))) then begin
                ignore ((!stringBuffer)#append ((("Keywords value is invalid. Must be < " ^ java_string_of (Obj.repr ((AbSqlData.get_mAXSTRING ())))) ^ " and > 0 characters long.<br />")))
            end;
            if ((((Obj.repr ((itemInterface#getCategory ()))) == (Obj.repr ((Obj.magic 0)))) || ((String.length (itemInterface#getCategory ())) < 1)) || ((String.length (itemInterface#getCategory ())) > (AbSqlData.get_mAXSTRING ()))) then begin
                ignore ((!stringBuffer)#append ((("Category value is invalid. Must be < " ^ java_string_of (Obj.repr ((AbSqlData.get_mAXSTRING ())))) ^ " and > 0 characters long.<br />")))
            end;
            if ((((Obj.repr ((itemInterface#getType ()))) == (Obj.repr ((Obj.magic 0)))) || ((String.length (itemInterface#getType ())) < 1)) || ((String.length (itemInterface#getType ())) > (AbSqlData.get_mAXSTRING ()))) then begin
                ignore ((!stringBuffer)#append ((("Type value is invalid. Must be < " ^ java_string_of (Obj.repr ((AbSqlData.get_mAXSTRING ())))) ^ " and > 0 characters long.<br />")))
            end;
            if (((Obj.repr ((itemInterface#getPrice ()))) == (Obj.repr ((Obj.magic 0)))) || (not ((itemInterface#getPrice ())#isValid ()))) then begin
                ignore ((!stringBuffer)#append ((("Price value is invalid. Must be < " ^ java_string_of (Obj.repr (mAXPRICE))) ^ " and > 0 in length.<br />")))
            end;
            if ((((Obj.repr ((itemInterface#getCustoms ()))) == (Obj.repr ((Obj.magic 0)))) || ((String.length (itemInterface#getCustoms ())) < 1)) || ((String.length (itemInterface#getCustoms ())) > (AbSqlData.get_mAXNUM ()))) then begin
                ignore ((!stringBuffer)#append ((("Custom items value is invalid. Must be number < " ^ java_string_of (Obj.repr ((AbSqlData.get_mAXNUM ())))) ^ " and > 0 digits.<br />")))
            end;
            if ((((Obj.repr ((itemInterface#getDownloads ()))) == (Obj.repr ((Obj.magic 0)))) || ((String.length (itemInterface#getDownloads ())) < 1)) || ((String.length (itemInterface#getDownloads ())) > (AbSqlData.get_mAXNUM ()))) then begin
                ignore ((!stringBuffer)#append ((("Downloadable item value is invalid. Must be number < " ^ java_string_of (Obj.repr ((AbSqlData.get_mAXNUM ())))) ^ " and > 0 digits.<br />")))
            end;
            if ((((Obj.repr ((itemInterface#getGroups ()))) == (Obj.repr ((Obj.magic 0)))) || ((String.length (itemInterface#getGroups ())) < 1)) || ((String.length (itemInterface#getGroups ())) > (AbSqlData.get_mAXNUM ()))) then begin
                ignore ((!stringBuffer)#append ((("Group item value is invalid. Must be number < " ^ java_string_of (Obj.repr ((AbSqlData.get_mAXNUM ())))) ^ " and > 0 digits.<br />")))
            end;
            if ((((Obj.repr ((itemInterface#getOptions ()))) == (Obj.repr ((Obj.magic 0)))) || ((String.length (itemInterface#getOptions ())) < 1)) || ((String.length (itemInterface#getOptions ())) > (AbSqlData.get_mAXNUM ()))) then begin
                ignore ((!stringBuffer)#append ((("Option item value is invalid. Must be number < " ^ java_string_of (Obj.repr ((AbSqlData.get_mAXNUM ())))) ^ " and > 0 digits.<br />")))
            end;
            if ((((Obj.repr ((itemInterface#getPermissions ()))) == (Obj.repr ((Obj.magic 0)))) || ((String.length (itemInterface#getPermissions ())) < 1)) || ((String.length (itemInterface#getPermissions ())) > (AbSqlData.get_mAXNUM ()))) then begin
                ignore ((!stringBuffer)#append ((("Permission item value is invalid. Must be number < " ^ java_string_of (Obj.repr ((AbSqlData.get_mAXNUM ())))) ^ " and > 0 digits.<br />")))
            end;
            if ((((Obj.repr ((itemInterface#getSpecials ()))) == (Obj.repr ((Obj.magic 0)))) || ((String.length (itemInterface#getSpecials ())) < 1)) || ((String.length (itemInterface#getSpecials ())) > (AbSqlData.get_mAXNUM ()))) then begin
                ignore ((!stringBuffer)#append ((("Special item value is invalid. Must be number < " ^ java_string_of (Obj.repr ((AbSqlData.get_mAXNUM ())))) ^ " and > 0 digits.<br />")))
            end;
            (java_string_of (Obj.repr (!stringBuffer)))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLTAGSERROR)) then begin
                ignore ((Obj.magic logUtil)#put ("Failed to generate validation error info", (Obj.magic self), "validationInfo()", e))
            end;
            "Error Validating Form"
        end)
        end [@@warning "-7"]
    

    method toValidationInfoDoc : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic 0)))
        end [@@warning "-7"]
    

    method toValidationInfoNode : 'any1 'return. 'any1 -> 'return = fun (_document) ->
        begin
        (Obj.magic ((Obj.magic 0)))
        end [@@warning "-7-20"]

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        mAXWEIGHT <- 14;
        mAXPRICE <- 14;
        ();
        itemInterface <- itemInterface_arg
      end
    method jvmBinaryClassName () = "org.allbinary.business.user.commerce.inventory.item.BasicItemValidation"
  end [@@warning "-20"]
let () = java_register_constructor "BasicItemValidation" (fun arguments -> Obj.repr (new basicItemValidation (Obj.obj arguments)))


