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
(* package org.allbinary.data.tables.workflow *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.util.HashMap *)
(* import org.allbinary.util.BasicArrayList *)
(* import org.allbinary.util.BasicArrayListD *)
(* import org.allbinary.business.DynamicObjectData *)
(* import org.allbinary.business.context.modules.storefront.StoreFrontData *)
(* import org.allbinary.business.entry.EntryData *)
(* import org.allbinary.business.init.db.UserDbInitInfo *)
(* import org.allbinary.logic.StdUtil *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.communication.sql.AbSqlBean *)
(* import org.allbinary.logic.control.workflow.DbWorkFlowFactory *)
(* import org.allbinary.logic.control.workflow.WorkFlowData *)
(* import org.allbinary.logic.control.workflow.WorkFlowInterface *)
(* import org.allbinary.logic.string.StringMaker *)
(* import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface *)
(* import org.allbinary.logic.system.security.licensing.LicensingException *)
(* import org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

class workFlowEntity () =
  object (self)
    inherit AbSqlBean.abSqlBean ((Obj.obj (java_new "UserDbInitInfo" (Obj.repr ())))) as super
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable abeClientInformation : AbeClientInformationInterface.abeClientInformationInterface = (Obj.magic 0)
    method abeClientInformation = abeClientInformation
    method set_abeClientInformation value' = abeClientInformation <- value'
    val mutable tableName : string = ""
    method tableName = tableName
    method set_tableName value' = tableName <- value'
    val mutable mETHOD_GET : string = ""
    method mETHOD_GET = mETHOD_GET
    method set_mETHOD_GET value' = mETHOD_GET <- value'
    val mutable mETHOD_UPDATE : string = ""
    method mETHOD_UPDATE = mETHOD_UPDATE
    method set_mETHOD_UPDATE value' = mETHOD_UPDATE <- value'
    
    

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
    

    method delete ((name : string), (storeName : string)) : unit =
        begin
        (try
            let keysAndValues : java_hash_map ref = ref ((((Obj.magic (Allbinary_java_null.java_non_null "StdUtil.getInstance" (java_call_static "StdUtil.getInstance" (Obj.repr ()))))#createHashMap ()) :> java_hash_map)) in ();
            ignore ((!keysAndValues)#put ((WorkFlowData.getInstance ())#nAME, name));
            ignore ((!keysAndValues)#put ((StoreFrontData.getInstance ())#nAME, storeName));
            ignore (super#deleteWhere_j1 (!keysAndValues));
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLLOGGING)) then begin
                ignore ((Obj.magic logUtil)#putF ((self#commonStrings)#sUCCESS, (Obj.magic self), (self#commonStrings)#delete))
            end
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLLOGGING)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#fAILURE, (Obj.magic self), (self#commonStrings)#delete, e))
            end
        end)
        end [@@warning "-7"]
    

    method get : 'return. string * string -> 'return = fun ((name : string), (storeName : string)) ->
        begin
        (try
            let keysAndValues : java_hash_map ref = ref ((((Obj.magic (Allbinary_java_null.java_non_null "StdUtil.getInstance" (java_call_static "StdUtil.getInstance" (Obj.repr ()))))#createHashMap ()) :> java_hash_map)) in ();
            ignore ((!keysAndValues)#put ((WorkFlowData.getInstance ())#nAME, name));
            ignore ((!keysAndValues)#put ((StoreFrontData.getInstance ())#nAME, storeName));
            let hashMap : java_hash_map ref = ref (((super#getRow (!keysAndValues)) :> java_hash_map)) in ();
            (Obj.magic ((Obj.magic ((DbWorkFlowFactory.getInstance ())#getInstance (abeClientInformation, !hashMap)))))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLLOGGING)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#fAILURE, (Obj.magic self), mETHOD_GET, e))
            end;
            raise e
        end)
        end [@@warning "-7"]

    method get_j2 : 'return. string * string -> 'return = fun ((name : string), (storeName : string)) ->
        begin
        (try
            let keysAndValues : java_hash_map ref = ref ((((Obj.magic (Allbinary_java_null.java_non_null "StdUtil.getInstance" (java_call_static "StdUtil.getInstance" (Obj.repr ()))))#createHashMap ()) :> java_hash_map)) in ();
            ignore ((!keysAndValues)#put ((WorkFlowData.getInstance ())#nAME, name));
            ignore ((!keysAndValues)#put ((StoreFrontData.getInstance ())#nAME, storeName));
            let hashMap : java_hash_map ref = ref (((super#getRow (!keysAndValues)) :> java_hash_map)) in ();
            (Obj.magic ((Obj.magic ((DbWorkFlowFactory.getInstance ())#getInstance (abeClientInformation, !hashMap)))))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLLOGGING)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#fAILURE, (Obj.magic self), mETHOD_GET, e))
            end;
            raise e
        end)
        end [@@warning "-7"]
    

    method get_j1 : 'return. string -> 'return = fun ((storeName : string)) ->
        begin
        (try
            let workFlowsVector : BasicArrayList.basicArrayList ref = ref (((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList)) in ();
            let keysAndValues : java_hash_map ref = ref ((((Obj.magic (Allbinary_java_null.java_non_null "StdUtil.getInstance" (java_call_static "StdUtil.getInstance" (Obj.repr ()))))#createHashMap ()) :> java_hash_map)) in ();
            ignore ((!keysAndValues)#put ((StoreFrontData.getInstance ())#nAME, storeName));
            let hashMapVector : BasicArrayList.basicArrayList ref = ref (((super#getRows_j1 (!keysAndValues)) :> BasicArrayList.basicArrayList)) in ();
            let size : int ref = ref (((!hashMapVector)#size ())) in ();
            for i = 0 to !size - 1 do
                let workFlowHashMap : java_hash_map ref = ref (((Obj.magic ((!hashMapVector)#get (i))) :> java_hash_map)) in ();
                if ((Obj.repr (!workFlowHashMap)) != (Obj.repr ((Obj.magic 0)))) then begin
                    ignore ((!workFlowsVector)#add (((DbWorkFlowFactory.getInstance ())#getInstance (abeClientInformation, !workFlowHashMap))))
                end
            done;
            (Obj.magic (!workFlowsVector))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLLOGGING)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#fAILURE, (Obj.magic self), mETHOD_GET, e))
            end;
            (Obj.magic ((Obj.magic 0)))
        end)
        end [@@warning "-7"]
    

    method update ((updatedValues : java_hash_map)) : unit =
        begin
        (try
            let wherekeysAndValues : java_hash_map ref = ref ((((Obj.magic (Allbinary_java_null.java_non_null "StdUtil.getInstance" (java_call_static "StdUtil.getInstance" (Obj.repr ()))))#createHashMap ()) :> java_hash_map)) in ();
            ignore ((!wherekeysAndValues)#put ((WorkFlowData.getInstance ())#nAME, (Obj.magic (updatedValues#get ((WorkFlowData.getInstance ())#nAME)))));
            ignore ((!wherekeysAndValues)#put ((StoreFrontData.getInstance ())#nAME, (Obj.magic (updatedValues#get ((StoreFrontData.getInstance ())#nAME)))));
            ignore (super#updateWhere_j2 (!wherekeysAndValues, updatedValues))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLLOGGING)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#fAILURE, (Obj.magic self), mETHOD_UPDATE, e))
            end
        end)
        end [@@warning "-7"]
    

    method createTableStatement () : string =
        begin
        let workFlowData : WorkFlowData.workFlowData ref = ref (((WorkFlowData.getInstance ()) :> WorkFlowData.workFlowData)) in ();
        let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
        ignore (((((((((((((((((((!stringBuffer)#append ((self#sqlStrings)#cREATE_TABLE))#append (tableName))#append ((self#sqlStrings)#sTART))#append ((!workFlowData)#nAME))#append ((self#sqlTypeStrings)#mAX_CHAR_COLUMN_NOT_NULL))#append ((StoreFrontData.getInstance ())#nAME))#append ((self#sqlTypeStrings)#mAX_CHAR_COLUMN_NOT_NULL))#append ((DynamicObjectData.get_nAME ())))#append ((self#sqlTypeStrings)#mAX_CHAR_COLUMN_NOT_NULL))#append ((!workFlowData)#dATA))#append ((self#sqlTypeStrings)#bLOB_NOT_NULL))#append ((EntryData.getInstance ())#tIMECREATED))#append ((self#sqlTypeStrings)#mAX_BIG_INT_UNSIGNED_NOT_NULL))#append ((EntryData.getInstance ())#lASTMODIFIED))#append ((self#sqlTypeStrings)#mAX_BIG_INT_UNSIGNED_NOT_NULL))#append ((self#sqlStrings)#pRIMARY_KEY))#append ((!workFlowData)#nAME))#append ((self#sqlStrings)#eND));
        (java_string_of (Obj.repr (!stringBuffer)))
        end [@@warning "-7"]
    

    method createTable_j0 () : string =
        begin
        (super#createTable ((self#createTableStatement ())))
        end [@@warning "-7"]
    

    method dropTable () : string =
        begin
        (super#dropTable ())
        end [@@warning "-7"]

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        abeClientInformation <- ((Obj.magic (java_call_static "ServiceClientInformationInterfaceFactory.getInstance" (Obj.repr ()))) :> AbeClientInformationInterface.abeClientInformationInterface);
        tableName <- "workflows";
        mETHOD_GET <- "get()";
        mETHOD_UPDATE <- "update";
        ();
        (* super(...) is the inherit clause *) ();
        ignore (self#setTableName (tableName))
      end
    method jvmBinaryClassName () = "org.allbinary.data.tables.workflow.WorkFlowEntity"
  end [@@warning "-20"]
let () = java_register_constructor "WorkFlowEntity" (fun arguments -> Obj.repr (new workFlowEntity (Obj.obj arguments)))


