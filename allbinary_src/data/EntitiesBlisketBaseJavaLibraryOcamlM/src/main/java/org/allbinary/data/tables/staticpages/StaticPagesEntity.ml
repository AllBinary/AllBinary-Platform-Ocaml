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
(* package org.allbinary.data.tables.staticpages *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.util.HashMap *)
(* import org.allbinary.util.BasicArrayList *)
(* import org.allbinary.util.BasicArrayListD *)
(* import org.allbinary.business.context.modules.storefront.StoreFrontData *)
(* import org.allbinary.business.init.db.StaticPagesDbInitInfo *)
(* import org.allbinary.business.user.commerce.inventory.item.BasicItemData *)
(* import org.allbinary.logic.StdUtil *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.communication.sql.AbSqlBean *)
(* import org.allbinary.logic.control.search.SearchData *)
(* import org.allbinary.logic.string.StringMaker *)
(* import org.allbinary.string.CommonSeps *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

class staticPagesEntity () =
  object (self)
    inherit AbSqlBean.abSqlBean (((new StaticPagesDbInitInfo.staticPagesDbInitInfo ()) : StaticPagesDbInitInfo.staticPagesDbInitInfo :> DbConnectionInfo.dbConnectionInfo)) as super
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable basicItemData : BasicItemData.basicItemData = (Obj.magic 0)
    method basicItemData = basicItemData
    method set_basicItemData value' = basicItemData <- value'
    val mutable tABLENAME : string = ""
    method tABLENAME = tABLENAME
    method set_tABLENAME value' = tABLENAME <- value'
    
    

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
    

    method getFile ((store : string), (keywords : string)) : string =
        begin
        let whereHashMap : java_hash_map ref = ref ((((Obj.magic (Allbinary_java_null.java_non_null "StdUtil.getInstance" (java_call_static "StdUtil.getInstance" (Obj.repr ()))))#createHashMap ()) :> java_hash_map)) in ();
        ignore ((!whereHashMap)#put ((StoreFrontData.getInstance ())#nAME, store));
        ignore ((!whereHashMap)#put (basicItemData#kEYWORDS, keywords));
        let file : string ref = ref ((super#getField_j2 (!whereHashMap, (SearchData.get_pAGE ())))) in ();
        !file
        end [@@warning "-7"]
    

    method delete ((keywords : string)) : unit =
        begin
        ignore (super#deleteWhere_j2 (basicItemData#kEYWORDS, keywords))
        end [@@warning "-7"]
    

    method dropTable () : string =
        begin
        let returnStr : string ref = ref ((super#dropTable ())) in ();
        !returnStr
        end [@@warning "-7"]
    

    method update ((updatedValues : java_hash_map)) : unit =
        begin
        ignore (super#updateWhere_j3 (basicItemData#kEYWORDS, (Obj.magic (updatedValues#get (basicItemData#kEYWORDS))), updatedValues))
        end [@@warning "-7"]
    

    method createTableStatement () : string =
        begin
        let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
        ignore (((((((((((((((!stringBuffer)#append ((self#sqlStrings)#cREATE_TABLE))#append (tABLENAME))#append ((self#sqlStrings)#sTART))#append ((StoreFrontData.getInstance ())#nAME))#append ((self#sqlTypeStrings)#sIXTY_CHAR_COLUMN_NOT_NULL))#append (basicItemData#kEYWORDS))#append ((self#sqlTypeStrings)#mAX_CHAR_COLUMN_NOT_NULL))#append ((SearchData.get_pAGE ())))#append ((self#sqlTypeStrings)#mAX_CHAR_COLUMN_NOT_NULL))#append ((self#sqlStrings)#pRIMARY_KEY))#append ((StoreFrontData.getInstance ())#nAME))#append ((CommonSeps.getInstance ())#cOMMA_SEP))#append (basicItemData#kEYWORDS))#append ((self#sqlStrings)#eND));
        (java_string_of (Obj.repr (!stringBuffer)))
        end [@@warning "-7"]
    

    method createTable_j0 () : string =
        begin
        (super#createTable ((self#createTableStatement ())))
        end [@@warning "-7"]

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        basicItemData <- ((BasicItemData.getInstance ()) :> BasicItemData.basicItemData);
        tABLENAME <- "staticpages";
        ();
        (* super(...) is the inherit clause *) ();
        ignore (self#setTableName (tABLENAME))
      end
    method jvmBinaryClassName () = "org.allbinary.data.tables.staticpages.StaticPagesEntity"
  end [@@warning "-20"]
let () = java_register_constructor "StaticPagesEntity" (fun arguments -> Obj.repr (new staticPagesEntity (Obj.obj arguments)))


