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
(* package org.allbinary.data.tables.user.address *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.util.Calendar *)
(* import java.util.HashMap *)
(* import org.allbinary.util.BasicArrayList *)
(* import org.allbinary.util.BasicArrayListD *)
(* import org.allbinary.business.entry.EntryData *)
(* import org.allbinary.business.init.db.UserDbInitInfo *)
(* import org.allbinary.business.user.UserData *)
(* import org.allbinary.business.user.address.StreetAddress *)
(* import org.allbinary.business.user.address.StreetAddressData *)
(* import org.allbinary.data.tables.TableDataFactory *)
(* import org.allbinary.logic.StdUtil *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.communication.sql.AbSqlBean *)
(* import org.allbinary.logic.string.StringMaker *)
(* import org.allbinary.logic.string.StringUtil *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

let jskip_streetAddressesEntity : bool ref = ref false
class streetAddressesEntity () =
  object (self)
    inherit AbSqlBean.abSqlBean ((Obj.obj (java_new "UserDbInitInfo" (Obj.repr ())))) as super
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable userName : string = ""
    method userName = userName
    method set_userName value' = userName <- value'
    
    
    

    method remove ((index : int)) : unit =
        begin
        (try
            let whereHashMap : java_hash_map ref = ref ((((Obj.magic (Allbinary_java_null.java_non_null "StdUtil.getInstance" (java_call_static "StdUtil.getInstance" (Obj.repr ()))))#createHashMap ()) :> java_hash_map)) in ();
            ignore ((!whereHashMap)#put ((UserData.get_uSERNAME ()), userName));
            ignore ((!whereHashMap)#put ((StreetAddressData.get_iD ()), (Obj.magic (string_of_int index))));
            ignore (super#deleteWhere_j1 (!whereHashMap));
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLLOGGING)) then begin
                ignore ((Obj.magic logUtil)#putF ((self#commonStrings)#sUCCESS, (Obj.magic self), "remove"))
            end
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLLOGGING)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#fAILURE, (Obj.magic self), "remove", e))
            end
        end)
        end [@@warning "-7"]
    

    method add_j1 : 'any1. 'any1 -> unit = fun (address) ->
        let address = Obj.repr address in
        begin
        (self#add_j2 ((Obj.magic address), (TableDataFactory.getInstance ())#iNTEGER_MAX_VALUE_STRING))
        end [@@warning "-7-20"]
    

    method add : 'any1. 'any1 * string -> unit = fun (address, (index : string)) ->
        let address = Obj.repr address in
        begin
        (try
            let values : BasicArrayList.basicArrayList ref = ref (((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList)) in ();
            ignore ((!values)#add (index));
            ignore ((!values)#add (userName));
            ignore ((!values)#add ((StringUtil.getInstance ())#eMPTY_STRING));
            ignore ((!values)#add (((Obj.magic address)#getName ())));
            ignore ((!values)#add (((Obj.magic address)#getStreet ())));
            ignore ((!values)#add (((Obj.magic address)#getCity ())));
            ignore ((!values)#add (((Obj.magic address)#getState ())));
            ignore ((!values)#add (((Obj.magic address)#getCode ())));
            ignore ((!values)#add (((Obj.magic address)#getCountry ())));
            let calendar : java_calendar ref = ref (((java_calendar_get_instance ()) :> java_calendar)) in ();
            let time : string ref = ref ((java_string_of (Obj.repr ((string_of_int ((!calendar)#getTimeInMillis ())))))) in ();
            ignore ((!values)#add (!time));
            ignore (super#insert (!values));
            (self#setDefault ((self#getLastId ())));
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLLOGGING)) then begin
                ignore ((Obj.magic logUtil)#putF ((self#commonStrings)#sUCCESS, (Obj.magic self), "add"))
            end
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLLOGGING)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#fAILURE, (Obj.magic self), "add", e))
            end
        end)
        end [@@warning "-7-20"]

    method add_j2 : 'any1. 'any1 * string -> unit = fun (address, (index : string)) ->
        let address = Obj.repr address in
        begin
        (try
            let values : BasicArrayList.basicArrayList ref = ref (((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList)) in ();
            ignore ((!values)#add (index));
            ignore ((!values)#add (userName));
            ignore ((!values)#add ((StringUtil.getInstance ())#eMPTY_STRING));
            ignore ((!values)#add (((Obj.magic address)#getName ())));
            ignore ((!values)#add (((Obj.magic address)#getStreet ())));
            ignore ((!values)#add (((Obj.magic address)#getCity ())));
            ignore ((!values)#add (((Obj.magic address)#getState ())));
            ignore ((!values)#add (((Obj.magic address)#getCode ())));
            ignore ((!values)#add (((Obj.magic address)#getCountry ())));
            let calendar : java_calendar ref = ref (((java_calendar_get_instance ()) :> java_calendar)) in ();
            let time : string ref = ref ((java_string_of (Obj.repr ((string_of_int ((!calendar)#getTimeInMillis ())))))) in ();
            ignore ((!values)#add (!time));
            ignore (super#insert (!values));
            (self#setDefault ((self#getLastId ())));
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLLOGGING)) then begin
                ignore ((Obj.magic logUtil)#putF ((self#commonStrings)#sUCCESS, (Obj.magic self), "add"))
            end
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLLOGGING)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#fAILURE, (Obj.magic self), "add", e))
            end
        end)
        end [@@warning "-7-20"]
    

    method update : 'any1. 'any1 -> unit = fun (address) ->
        let address = Obj.repr address in
        begin
        (try
            let addressHashMap : java_hash_map ref = ref ((((Obj.magic address)#toHashMap ()) :> java_hash_map)) in ();
            let whereKeyValuePairs : java_hash_map ref = ref ((((Obj.magic (Allbinary_java_null.java_non_null "StdUtil.getInstance" (java_call_static "StdUtil.getInstance" (Obj.repr ()))))#createHashMap ()) :> java_hash_map)) in ();
            ignore ((!whereKeyValuePairs)#put ((StreetAddressData.get_iD ()), ((Obj.magic address)#getId ())));
            ignore ((!whereKeyValuePairs)#put ((UserData.get_uSERNAME ()), userName));
            ignore (super#updateWhere_j2 (!whereKeyValuePairs, !addressHashMap));
            (self#setDefault (((Obj.magic address)#getId ())));
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLLOGGING)) then begin
                ignore ((Obj.magic logUtil)#putF ((self#commonStrings)#sUCCESS, (Obj.magic self), "update"))
            end
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLLOGGING)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#fAILURE, (Obj.magic self), "add", e))
            end
        end)
        end [@@warning "-7-20"]
    

    method getLastId () : string =
        begin
        (super#getLargestIntegerInColumnWhere ((StreetAddressData.get_iD ()), (UserData.get_uSERNAME ()), userName))
        end [@@warning "-7"]
    

    method get : 'return. unit -> 'return = fun () ->
        begin
        (try
            let streetAddressVector : BasicArrayList.basicArrayList ref = ref (((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList)) in ();
            let keyAndValue : java_hash_map ref = ref ((((Obj.magic (Allbinary_java_null.java_non_null "StdUtil.getInstance" (java_call_static "StdUtil.getInstance" (Obj.repr ()))))#createHashMap ()) :> java_hash_map)) in ();
            ignore ((!keyAndValue)#put ((UserData.get_uSERNAME ()), userName));
            let addressList : BasicArrayList.basicArrayList ref = ref (((super#getRows_j1 (!keyAndValue)) :> BasicArrayList.basicArrayList)) in ();
            let size : int ref = ref (((!addressList)#size ())) in ();
            for index = 0 to !size - 1 do
                let addressHashMap : java_hash_map ref = ref (((Obj.magic ((!addressList)#get (index))) :> java_hash_map)) in ();
                let streetAddress : StreetAddress.streetAddress ref = ref (((StreetAddress.new_streetAddress_1_HashMap (!addressHashMap)) :> StreetAddress.streetAddress)) in ();
                if ((Obj.repr (!streetAddress)) != (Obj.repr ((Obj.magic 0)))) then begin
                    ignore ((!streetAddressVector)#add (!streetAddress))
                end
            done;
            (Obj.magic (!streetAddressVector))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLLOGGING)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#fAILURE, (Obj.magic self), (self#commonStrings)#gET, e))
            end;
            (Obj.magic ((Obj.magic 0)))
        end)
        end [@@warning "-7"]

    method get_j0 : 'return. unit -> 'return = fun () ->
        begin
        (try
            let streetAddressVector : BasicArrayList.basicArrayList ref = ref (((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList)) in ();
            let keyAndValue : java_hash_map ref = ref ((((Obj.magic (Allbinary_java_null.java_non_null "StdUtil.getInstance" (java_call_static "StdUtil.getInstance" (Obj.repr ()))))#createHashMap ()) :> java_hash_map)) in ();
            ignore ((!keyAndValue)#put ((UserData.get_uSERNAME ()), userName));
            let addressList : BasicArrayList.basicArrayList ref = ref (((super#getRows_j1 (!keyAndValue)) :> BasicArrayList.basicArrayList)) in ();
            let size : int ref = ref (((!addressList)#size ())) in ();
            for index = 0 to !size - 1 do
                let addressHashMap : java_hash_map ref = ref (((Obj.magic ((!addressList)#get (index))) :> java_hash_map)) in ();
                let streetAddress : StreetAddress.streetAddress ref = ref (((StreetAddress.new_streetAddress_1_HashMap (!addressHashMap)) :> StreetAddress.streetAddress)) in ();
                if ((Obj.repr (!streetAddress)) != (Obj.repr ((Obj.magic 0)))) then begin
                    ignore ((!streetAddressVector)#add (!streetAddress))
                end
            done;
            (Obj.magic (!streetAddressVector))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLLOGGING)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#fAILURE, (Obj.magic self), (self#commonStrings)#gET, e))
            end;
            (Obj.magic ((Obj.magic 0)))
        end)
        end [@@warning "-7"]
    

    method get_j1 : 'return. int -> 'return = fun ((index : int)) ->
        try
        begin
        (try
            let keyAndValue : java_hash_map ref = ref ((((Obj.magic (Allbinary_java_null.java_non_null "StdUtil.getInstance" (java_call_static "StdUtil.getInstance" (Obj.repr ()))))#createHashMap ()) :> java_hash_map)) in ();
            ignore ((!keyAndValue)#put ((UserData.get_uSERNAME ()), userName));
            ignore ((!keyAndValue)#put ((StreetAddressData.get_iD ()), (string_of_int index)));
            let addressHashMap : java_hash_map ref = ref (((super#getRow (!keyAndValue)) :> java_hash_map)) in ();
            if ((Obj.repr (!addressHashMap)) != (Obj.repr ((Obj.magic 0)))) then begin
                raise (Java_return (Obj.repr ((StreetAddress.new_streetAddress_1_HashMap (!addressHashMap)))))
            end else begin
                raise (Java_return (Obj.repr ((Obj.magic 0))))
            end
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLLOGGING)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#fAILURE, (Obj.magic self), (self#commonStrings)#gET, e))
            end;
            (Obj.magic ((Obj.magic 0)))
        end)
        end
        with Java_return value -> Obj.obj value [@@warning "-7"]
    

    method getDefault : 'return. unit -> 'return = fun () ->
        try
        begin
        (try
            let addressHashMap : java_hash_map ref = ref ((((Obj.magic (Allbinary_java_null.java_non_null "StdUtil.getInstance" (java_call_static "StdUtil.getInstance" (Obj.repr ()))))#createHashMap ()) :> java_hash_map)) in ();
            let updateKeyAndValue : java_hash_map ref = ref ((((Obj.magic (Allbinary_java_null.java_non_null "StdUtil.getInstance" (java_call_static "StdUtil.getInstance" (Obj.repr ()))))#createHashMap ()) :> java_hash_map)) in ();
            ignore ((!updateKeyAndValue)#put ((StreetAddressData.get_dEFAULT ()), (StreetAddressData.get_dEFAULT ())));
            ignore ((!updateKeyAndValue)#put ((UserData.get_uSERNAME ()), userName));
            addressHashMap := (super#getRow (!updateKeyAndValue));
            if ((Obj.repr (!addressHashMap)) != (Obj.repr ((Obj.magic 0)))) then begin
                let streetAddress : StreetAddress.streetAddress ref = ref (((StreetAddress.new_streetAddress_1_HashMap (!addressHashMap)) :> StreetAddress.streetAddress)) in ();
                if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLLOGGING)) then begin
                    ignore ((Obj.magic logUtil)#putF ((self#commonStrings)#sUCCESS, (Obj.magic self), "getDefault"))
                end;
                raise (Java_return (Obj.repr (!streetAddress)))
            end else begin
                if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLLOGGING)) then begin
                    ignore ((Obj.magic logUtil)#putF ("No Default Address Found", (Obj.magic self), "getDefault"))
                end;
                raise (Java_return (Obj.repr ((Obj.magic 0))))
            end
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLLOGGING)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#fAILURE, (Obj.magic self), "getDefault", e))
            end;
            (Obj.magic ((Obj.magic 0)))
        end)
        end
        with Java_return value -> Obj.obj value [@@warning "-7"]
    

    method setDefault ((value : string)) : unit =
        begin
        (try
            let updateKeyAndValue : java_hash_map ref = ref ((((Obj.magic (Allbinary_java_null.java_non_null "StdUtil.getInstance" (java_call_static "StdUtil.getInstance" (Obj.repr ()))))#createHashMap ()) :> java_hash_map)) in ();
            let whereKeyAndValue : java_hash_map ref = ref ((((Obj.magic (Allbinary_java_null.java_non_null "StdUtil.getInstance" (java_call_static "StdUtil.getInstance" (Obj.repr ()))))#createHashMap ()) :> java_hash_map)) in ();
            ignore ((!whereKeyAndValue)#put ((UserData.get_uSERNAME ()), userName));
            let streetAddress : StreetAddress.streetAddress ref = ref (((self#getDefault ()) :> StreetAddress.streetAddress)) in ();
            if ((Obj.repr (!streetAddress)) != (Obj.repr ((Obj.magic 0)))) then begin
                ignore ((!updateKeyAndValue)#put ((StreetAddressData.get_dEFAULT ()), (StringUtil.getInstance ())#eMPTY_STRING));
                ignore ((!whereKeyAndValue)#put ((StreetAddressData.get_iD ()), ((!streetAddress)#getId ())));
                ignore (super#updateWhere_j2 (!whereKeyAndValue, !updateKeyAndValue))
            end;
            ignore ((!whereKeyAndValue)#put ((StreetAddressData.get_iD ()), value));
            ignore ((!updateKeyAndValue)#put ((StreetAddressData.get_dEFAULT ()), (StreetAddressData.get_dEFAULT ())));
            ignore (super#updateWhere_j2 (!whereKeyAndValue, !updateKeyAndValue));
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLLOGGING)) then begin
                ignore ((Obj.magic logUtil)#putF ((self#commonStrings)#sUCCESS, (Obj.magic self), "setDefault"))
            end
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLLOGGING)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#fAILURE, (Obj.magic self), "setShippingAddress", e))
            end
        end)
        end [@@warning "-7"]
    

    method getUserName () : string =
        begin
        userName
        end [@@warning "-7"]
    

    method createTableStatement () : string =
        begin
        let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
        ignore (((((((((((((((((((((((((((!stringBuffer)#append ((self#sqlStrings)#cREATE_TABLE))#append ((self#getTableName ())))#append ((self#sqlStrings)#sTART))#append ((StreetAddressData.get_iD ())))#append ((self#sqlTypeStrings)#mAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL))#append ((UserData.get_uSERNAME ())))#append ((self#sqlTypeStrings)#mAX_CHAR_COLUMN_NOT_NULL))#append ((StreetAddressData.get_dEFAULT ())))#append ((self#sqlTypeStrings)#mAX_CHAR_COLUMN_NOT_NULL))#append ((StreetAddressData.get_nAME ())))#append ((self#sqlTypeStrings)#mAX_CHAR_COLUMN_NOT_NULL))#append ((StreetAddressData.get_sTREET ())))#append ((self#sqlTypeStrings)#mAX_CHAR_COLUMN))#append ((StreetAddressData.get_cITY ())))#append ((self#sqlTypeStrings)#mAX_CHAR_COLUMN))#append ((StreetAddressData.get_sTATE ())))#append ((self#sqlTypeStrings)#mAX_CHAR_COLUMN))#append ((StreetAddressData.get_cODE ())))#append ((self#sqlTypeStrings)#mAX_CHAR_COLUMN))#append ((StreetAddressData.get_cOUNTRY ())))#append ((self#sqlTypeStrings)#mAX_CHAR_COLUMN))#append ((EntryData.getInstance ())#tIMECREATED))#append ((self#sqlTypeStrings)#mAX_BIG_INT_UNSIGNED_NOT_NULL))#append ((self#sqlStrings)#pRIMARY_KEY))#append ((StreetAddressData.get_iD ())))#append ((self#sqlStrings)#eND));
        (java_string_of (Obj.repr (!stringBuffer)))
        end [@@warning "-7"]
    

    method createTable_j0 () : string =
        begin
        (super#createTable ((self#createTableStatement ())))
        end [@@warning "-7"]
    

    method drop () : string =
        begin
        (super#dropTable ())
        end [@@warning "-7"]
    

    method dropTable () : string =
        begin
        (super#dropTable ())
        end [@@warning "-7"]

    initializer
      begin
        let jskip = !jskip_streetAddressesEntity in jskip_streetAddressesEntity := false;
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        ();
        if not jskip then begin ();
        (* super(...) is the inherit clause *) ()
        end
      end
    method jvmBinaryClassName () = "org.allbinary.data.tables.user.address.StreetAddressesEntity"
  end [@@warning "-20"]
(* Java overloaded constructors: an OCaml class has one constructor *)
let jinit_streetAddressesEntity_1 (jself : Obj.t) ((userName_arg : string)) : unit =
  let self : streetAddressesEntity = Obj.magic jself in
        (* super(...) is the inherit clause *) ();
        self#set_userName (userName_arg);
  ignore self [@@warning "-26-27-32"]
let () = java_register_constructor "StreetAddressesEntity" (fun arguments -> Obj.repr (new streetAddressesEntity (Obj.obj arguments)))
let new_streetAddressesEntity_1 jarguments =
  let self = new streetAddressesEntity () in
  jinit_streetAddressesEntity_1 (Obj.repr self) jarguments;
  self
let () = java_register_constructor "StreetAddressesEntity:1" (fun arguments -> Obj.repr (new_streetAddressesEntity_1 (Obj.obj arguments)))


