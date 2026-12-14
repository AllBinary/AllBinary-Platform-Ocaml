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
(* package org.allbinary.logic.communication.sql *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.sql.ResultSet *)
(* import java.util.HashMap *)
(* import java.util.Set *)
(* import org.allbinary.business.init.db.DbConnectionInfo *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.string.StringMaker *)
(* import org.allbinary.globals.GLOBALS2 *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

class abSqlBean ((databaseConnectionInfoInterface_arg : DbConnectionInfo.dbConnectionInfo)) =
  object (self)
    inherit AbSqlRow.abSqlRow (databaseConnectionInfoInterface_arg)
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable mETHOD_GET_FIELD : string = ""
    method mETHOD_GET_FIELD = mETHOD_GET_FIELD
    method set_mETHOD_GET_FIELD value' = mETHOD_GET_FIELD <- value'
    val mutable mETHOD_IS_SUBSET_OF_ENTRY : string = ""
    method mETHOD_IS_SUBSET_OF_ENTRY = mETHOD_IS_SUBSET_OF_ENTRY
    method set_mETHOD_IS_SUBSET_OF_ENTRY value' = mETHOD_IS_SUBSET_OF_ENTRY <- value'
    
    

    method getField ((key : string), (value : string), (requestedField : string)) : string =
        try
        begin
        let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
        ignore ((!stringBuffer)#append ((self#sqlStrings)#sELECT));
        ignore ((!stringBuffer)#append (requestedField));
        ignore ((!stringBuffer)#append ((self#sqlStrings)#fROM));
        ignore ((!stringBuffer)#append ((self#getTableName ())));
        ignore ((!stringBuffer)#append ((self#sqlStrings)#wHERE));
        ignore ((!stringBuffer)#append (key));
        ignore ((!stringBuffer)#append ((self#sqlStrings)#eQUAL_QUOTE));
        ignore ((!stringBuffer)#append (value));
        ignore ((!stringBuffer)#append ((self#sqlStrings)#cLOSE_QUOTE));
        let sqlStatement : string ref = ref ((java_string_of (Obj.repr (!stringBuffer)))) in ();
        (try
            let field : string ref = ref ((self#stringUtil)#eMPTY_STRING) in ();
            let rset : Obj.t ref = ref ((Obj.repr (self#executeSQLStatement (!sqlStatement)))) in ();
            while ((Obj.magic (!rset))#next ()) do
                field := ((Obj.magic (!rset))#getString (requestedField));
                if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLLOGGING)) then begin
                    ignore ((!stringBuffer)#delete (0, ((!stringBuffer)#length ())));
                    ignore ((!stringBuffer)#append ((self#sqlStrings)#sQL_STATEMENT_LABEL));
                    ignore ((!stringBuffer)#append (!sqlStatement));
                    ignore ((!stringBuffer)#append ((self#sqlStrings)#fIELD_VALUE));
                    ignore ((!stringBuffer)#append (!field));
                    ignore ((Obj.magic logUtil)#putF ((java_string_of (Obj.repr (!stringBuffer))), (Obj.magic self), mETHOD_GET_FIELD))
                end;
                raise (Java_return (Obj.repr (!field)))
            done;
            (Obj.magic 0)
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLLOGGINGERROR)) then begin
                ignore ((Obj.magic logUtil)#put (((self#fAILED_SQL_STATEMENT) ^ !sqlStatement), (Obj.magic self), mETHOD_GET_FIELD, e))
            end;
            ((self#fAILED_SQL_STATEMENT) ^ !sqlStatement)
        end)
        end
        with Java_return value -> Obj.obj value [@@warning "-7"]

    method getField_j3 ((key : string), (value : string), (requestedField : string)) : string =
        try
        begin
        let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
        ignore ((!stringBuffer)#append ((self#sqlStrings)#sELECT));
        ignore ((!stringBuffer)#append (requestedField));
        ignore ((!stringBuffer)#append ((self#sqlStrings)#fROM));
        ignore ((!stringBuffer)#append ((self#getTableName ())));
        ignore ((!stringBuffer)#append ((self#sqlStrings)#wHERE));
        ignore ((!stringBuffer)#append (key));
        ignore ((!stringBuffer)#append ((self#sqlStrings)#eQUAL_QUOTE));
        ignore ((!stringBuffer)#append (value));
        ignore ((!stringBuffer)#append ((self#sqlStrings)#cLOSE_QUOTE));
        let sqlStatement : string ref = ref ((java_string_of (Obj.repr (!stringBuffer)))) in ();
        (try
            let field : string ref = ref ((self#stringUtil)#eMPTY_STRING) in ();
            let rset : Obj.t ref = ref ((Obj.repr (self#executeSQLStatement (!sqlStatement)))) in ();
            while ((Obj.magic (!rset))#next ()) do
                field := ((Obj.magic (!rset))#getString (requestedField));
                if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLLOGGING)) then begin
                    ignore ((!stringBuffer)#delete (0, ((!stringBuffer)#length ())));
                    ignore ((!stringBuffer)#append ((self#sqlStrings)#sQL_STATEMENT_LABEL));
                    ignore ((!stringBuffer)#append (!sqlStatement));
                    ignore ((!stringBuffer)#append ((self#sqlStrings)#fIELD_VALUE));
                    ignore ((!stringBuffer)#append (!field));
                    ignore ((Obj.magic logUtil)#putF ((java_string_of (Obj.repr (!stringBuffer))), (Obj.magic self), mETHOD_GET_FIELD))
                end;
                raise (Java_return (Obj.repr (!field)))
            done;
            (Obj.magic 0)
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLLOGGINGERROR)) then begin
                ignore ((Obj.magic logUtil)#put (((self#fAILED_SQL_STATEMENT) ^ !sqlStatement), (Obj.magic self), mETHOD_GET_FIELD, e))
            end;
            ((self#fAILED_SQL_STATEMENT) ^ !sqlStatement)
        end)
        end
        with Java_return value -> Obj.obj value [@@warning "-7"]
    

    method getField_j2 ((keysAndValues : java_hash_map), (requestedField : string)) : string =
        try
        begin
        let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
        ignore ((!stringBuffer)#append ((self#sqlStrings)#sELECT));
        ignore ((!stringBuffer)#append (requestedField));
        ignore ((!stringBuffer)#append ((self#sqlStrings)#fROM));
        ignore ((!stringBuffer)#append ((self#getTableName ())));
        ignore ((!stringBuffer)#append ((self#sqlStrings)#wHERE));
        (try
            let field : string ref = ref ((self#stringUtil)#eMPTY_STRING) in ();
            let set : Obj.t ref = ref ((Obj.repr (keysAndValues#keySet ()))) in ();
            let keyArray : Obj.t array ref = ref (((Obj.magic (!set))#toArray ())) in ();
            let size : int ref = ref ((Array.length (!keyArray))) in ();
            let key : string ref = ref ("") in ();
            let value : string ref = ref ("") in ();
            for i = 0 to !size - 1 do
                key := (Obj.magic !keyArray.(i));
                value := (java_string_of (Obj.repr ((Obj.magic (keysAndValues#get (!key))))));
                ignore ((!stringBuffer)#append (!key));
                ignore ((!stringBuffer)#append ((self#sqlStrings)#eQUAL_QUOTE));
                ignore ((!stringBuffer)#append (!value));
                ignore ((!stringBuffer)#append ((self#sqlStrings)#cLOSE_QUOTE));
                if (i < (!size - 1)) then begin
                    ignore ((!stringBuffer)#append ((self#sqlStrings)#aND))
                end
            done;
            let sqlStatement : string ref = ref ((java_string_of (Obj.repr (!stringBuffer)))) in ();
            let rset : Obj.t ref = ref ((Obj.repr (self#executeSQLStatement (!sqlStatement)))) in ();
            while ((Obj.magic (!rset))#next ()) do
                field := ((Obj.magic (!rset))#getString (requestedField));
                if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLLOGGING)) then begin
                    ignore ((!stringBuffer)#delete (0, ((!stringBuffer)#length ())));
                    ignore ((!stringBuffer)#append ((self#sqlStrings)#sQL_STATEMENT_LABEL));
                    ignore ((!stringBuffer)#append (!sqlStatement));
                    ignore ((!stringBuffer)#append ((self#sqlStrings)#fIELD_VALUE));
                    ignore ((!stringBuffer)#append (!field));
                    ignore ((Obj.magic logUtil)#putF ((java_string_of (Obj.repr (!stringBuffer))), (Obj.magic self), mETHOD_GET_FIELD))
                end;
                raise (Java_return (Obj.repr (!field)))
            done;
            (Obj.magic 0)
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            let sqlStatement : string ref = ref ((java_string_of (Obj.repr (!stringBuffer)))) in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLLOGGINGERROR)) then begin
                ignore ((Obj.magic logUtil)#put (((self#fAILED_SQL_STATEMENT) ^ !sqlStatement), (Obj.magic self), mETHOD_GET_FIELD, e))
            end;
            ((self#fAILED_SQL_STATEMENT) ^ !sqlStatement)
        end)
        end
        with Java_return value -> Obj.obj value [@@warning "-7"]
    

    method isSubsetOfEntry ((key : string), (value : string), (columnsAndValues : java_hash_map)) : string =
        try
        begin
        let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
        ignore ((!stringBuffer)#append ((self#sqlStrings)#sELECT));
        (try
            let keyArray : Obj.t array ref = ref (((columnsAndValues#keySet ())#toArray ())) in ();
            let size : int ref = ref ((Array.length (!keyArray))) in ();
            ignore ((!stringBuffer)#append ((self#commonSeps)#sPACE));
            ignore ((!stringBuffer)#append (key));
            for i = 0 to !size - 1 do
                ignore ((!stringBuffer)#append ((self#commonSeps)#sPACE));
                ignore ((!stringBuffer)#append ((java_string_of (Obj.repr !keyArray.(i)))))
            done;
            ignore ((!stringBuffer)#append ((self#sqlStrings)#fROM));
            ignore ((!stringBuffer)#append ((self#getTableName ())));
            ignore ((!stringBuffer)#append ((self#sqlStrings)#wHERE));
            ignore ((!stringBuffer)#append (key));
            ignore ((!stringBuffer)#append ((self#sqlStrings)#eQUAL_QUOTE));
            ignore ((!stringBuffer)#append (value));
            ignore ((!stringBuffer)#append ((self#sqlStrings)#cLOSE_QUOTE));
            let sqlStatement : string ref = ref ((java_string_of (Obj.repr (!stringBuffer)))) in ();
            let rset : Obj.t ref = ref ((Obj.repr (self#executeSQLStatement (!sqlStatement)))) in ();
            let columnName : string ref = ref ("") in ();
            let field : string ref = ref ("") in ();
            while ((Obj.magic (!rset))#next ()) do
                let keyArray2 : Obj.t array ref = ref (((columnsAndValues#keySet ())#toArray ())) in ();
                let size2 : int ref = ref ((Array.length (!keyArray2))) in ();
                for i = 0 to !size2 - 1 do
                    columnName := (java_string_of (Obj.repr !keyArray2.(i)));
                    field := (java_string_of (Obj.repr ((Obj.magic (!rset))#getObject (!columnName))));
                    if ((String.compare (!field) ((Obj.magic (columnsAndValues#get (!columnName))))) != 0) then begin
                        raise (Java_return (Obj.repr ((GLOBALS2.get_nOTASUBSET ()))))
                    end
                done
            done;
            if (((Obj.magic (!rset))#getRow ()) != 1) then begin
                raise (Java_return (Obj.repr ((GLOBALS2.get_nOTASUBSET ()))))
            end else begin
                raise (Java_return (Obj.repr ((GLOBALS2.get_iSASUBSET ()))))
            end
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            let sqlStatement : string ref = ref ((java_string_of (Obj.repr (!stringBuffer)))) in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLLOGGINGERROR)) then begin
                ignore ((Obj.magic logUtil)#put (((self#fAILED_SQL_STATEMENT) ^ !sqlStatement), (Obj.magic self), mETHOD_IS_SUBSET_OF_ENTRY, e))
            end;
            ((self#fAILED_SQL_STATEMENT) ^ !sqlStatement)
        end)
        end
        with Java_return value -> Obj.obj value [@@warning "-7"]

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        mETHOD_GET_FIELD <- "getField";
        mETHOD_IS_SUBSET_OF_ENTRY <- "isSubsetOfEntry";
        ();
        (* super(...) is the inherit clause *) ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.communication.sql.AbSqlBean"
  end [@@warning "-20"]
let () = java_register_constructor "AbSqlBean" (fun arguments -> Obj.repr (new abSqlBean (Obj.obj arguments)))


