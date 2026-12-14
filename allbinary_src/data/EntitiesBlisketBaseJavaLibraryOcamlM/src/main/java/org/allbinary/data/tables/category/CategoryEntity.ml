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
(* package org.allbinary.data.tables.category *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.util.HashMap *)
(* import org.allbinary.util.BasicArrayList *)
(* import org.allbinary.util.BasicArrayListD *)
(* import org.allbinary.business.category.Category *)
(* import org.allbinary.business.category.CategoryData *)
(* import org.allbinary.business.category.CategoryFactoryInterface *)
(* import org.allbinary.business.init.db.InventoryDbInitInfo *)
(* import org.allbinary.logic.StdUtil *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.communication.sql.AbSqlBean *)
(* import org.allbinary.logic.string.StringMaker *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

let jskip_categoryEntity : bool ref = ref false
class categoryEntity () =
  object (self)
    inherit AbSqlBean.abSqlBean (((new InventoryDbInitInfo.inventoryDbInitInfo ()) : InventoryDbInitInfo.inventoryDbInitInfo :> DbConnectionInfo.dbConnectionInfo)) as super
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable tableName : string = ""
    method tableName = tableName
    method set_tableName value' = tableName <- value'
    
    
    

    method insert_j1_Category : 'any1. 'any1 -> unit = fun (category) ->
        let category = Obj.repr category in
        begin
        (try
            let categoryVector : BasicArrayList.basicArrayList ref = ref ((((Obj.magic category)#toVector ()) :> BasicArrayList.basicArrayList)) in ();
            let values : BasicArrayList.basicArrayList ref = ref (((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList)) in ();
            ignore ((!values)#add (((!categoryVector)#get (0))));
            ignore ((!values)#add (((!categoryVector)#get (1))));
            ignore (super#insert (!values));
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
            ignore (super#deleteWhere_j2 ((CategoryData.getInstance ())#nAME, value));
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLLOGGING)) then begin
                ignore ((Obj.magic logUtil)#putF ((self#commonStrings)#sUCCESS, (Obj.magic self), (self#commonStrings)#delete))
            end
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLLOGGING)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#fAILURE, (Obj.magic self), (self#commonStrings)#delete, e))
            end
        end)
        end [@@warning "-7"]
    

    method createTableStatement () : string =
        begin
        let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
        ignore ((!stringBuffer)#append ((self#sqlStrings)#cREATE_TABLE));
        ignore ((!stringBuffer)#append (tableName));
        ignore ((!stringBuffer)#append ((self#sqlStrings)#sTART));
        ignore ((!stringBuffer)#append ((CategoryData.getInstance ())#nAME));
        ignore ((!stringBuffer)#append ((self#sqlTypeStrings)#mAX_CHAR_COLUMN_NOT_NULL));
        ignore ((!stringBuffer)#append ((CategoryData.getInstance ())#lEVEL));
        ignore ((!stringBuffer)#append ((self#sqlTypeStrings)#mAX_BIG_INT_UNSIGNED_NOT_NULL));
        ignore ((!stringBuffer)#append ((self#sqlStrings)#pRIMARY_KEY));
        ignore ((!stringBuffer)#append ((CategoryData.getInstance ())#nAME));
        ignore ((!stringBuffer)#append ((self#sqlStrings)#eND));
        (java_string_of (Obj.repr (!stringBuffer)))
        end [@@warning "-7"]
    

    method createTable_j0 () : string =
        begin
        (super#createTable ((self#createTableStatement ())))
        end [@@warning "-7"]
    

    method update ((updatedValues : java_hash_map)) : unit =
        begin
        ignore (super#updateWhere_j3 ((CategoryData.getInstance ())#nAME, (Obj.magic (updatedValues#get ((CategoryData.getInstance ())#nAME))), updatedValues))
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

    method insert_j1_BasicArrayList : 'any1. 'any1 -> unit = fun (values) ->
        let values = Obj.repr values in
        begin
        ignore (super#insert ((Obj.magic values)))
        end [@@warning "-7-20"]

    initializer
      begin
        let jskip = !jskip_categoryEntity in jskip_categoryEntity := false;
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        tableName <- "categories";
        ();
        if not jskip then begin ();
        (* super(...) is the inherit clause *) ();
        ignore (self#setTableName (tableName))
        end
      end
    method jvmBinaryClassName () = "org.allbinary.data.tables.category.CategoryEntity"
  end [@@warning "-20"]
(* Java overloaded constructors: an OCaml class has one constructor *)
let jinit_categoryEntity_1 (jself : Obj.t) ((_categoryFactoryInterface : CategoryFactoryInterface.categoryFactoryInterface)) : unit =
  let self : categoryEntity = Obj.magic jself in
        (* super(...) is the inherit clause *) ();
        ignore (self#setTableName (self#tableName));
  ignore self [@@warning "-26-27-32"]
let () = java_register_constructor "CategoryEntity" (fun arguments -> Obj.repr (new categoryEntity (Obj.obj arguments)))
let new_categoryEntity_1 jarguments =
  let self = new categoryEntity () in
  jinit_categoryEntity_1 (Obj.repr self) jarguments;
  self
let () = java_register_constructor "CategoryEntity:1" (fun arguments -> Obj.repr (new_categoryEntity_1 (Obj.obj arguments)))


