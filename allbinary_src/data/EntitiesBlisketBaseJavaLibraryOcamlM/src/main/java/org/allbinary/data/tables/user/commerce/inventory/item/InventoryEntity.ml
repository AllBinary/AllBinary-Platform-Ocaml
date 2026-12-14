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
(* package org.allbinary.data.tables.user.commerce.inventory.item *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.util.HashMap *)
(* import org.allbinary.util.BasicArrayList *)
(* import org.allbinary.util.BasicArrayListD *)
(* import org.allbinary.business.context.modules.storefront.StoreFrontInterface *)
(* import org.allbinary.business.entry.EntryData *)
(* import org.allbinary.business.init.db.InventoryDbInitInfo *)
(* import org.allbinary.business.user.commerce.inventory.item.BasicItem *)
(* import org.allbinary.business.user.commerce.inventory.item.BasicItemData *)
(* import org.allbinary.business.user.commerce.inventory.item.ItemInterface *)
(* import org.allbinary.business.user.commerce.money.MoneyException *)
(* import org.allbinary.logic.StdUtil *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.communication.sql.AbSqlBean *)
(* import org.allbinary.logic.string.StringMaker *)
(* import org.allbinary.logic.string.StringValidationUtil *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

class inventoryEntity () =
  object (self)
    inherit AbSqlBean.abSqlBean (((new InventoryDbInitInfo.inventoryDbInitInfo ()) : InventoryDbInitInfo.inventoryDbInitInfo :> DbConnectionInfo.dbConnectionInfo)) as super
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable basicItemData : BasicItemData.basicItemData = (Obj.magic 0)
    method basicItemData = basicItemData
    method set_basicItemData value' = basicItemData <- value'
    val mutable tableName : string = ""
    method tableName = tableName
    method set_tableName value' = tableName <- value'
    
    

    method insert : 'any1. 'any1 -> unit = fun (values) ->
        let values = Obj.repr values in
        begin
        (try
            ignore (super#insert ((Obj.magic values)));
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLLOGGING)) then begin
                ignore ((Obj.magic logUtil)#putF ((self#commonStrings)#sUCCESS, (Obj.magic self), iNSERT))
            end
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLLOGGING)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#fAILURE, (Obj.magic self), iNSERT, e))
            end
        end)
        end [@@warning "-7-20"]
    

    method delete ((value : string)) : unit =
        begin
        (try
            ignore (super#deleteWhere_j2 (basicItemData#iD, value));
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLLOGGING)) then begin
                ignore ((Obj.magic logUtil)#putF ((self#commonStrings)#sUCCESS, (Obj.magic self), (self#commonStrings)#delete))
            end
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLLOGGING)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#fAILURE, (Obj.magic self), (self#commonStrings)#delete, e))
            end
        end)
        end [@@warning "-7"]
    

    method getItems : 'any1 'return. 'any1 -> 'return = fun (storeFrontInterface) ->
        let storeFrontInterface = Obj.repr storeFrontInterface in
        begin
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLLOGGING)) then begin
            ignore ((Obj.magic logUtil)#putF (("Getting Items For: " ^ ((Obj.magic storeFrontInterface)#getName ())), (Obj.magic self), "getItems"))
        end;
        let itemVector : BasicArrayList.basicArrayList ref = ref (((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList)) in ();
        let keysAndValues : java_hash_map ref = ref ((((Obj.magic (Allbinary_java_null.java_non_null "StdUtil.getInstance" (java_call_static "StdUtil.getInstance" (Obj.repr ()))))#createHashMap ()) :> java_hash_map)) in ();
        let itemHashMapVector : BasicArrayList.basicArrayList ref = ref (((super#getRows_j1 (!keysAndValues)) :> BasicArrayList.basicArrayList)) in ();
        let size : int ref = ref (((!itemHashMapVector)#size ())) in ();
        for i = 0 to !size - 1 do
            let itemHashMap : java_hash_map ref = ref (((Obj.magic ((!itemHashMapVector)#get (i))) :> java_hash_map)) in ();
            if ((Obj.repr (!itemHashMap)) != (Obj.repr ((Obj.magic 0)))) then begin
                let category : string ref = ref ((Obj.magic ((!itemHashMap)#get (basicItemData#cATEGORY)))) in ();
                if ((not ((StringValidationUtil.getInstance ())#isEmpty (!category))) && (String.starts_with ~prefix:(((Obj.magic storeFrontInterface)#getCategoryPath ())) (!category))) then begin
                    ignore ((!itemVector)#add ((BasicItem.new_basicItem_1 (!itemHashMap))))
                end
            end
        done;
        (Obj.magic (!itemVector))
        end [@@warning "-7-20"]
    

    method getItem : 'return. string -> 'return = fun ((id : string)) ->
        try
        begin
        let keysAndValues : java_hash_map ref = ref ((((Obj.magic (Allbinary_java_null.java_non_null "StdUtil.getInstance" (java_call_static "StdUtil.getInstance" (Obj.repr ()))))#createHashMap ()) :> java_hash_map)) in ();
        ignore ((!keysAndValues)#put (basicItemData#iD, id));
        let itemHashMap : java_hash_map ref = ref (((super#getRow (!keysAndValues)) :> java_hash_map)) in ();
        if ((Obj.repr (!itemHashMap)) != (Obj.repr ((Obj.magic 0)))) then begin
            raise (Java_return (Obj.repr ((BasicItem.new_basicItem_1 (!itemHashMap)))))
        end else begin
            raise (Java_return (Obj.repr ((Obj.magic 0))))
        end
        end
        with Java_return value -> Obj.obj value [@@warning "-7"]
    

    method getWeight ((id : string)) : string =
        begin
        (super#getField_j3 (basicItemData#iD, id, basicItemData#wEIGHT))
        end [@@warning "-7"]
    

    method createTableStatement () : string =
        begin
        let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
        ignore ((!stringBuffer)#append ((self#sqlStrings)#cREATE_TABLE));
        ignore ((!stringBuffer)#append (tableName));
        ignore ((!stringBuffer)#append ((self#sqlStrings)#sTART));
        ignore ((!stringBuffer)#append (basicItemData#iD));
        ignore ((!stringBuffer)#append ((self#sqlTypeStrings)#mAX_BIG_INT_UNSIGNED_NOT_NULL));
        ignore ((!stringBuffer)#append (basicItemData#nUMBER));
        ignore ((!stringBuffer)#append ((self#sqlTypeStrings)#mAX_BIG_INT_UNSIGNED_NOT_NULL));
        ignore ((!stringBuffer)#append (basicItemData#iNBASKETS));
        ignore ((!stringBuffer)#append ((self#sqlTypeStrings)#mAX_BIG_INT_UNSIGNED_NOT_NULL));
        ignore ((!stringBuffer)#append (basicItemData#wEIGHT));
        ignore ((!stringBuffer)#append (" VARCHAR(20) NOT NULL,"));
        ignore ((!stringBuffer)#append ((EntryData.getInstance ())#eNABLE));
        ignore ((!stringBuffer)#append ((self#sqlTypeStrings)#mAX_CHAR_COLUMN_NOT_NULL));
        ignore ((!stringBuffer)#append (basicItemData#nEWORUSED));
        ignore ((!stringBuffer)#append ((self#sqlTypeStrings)#mAX_CHAR_COLUMN_NOT_NULL));
        ignore ((!stringBuffer)#append (basicItemData#sUMMARY));
        ignore ((!stringBuffer)#append ((self#sqlTypeStrings)#mAX_CHAR_COLUMN_NOT_NULL));
        ignore ((!stringBuffer)#append (basicItemData#dISTRIBUTOR));
        ignore ((!stringBuffer)#append ((self#sqlTypeStrings)#mAX_CHAR_COLUMN_NOT_NULL));
        ignore ((!stringBuffer)#append (basicItemData#iDUSEDBYDISTRIBUTOR));
        ignore ((!stringBuffer)#append ((self#sqlTypeStrings)#mAX_CHAR_COLUMN_NOT_NULL));
        ignore ((!stringBuffer)#append (basicItemData#pRODUCEDBY));
        ignore ((!stringBuffer)#append ((self#sqlTypeStrings)#mAX_CHAR_COLUMN_NOT_NULL));
        ignore ((!stringBuffer)#append (basicItemData#pRODUCTIONDATE));
        ignore ((!stringBuffer)#append ((self#sqlTypeStrings)#mAX_CHAR_COLUMN_NOT_NULL));
        ignore ((!stringBuffer)#append (basicItemData#sTARTPRODUCTIONDATE));
        ignore ((!stringBuffer)#append ((self#sqlTypeStrings)#mAX_CHAR_COLUMN_NOT_NULL));
        ignore ((!stringBuffer)#append (basicItemData#dESCRIPTION));
        ignore ((!stringBuffer)#append ((self#sqlTypeStrings)#bLOB_NOT_NULL));
        ignore ((!stringBuffer)#append (basicItemData#kEYWORDS));
        ignore ((!stringBuffer)#append ((self#sqlTypeStrings)#mAX_CHAR_COLUMN_NOT_NULL));
        ignore ((!stringBuffer)#append (basicItemData#cATEGORY));
        ignore ((!stringBuffer)#append ((self#sqlTypeStrings)#mAX_CHAR_COLUMN_NOT_NULL));
        ignore ((!stringBuffer)#append (basicItemData#tYPE));
        ignore ((!stringBuffer)#append ((self#sqlTypeStrings)#mAX_CHAR_COLUMN_NOT_NULL));
        ignore ((!stringBuffer)#append (basicItemData#sMALLIMAGE));
        ignore ((!stringBuffer)#append ((self#sqlTypeStrings)#mAX_CHAR_COLUMN_NOT_NULL));
        ignore ((!stringBuffer)#append (basicItemData#mEDIUMIMAGE));
        ignore ((!stringBuffer)#append ((self#sqlTypeStrings)#mAX_CHAR_COLUMN_NOT_NULL));
        ignore ((!stringBuffer)#append (basicItemData#lARGEIMAGE));
        ignore ((!stringBuffer)#append ((self#sqlTypeStrings)#mAX_CHAR_COLUMN_NOT_NULL));
        ignore ((!stringBuffer)#append ((EntryData.getInstance ())#lASTMODIFIED));
        ignore ((!stringBuffer)#append ((self#sqlTypeStrings)#mAX_BIG_INT_UNSIGNED_NOT_NULL));
        ignore ((!stringBuffer)#append ((EntryData.getInstance ())#tIMECREATED));
        ignore ((!stringBuffer)#append ((self#sqlTypeStrings)#mAX_BIG_INT_UNSIGNED_NOT_NULL));
        ignore ((!stringBuffer)#append (basicItemData#pRICE));
        ignore ((!stringBuffer)#append (" VARCHAR(20) NOT NULL,"));
        ignore ((!stringBuffer)#append (basicItemData#cOMMENT));
        ignore ((!stringBuffer)#append ((self#sqlTypeStrings)#bLOB_NOT_NULL));
        ignore ((!stringBuffer)#append (basicItemData#cUSTOMS));
        ignore ((!stringBuffer)#append ((self#sqlTypeStrings)#mAX_BIG_INT_UNSIGNED_NOT_NULL));
        ignore ((!stringBuffer)#append (basicItemData#dOWNLOADS));
        ignore ((!stringBuffer)#append ((self#sqlTypeStrings)#mAX_BIG_INT_UNSIGNED_NOT_NULL));
        ignore ((!stringBuffer)#append (basicItemData#gROUPS));
        ignore ((!stringBuffer)#append ((self#sqlTypeStrings)#mAX_BIG_INT_UNSIGNED_NOT_NULL));
        ignore ((!stringBuffer)#append (basicItemData#oPTIONS));
        ignore ((!stringBuffer)#append ((self#sqlTypeStrings)#mAX_BIG_INT_UNSIGNED_NOT_NULL));
        ignore ((!stringBuffer)#append (basicItemData#pERMISSIONS));
        ignore ((!stringBuffer)#append ((self#sqlTypeStrings)#mAX_BIG_INT_UNSIGNED_NOT_NULL));
        ignore ((!stringBuffer)#append (basicItemData#sPECIALS));
        ignore ((!stringBuffer)#append ((self#sqlTypeStrings)#mAX_BIG_INT_UNSIGNED_NOT_NULL));
        ignore ((!stringBuffer)#append ((self#sqlStrings)#pRIMARY_KEY));
        ignore ((!stringBuffer)#append (basicItemData#iD));
        ignore ((!stringBuffer)#append ((self#sqlStrings)#eND));
        (java_string_of (Obj.repr (!stringBuffer)))
        end [@@warning "-7"]
    

    method createTable_j0 () : string =
        begin
        (super#createTable ((self#createTableStatement ())))
        end [@@warning "-7"]
    

    method update ((updatedValues : java_hash_map)) : unit =
        begin
        ignore (super#updateWhere_j3 (basicItemData#iD, (Obj.magic (updatedValues#get (basicItemData#iD))), updatedValues))
        end [@@warning "-7"]
    

    method dropTable () : string =
        begin
        (super#dropTable ())
        end [@@warning "-7"]
    

    method deleteWhere ((key : string), (value : string)) : unit =
        begin
        ignore (super#deleteWhere_j2 (key, value))
        end [@@warning "-7"]

    method deleteWhere_j2 ((key : string), (value : string)) : unit =
        begin
        ignore (super#deleteWhere_j2 (key, value))
        end [@@warning "-7"]

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        basicItemData <- ((BasicItemData.getInstance ()) :> BasicItemData.basicItemData);
        tableName <- "basicinventory";
        ();
        (* super(...) is the inherit clause *) ();
        ignore (self#setTableName (tableName))
      end
    method jvmBinaryClassName () = "org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntity"
  end [@@warning "-20"]
let () = java_register_constructor "InventoryEntity" (fun arguments -> Obj.repr (new inventoryEntity (Obj.obj arguments)))


