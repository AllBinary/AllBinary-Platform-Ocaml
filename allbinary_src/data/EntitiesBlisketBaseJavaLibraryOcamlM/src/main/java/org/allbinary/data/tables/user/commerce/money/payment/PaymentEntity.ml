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
(* package org.allbinary.data.tables.user.commerce.money.payment *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.util.Calendar *)
(* import java.util.HashMap *)
(* import java.util.Random *)
(* import org.allbinary.util.BasicArrayList *)
(* import org.allbinary.util.BasicArrayListD *)
(* import org.allbinary.business.entry.EntryData *)
(* import org.allbinary.business.init.db.UserDbInitInfo *)
(* import org.allbinary.business.user.UserData *)
(* import org.allbinary.business.user.commerce.money.payment.Payment *)
(* import org.allbinary.business.user.commerce.money.payment.PaymentData *)
(* import org.allbinary.business.user.commerce.money.payment.PaymentInterface *)
(* import org.allbinary.data.generator.PaymentIdGenerator *)
(* import org.allbinary.logic.StdUtil *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.communication.sql.AbSqlBean *)
(* import org.allbinary.logic.control.crypt.SuperCrypt *)
(* import org.allbinary.logic.string.StringMaker *)
(* import org.allbinary.logic.string.StringUtil *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

class paymentEntity () =
  object (self)
    inherit AbSqlBean.abSqlBean ((Obj.obj (java_new "UserDbInitInfo" (Obj.repr ())))) as super
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable tableName : string = ""
    method tableName = tableName
    method set_tableName value' = tableName <- value'
    
    

    method getLastId ((userName : string)) : string =
        begin
        (super#getLargestIntegerInColumnWhere ((PaymentData.get_iD ()), (UserData.get_uSERNAME ()), userName))
        end [@@warning "-7"]
    

    method setDefault ((userName : string), (index : int)) : unit =
        begin
        (try
            let updateKeyAndValue : java_hash_map ref = ref ((((Obj.magic (Allbinary_java_null.java_non_null "StdUtil.getInstance" (java_call_static "StdUtil.getInstance" (Obj.repr ()))))#createHashMap ()) :> java_hash_map)) in ();
            let whereKeyAndValue : java_hash_map ref = ref ((((Obj.magic (Allbinary_java_null.java_non_null "StdUtil.getInstance" (java_call_static "StdUtil.getInstance" (Obj.repr ()))))#createHashMap ()) :> java_hash_map)) in ();
            ignore ((!whereKeyAndValue)#put ((UserData.get_uSERNAME ()), userName));
            let paymentInterface : PaymentInterface.paymentInterface ref = ref (((self#getDefault (userName)) :> PaymentInterface.paymentInterface)) in ();
            if ((Obj.repr (!paymentInterface)) != (Obj.repr ((Obj.magic 0)))) then begin
                ignore ((!updateKeyAndValue)#put ((EntryData.getInstance ())#dEFAULT, (StringUtil.getInstance ())#eMPTY_STRING));
                ignore ((!whereKeyAndValue)#put ((PaymentData.get_iD ()), ((!paymentInterface)#getId ())));
                ignore (super#updateWhere_j2 (!whereKeyAndValue, !updateKeyAndValue))
            end;
            ignore ((!updateKeyAndValue)#put ((EntryData.getInstance ())#dEFAULT, (EntryData.getInstance ())#dEFAULT));
            ignore ((!whereKeyAndValue)#put ((PaymentData.get_iD ()), (string_of_int index)));
            ignore (super#updateWhere_j2 (!whereKeyAndValue, !updateKeyAndValue));
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLLOGGING)) then begin
                ignore ((Obj.magic logUtil)#putF ((self#commonStrings)#sUCCESS, (Obj.magic self), "setDefault"))
            end
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLLOGGING)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#fAILURE, (Obj.magic self), "setDefault", e))
            end
        end)
        end [@@warning "-7"]
    

    method get : 'return. string -> 'return = fun ((userName : string)) ->
        begin
        (try
            let paymentVector : BasicArrayList.basicArrayList ref = ref (((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList)) in ();
            let keyAndValue : java_hash_map ref = ref ((((Obj.magic (Allbinary_java_null.java_non_null "StdUtil.getInstance" (java_call_static "StdUtil.getInstance" (Obj.repr ()))))#createHashMap ()) :> java_hash_map)) in ();
            ignore ((!keyAndValue)#put ((UserData.get_uSERNAME ()), userName));
            let paymentList : BasicArrayList.basicArrayList ref = ref (((super#getRows_j1 (!keyAndValue)) :> BasicArrayList.basicArrayList)) in ();
            let size : int ref = ref (((!paymentList)#size ())) in ();
            for index = 0 to !size - 1 do
                let paymentHashMap : java_hash_map ref = ref (((Obj.magic ((!paymentList)#get (index))) :> java_hash_map)) in ();
                let payment : Payment.payment ref = ref (((Payment.new_payment_1_HashMap (!paymentHashMap)) :> Payment.payment)) in ();
                if ((Obj.repr (!payment)) != (Obj.repr ((Obj.magic 0)))) then begin
                    ignore ((!paymentVector)#add (!payment))
                end
            done;
            (Obj.magic (!paymentVector))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLLOGGING)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#fAILURE, (Obj.magic self), (self#commonStrings)#gET, e))
            end;
            (Obj.magic ((Obj.magic 0)))
        end)
        end [@@warning "-7"]
    

    method getDefault : 'return. string -> 'return = fun ((userName : string)) ->
        try
        begin
        (try
            let paymentHashMap : java_hash_map ref = ref ((((Obj.magic (Allbinary_java_null.java_non_null "StdUtil.getInstance" (java_call_static "StdUtil.getInstance" (Obj.repr ()))))#createHashMap ()) :> java_hash_map)) in ();
            let updateKeyAndValue : java_hash_map ref = ref ((((Obj.magic (Allbinary_java_null.java_non_null "StdUtil.getInstance" (java_call_static "StdUtil.getInstance" (Obj.repr ()))))#createHashMap ()) :> java_hash_map)) in ();
            ignore ((!updateKeyAndValue)#put ((EntryData.getInstance ())#dEFAULT, (EntryData.getInstance ())#dEFAULT));
            ignore ((!updateKeyAndValue)#put ((UserData.get_uSERNAME ()), userName));
            paymentHashMap := (super#getRow (!updateKeyAndValue));
            if ((Obj.repr (!paymentHashMap)) != (Obj.repr ((Obj.magic 0)))) then begin
                let payment : Payment.payment ref = ref (((Payment.new_payment_1_HashMap (!paymentHashMap)) :> Payment.payment)) in ();
                if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLLOGGING)) then begin
                    ignore ((Obj.magic logUtil)#putF ((self#commonStrings)#sUCCESS, (Obj.magic self), "getDefault"))
                end;
                raise (Java_return (Obj.repr ((Obj.magic !payment))))
            end else begin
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
    

    method remove ((userName : string), (index : int)) : unit =
        begin
        (try
            let whereHashMap : java_hash_map ref = ref ((((Obj.magic (Allbinary_java_null.java_non_null "StdUtil.getInstance" (java_call_static "StdUtil.getInstance" (Obj.repr ()))))#createHashMap ()) :> java_hash_map)) in ();
            ignore ((!whereHashMap)#put ((UserData.get_uSERNAME ()), userName));
            ignore ((!whereHashMap)#put ((PaymentData.get_iD ()), (Obj.magic (string_of_int index))));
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
    

    method add : 'any2. string * 'any2 -> unit = fun ((userName : string), paymentInterface) ->
        let paymentInterface = Obj.repr paymentInterface in
        begin
        (try
            let vector : BasicArrayList.basicArrayList ref = ref (((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList)) in ();
            ignore ((!vector)#add (((new PaymentIdGenerator.paymentIdGenerator ())#getNext ())));
            ignore ((!vector)#add (userName));
            ignore ((!vector)#add ((StringUtil.getInstance ())#eMPTY_STRING));
            ignore ((!vector)#add (((Obj.magic paymentInterface)#getName ())));
            ignore ((!vector)#add (((Obj.magic paymentInterface)#getType ())));
            ignore ((!vector)#add (((Obj.magic paymentInterface)#getExpiration ())));
            let random : int ref = ref (((Obj.obj (java_new "Random" (Obj.repr ())))#nextIntBound ((Obj.magic (java_call_static "SuperCrypt.get_kEYMAX" (Obj.repr ())))))) in ();
            ignore ((!vector)#add (((Obj.obj (java_new "SuperCrypt" (Obj.repr (!random))))#encrypt (((Obj.magic paymentInterface)#getNumber ())))));
            ignore ((!vector)#add ((string_of_int !random)));
            let calendar : java_calendar ref = ref (((java_calendar_get_instance ()) :> java_calendar)) in ();
            let time : string ref = ref ((java_string_of (Obj.repr ((string_of_int ((!calendar)#getTimeInMillis ())))))) in ();
            ignore ((!vector)#add (!time));
            ignore (super#insert (!vector));
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLLOGGING)) then begin
                ignore ((Obj.magic logUtil)#putF ((self#commonStrings)#sUCCESS, (Obj.magic self), "add"))
            end
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLLOGGING)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#fAILURE, (Obj.magic self), "add", e))
            end
        end)
        end [@@warning "-7-20"]
    

    method createTableStatement () : string =
        begin
        let entryData : EntryData.entryData ref = ref (((EntryData.getInstance ()) :> EntryData.entryData)) in ();
        let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
        ignore (((((((((((((((((((((((((!stringBuffer)#append ((self#sqlStrings)#cREATE_TABLE))#append (tableName))#append ((self#sqlStrings)#sTART))#append ((PaymentData.get_iD ())))#append ((self#sqlTypeStrings)#mAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL))#append ((UserData.get_uSERNAME ())))#append ((self#sqlTypeStrings)#mAX_CHAR_COLUMN_NOT_NULL))#append ((!entryData)#dEFAULT))#append ((self#sqlTypeStrings)#mAX_CHAR_COLUMN_NOT_NULL))#append ((PaymentData.get_nAME ())))#append ((self#sqlTypeStrings)#mAX_CHAR_COLUMN_NOT_NULL))#append ((PaymentData.get_tYPE ())))#append ((self#sqlTypeStrings)#mAX_CHAR_COLUMN_NOT_NULL))#append ((PaymentData.get_eXPIRATION ())))#append ((self#sqlTypeStrings)#mAX_CHAR_COLUMN_NOT_NULL))#append ((PaymentData.get_nUMBER ())))#append ((self#sqlTypeStrings)#mAX_CHAR_COLUMN_NOT_NULL))#append ((!entryData)#eNCRYPTION))#append ((self#sqlTypeStrings)#mAX_BIG_INT_UNSIGNED_NOT_NULL))#append ((!entryData)#tIMECREATED))#append ((self#sqlTypeStrings)#mAX_BIG_INT_UNSIGNED_NOT_NULL))#append ((self#sqlStrings)#pRIMARY_KEY))#append ((PaymentData.get_iD ())))#append ((self#sqlStrings)#eND));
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
    

    method insert : 'any1. 'any1 -> unit = fun (values) ->
        let values = Obj.repr values in
        begin
        ignore (super#insert ((Obj.magic values)))
        end [@@warning "-7-20"]
    

    method dropTable () : string =
        begin
        (super#dropTable ())
        end [@@warning "-7"]

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        tableName <- "payment";
        ();
        (* super(...) is the inherit clause *) ();
        ignore (self#setTableName (tableName))
      end
    method jvmBinaryClassName () = "org.allbinary.data.tables.user.commerce.money.payment.PaymentEntity"
  end [@@warning "-20"]
let () = java_register_constructor "PaymentEntity" (fun arguments -> Obj.repr (new paymentEntity (Obj.obj arguments)))


