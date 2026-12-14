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
(* package org.allbinary.data.tables.advertisement.areas *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.util.HashMap *)
(* import org.allbinary.util.BasicArrayList *)
(* import org.allbinary.util.BasicArrayListD *)
(* import org.allbinary.business.advertisement.area.AdvertisementArea *)
(* import org.allbinary.business.advertisement.area.AdvertisementAreaData *)
(* import org.allbinary.business.advertisement.area.AdvertisementAreaInterface *)
(* import org.allbinary.business.advertisement.campaign.AdvertisementCampaignData *)
(* import org.allbinary.business.context.modules.storefront.StoreFrontData *)
(* import org.allbinary.business.entry.EntryData *)
(* import org.allbinary.business.init.db.UserDbInitInfo *)
(* import org.allbinary.logic.StdUtil *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.communication.sql.AbSqlBean *)
(* import org.allbinary.logic.string.StringMaker *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

class advertisementAreasEntity () =
  object (self)
    inherit AbSqlBean.abSqlBean ((Obj.obj (java_new "UserDbInitInfo" (Obj.repr ())))) as super
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable tableName : string = ""
    method tableName = tableName
    method set_tableName value' = tableName <- value'
    
    

    method delete ((value : string)) : unit =
        begin
        (try
            ignore (super#deleteWhere_j2 ((EntryData.getInstance ())#iD, value));
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLLOGGING)) then begin
                ignore ((Obj.magic logUtil)#putF ((self#commonStrings)#sUCCESS, (Obj.magic self), (self#commonStrings)#delete))
            end
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLLOGGING)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#fAILURE, (Obj.magic self), (self#commonStrings)#delete, e))
            end
        end)
        end [@@warning "-7"]
    

    method get : 'return. string -> 'return = fun ((storeName : string)) ->
        begin
        let keysAndValues : java_hash_map ref = ref ((((Obj.magic (Allbinary_java_null.java_non_null "StdUtil.getInstance" (java_call_static "StdUtil.getInstance" (Obj.repr ()))))#createHashMap ()) :> java_hash_map)) in ();
        ignore ((!keysAndValues)#put ((StoreFrontData.getInstance ())#nAME, storeName));
        let hashMapVector : BasicArrayList.basicArrayList ref = ref (((super#getRows_j1 (!keysAndValues)) :> BasicArrayList.basicArrayList)) in ();
        let vector : BasicArrayList.basicArrayList ref = ref (((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList)) in ();
        let size : int ref = ref (((!hashMapVector)#size ())) in ();
        for index = 0 to !size - 1 do
            let hashMap : java_hash_map ref = ref (((Obj.magic ((!hashMapVector)#get (index))) :> java_hash_map)) in ();
            if ((Obj.repr (!hashMap)) != (Obj.repr ((Obj.magic 0)))) then begin
                ignore ((!vector)#add ((Obj.magic (new AdvertisementArea.advertisementArea (!hashMap)))))
            end
        done;
        (Obj.magic (!vector))
        end [@@warning "-7"]

    method get_j1 : 'return. string -> 'return = fun ((storeName : string)) ->
        begin
        let keysAndValues : java_hash_map ref = ref ((((Obj.magic (Allbinary_java_null.java_non_null "StdUtil.getInstance" (java_call_static "StdUtil.getInstance" (Obj.repr ()))))#createHashMap ()) :> java_hash_map)) in ();
        ignore ((!keysAndValues)#put ((StoreFrontData.getInstance ())#nAME, storeName));
        let hashMapVector : BasicArrayList.basicArrayList ref = ref (((super#getRows_j1 (!keysAndValues)) :> BasicArrayList.basicArrayList)) in ();
        let vector : BasicArrayList.basicArrayList ref = ref (((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList)) in ();
        let size : int ref = ref (((!hashMapVector)#size ())) in ();
        for index = 0 to !size - 1 do
            let hashMap : java_hash_map ref = ref (((Obj.magic ((!hashMapVector)#get (index))) :> java_hash_map)) in ();
            if ((Obj.repr (!hashMap)) != (Obj.repr ((Obj.magic 0)))) then begin
                ignore ((!vector)#add ((Obj.magic (new AdvertisementArea.advertisementArea (!hashMap)))))
            end
        done;
        (Obj.magic (!vector))
        end [@@warning "-7"]
    

    method get_j2 : 'return. string * string -> 'return = fun ((storeName : string), (advertisementAreaName : string)) ->
        try
        begin
        let keysAndValues : java_hash_map ref = ref ((((Obj.magic (Allbinary_java_null.java_non_null "StdUtil.getInstance" (java_call_static "StdUtil.getInstance" (Obj.repr ()))))#createHashMap ()) :> java_hash_map)) in ();
        ignore ((!keysAndValues)#put ((StoreFrontData.getInstance ())#nAME, storeName));
        ignore ((!keysAndValues)#put ((AdvertisementAreaData.getInstance ())#nAME, advertisementAreaName));
        let hashMap : java_hash_map ref = ref (((super#getRow (!keysAndValues)) :> java_hash_map)) in ();
        if ((Obj.repr (!hashMap)) != (Obj.repr ((Obj.magic 0)))) then begin
            raise (Java_return (Obj.repr ((Obj.magic (new AdvertisementArea.advertisementArea (!hashMap))))))
        end else begin
            raise (Java_return (Obj.repr ((Obj.magic 0))))
        end
        end
        with Java_return value -> Obj.obj value [@@warning "-7"]
    

    method createTableStatement () : string =
        begin
        let advertisementAreaData : AdvertisementAreaData.advertisementAreaData ref = ref (((AdvertisementAreaData.getInstance ()) :> AdvertisementAreaData.advertisementAreaData)) in ();
        let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
        ignore ((!stringBuffer)#append ((self#sqlStrings)#cREATE_TABLE));
        ignore ((!stringBuffer)#append ((self#getTableName ())));
        ignore ((!stringBuffer)#append ((self#sqlStrings)#sTART));
        ignore ((((((((((((((((((!stringBuffer)#append ((!advertisementAreaData)#nAME))#append ((self#sqlTypeStrings)#mAX_CHAR_COLUMN_NOT_NULL))#append ((StoreFrontData.getInstance ())#nAME))#append ((self#sqlTypeStrings)#mAX_CHAR_COLUMN_NOT_NULL))#append ((!advertisementAreaData)#dESCRIPTION))#append ((self#sqlTypeStrings)#mAX_CHAR_COLUMN_NOT_NULL))#append ((!advertisementAreaData)#cONSTRAINTS))#append ((self#sqlTypeStrings)#bLOB_NOT_NULL))#append ((AdvertisementCampaignData.getInstance ())#nAME))#append ((self#sqlTypeStrings)#mAX_CHAR_COLUMN_NOT_NULL))#append ((EntryData.getInstance ())#tIMECREATED))#append ((self#sqlTypeStrings)#mAX_BIG_INT_UNSIGNED_NOT_NULL))#append ((EntryData.getInstance ())#lASTMODIFIED))#append ((self#sqlTypeStrings)#mAX_BIG_INT_UNSIGNED_NOT_NULL))#append ((self#sqlStrings)#pRIMARY_KEY))#append ((!advertisementAreaData)#nAME))#append ((self#sqlStrings)#eND));
        (java_string_of (Obj.repr (!stringBuffer)))
        end [@@warning "-7"]
    

    method createTable_j0 () : string =
        begin
        let returnStr : string ref = ref ((super#createTable ((self#createTableStatement ())))) in ();
        !returnStr
        end [@@warning "-7"]
    

    method update ((updatedValues : java_hash_map)) : unit =
        begin
        ignore (super#updateWhere_j3 ((AdvertisementAreaData.getInstance ())#nAME, (Obj.magic (updatedValues#get ((AdvertisementAreaData.getInstance ())#nAME))), updatedValues))
        end [@@warning "-7"]
    

    method dropTable () : string =
        begin
        (super#dropTable ())
        end [@@warning "-7"]
    

    method insert : 'any1. 'any1 -> unit = fun (values) ->
        let values = Obj.repr values in
        begin
        ignore (super#insert ((Obj.magic values)))
        end [@@warning "-7-20"]

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        tableName <- "advertisements";
        ();
        (* super(...) is the inherit clause *) ();
        ignore (self#setTableName (tableName))
      end
    method jvmBinaryClassName () = "org.allbinary.data.tables.advertisement.areas.AdvertisementAreasEntity"
  end [@@warning "-20"]
let () = java_register_constructor "AdvertisementAreasEntity" (fun arguments -> Obj.repr (new advertisementAreasEntity (Obj.obj arguments)))


