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
(* package admin.taghelpers *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.util.Calendar *)
(* import java.util.HashMap *)
(* import org.allbinary.util.BasicArrayList *)
(* import org.allbinary.util.BasicArrayListD *)
(* import javax.servlet.http.HttpServletRequest *)
(* import javax.servlet.jsp.PageContext *)
(* import org.allbinary.business.entry.EntryData *)
(* import org.allbinary.business.user.commerce.inventory.item.BasicItemData *)
(* import org.allbinary.business.user.commerce.inventory.item.group.BasicGroupItemData *)
(* import org.allbinary.data.tables.user.commerce.inventory.item.groups.BasicGroupItemsEntityFactory *)
(* import org.allbinary.logic.StdUtil *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.string.StringMaker *)
(* import org.allbinary.string.CommonSeps *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

class basicGroupItemsRequestHelper ((_hashMap : java_hash_map), pageContext) =
  object (self)
    inherit ModifyTable.modifyTable ()
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable basicItemData : BasicItemData.basicItemData = (Obj.magic 0)
    method basicItemData = basicItemData
    method set_basicItemData value' = basicItemData <- value'
    val mutable request : Obj.t = Obj.repr 0
    method request : 'r. 'r = Obj.magic request
    method set_request : 'v. 'v -> unit = fun value' -> request <- Obj.repr value'
    val mutable id : string = ""
    method id = id
    method set_id value' = id <- value'
    val mutable itemOne : string = ""
    method itemOne = itemOne
    method set_itemOne value' = itemOne <- value'
    val mutable itemTwo : string = ""
    method itemTwo = itemTwo
    method set_itemTwo value' = itemTwo <- value'
    val mutable itemThree : string = ""
    method itemThree = itemThree
    method set_itemThree value' = itemThree <- value'
    val mutable itemFour : string = ""
    method itemFour = itemFour
    method set_itemFour value' = itemFour <- value'
    val mutable itemFive : string = ""
    method itemFive = itemFive
    method set_itemFive value' = itemFive <- value'
    val mutable itemSix : string = ""
    method itemSix = itemSix
    method set_itemSix value' = itemSix <- value'
    val mutable itemSeven : string = ""
    method itemSeven = itemSeven
    method set_itemSeven value' = itemSeven <- value'
    val mutable itemEight : string = ""
    method itemEight = itemEight
    method set_itemEight value' = itemEight <- value'
    val mutable itemNine : string = ""
    method itemNine = itemNine
    method set_itemNine value' = itemNine <- value'
    val mutable itemTen : string = ""
    method itemTen = itemTen
    method set_itemTen value' = itemTen <- value'
    val mutable timeEntered : string = ""
    method timeEntered = timeEntered
    method set_timeEntered value' = timeEntered <- value'
    val mutable lastModified : string = ""
    method lastModified = lastModified
    method set_lastModified value' = lastModified <- value'
    
    

    method getFormData () : unit =
        begin
        id <- ((Obj.magic request)#getParameter (basicItemData#iD));
        itemOne <- ((Obj.magic request)#getParameter ((BasicGroupItemData.get_iTEM_ONE ())));
        itemTwo <- ((Obj.magic request)#getParameter ((BasicGroupItemData.get_iTEM_TWO ())));
        itemThree <- ((Obj.magic request)#getParameter ((BasicGroupItemData.get_iTEM_THREE ())));
        itemFour <- ((Obj.magic request)#getParameter ((BasicGroupItemData.get_iTEM_FOUR ())));
        itemFive <- ((Obj.magic request)#getParameter ((BasicGroupItemData.get_iTEM_FIVE ())));
        itemSix <- ((Obj.magic request)#getParameter ((BasicGroupItemData.get_iTEM_SIX ())));
        itemSeven <- ((Obj.magic request)#getParameter ((BasicGroupItemData.get_iTEM_SEVEN ())));
        itemEight <- ((Obj.magic request)#getParameter ((BasicGroupItemData.get_iTEM_EIGHT ())));
        itemNine <- ((Obj.magic request)#getParameter ((BasicGroupItemData.get_iTEM_NINE ())));
        itemTen <- ((Obj.magic request)#getParameter ((BasicGroupItemData.get_iTEM_TEN ())));
        timeEntered <- ((Obj.magic request)#getParameter ((EntryData.getInstance ())#tIMECREATED));
        lastModified <- ((Obj.magic request)#getParameter ((EntryData.getInstance ())#lASTMODIFIED))
        end [@@warning "-7"]
    

    method getHashMap () : java_hash_map =
        begin
        let values : java_hash_map ref = ref ((((Obj.magic (Allbinary_java_null.java_non_null "StdUtil.getInstance" (java_call_static "StdUtil.getInstance" (Obj.repr ()))))#createHashMap ()) :> java_hash_map)) in ();
        ignore ((!values)#put (basicItemData#iD, id));
        ignore ((!values)#put ((BasicGroupItemData.get_iTEM_ONE ()), itemOne));
        ignore ((!values)#put ((BasicGroupItemData.get_iTEM_TWO ()), itemTwo));
        ignore ((!values)#put ((BasicGroupItemData.get_iTEM_THREE ()), itemThree));
        ignore ((!values)#put ((BasicGroupItemData.get_iTEM_FOUR ()), itemFour));
        ignore ((!values)#put ((BasicGroupItemData.get_iTEM_FIVE ()), itemFive));
        ignore ((!values)#put ((BasicGroupItemData.get_iTEM_SIX ()), itemSix));
        ignore ((!values)#put ((BasicGroupItemData.get_iTEM_SEVEN ()), itemSeven));
        ignore ((!values)#put ((BasicGroupItemData.get_iTEM_EIGHT ()), itemEight));
        ignore ((!values)#put ((BasicGroupItemData.get_iTEM_NINE ()), itemNine));
        ignore ((!values)#put ((BasicGroupItemData.get_iTEM_TEN ()), itemTen));
        let calendar : java_calendar ref = ref (((java_calendar_get_instance ()) :> java_calendar)) in ();
        let time : string ref = ref ((java_string_of (Obj.repr ((string_of_int ((!calendar)#getTimeInMillis ())))))) in ();
        ignore ((!values)#put ((EntryData.getInstance ())#lASTMODIFIED, !time));
        (!values :> java_hash_map)
        end [@@warning "-7"]
    

    method insert () : string =
        begin
        (try
            let calendar : java_calendar ref = ref (((java_calendar_get_instance ()) :> java_calendar)) in ();
            let time : string ref = ref ((java_string_of (Obj.repr ((string_of_int ((!calendar)#getTimeInMillis ())))))) in ();
            let values : BasicArrayList.basicArrayList ref = ref (((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList)) in ();
            ignore ((!values)#add (id));
            ignore ((!values)#add (itemOne));
            ignore ((!values)#add (itemTwo));
            ignore ((!values)#add (itemThree));
            ignore ((!values)#add (itemFour));
            ignore ((!values)#add (itemFive));
            ignore ((!values)#add (itemSix));
            ignore ((!values)#add (itemSeven));
            ignore ((!values)#add (itemEight));
            ignore ((!values)#add (itemNine));
            ignore ((!values)#add (itemTen));
            ignore ((!values)#add (!time));
            ignore ((!values)#add (!time));
            ignore (((BasicGroupItemsEntityFactory.getInstance ())#getBasicGroupItemsEntityInstance ())#insert (!values));
            let success : string ref = ref ((("Successfully inserted " ^ id) ^ " into items table")) in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLTAGS)) then begin
                ignore ((Obj.magic logUtil)#putF (!success, (Obj.magic self), "insert()"))
            end;
            !success
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            let error : string ref = ref ((("Failed to insert " ^ id) ^ " into items table")) in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLTAGSERROR)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#eXCEPTION, (Obj.magic self), "inserts()", e))
            end;
            !error
        end)
        end [@@warning "-7"]
    

    method delete () : string =
        begin
        (try
            ignore (((BasicGroupItemsEntityFactory.getInstance ())#getBasicGroupItemsEntityInstance ())#delete (id));
            let success : string ref = ref ("Successfully deleted") in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLTAGS)) then begin
                ignore ((Obj.magic logUtil)#putF (!success, (Obj.magic self), "delete()"))
            end;
            !success
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            let error : string ref = ref ("Failed to delete") in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLTAGSERROR)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#eXCEPTION, (Obj.magic self), "delete()", e))
            end;
            !error
        end)
        end [@@warning "-7"]
    

    method update () : string =
        begin
        (try
            let success : string ref = ref ("Update Pricing Successful") in ();
            let values : java_hash_map ref = ref (((self#getHashMap ()) :> java_hash_map)) in ();
            ignore (((BasicGroupItemsEntityFactory.getInstance ())#getBasicGroupItemsEntityInstance ())#update (!values));
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLTAGS)) then begin
                ignore ((Obj.magic logUtil)#putF ((java_string_of (Obj.repr ((((new StringMaker.stringMaker ())#append (id))#append ((CommonSeps.getInstance ())#sPACE))#append (!success)))), (Obj.magic self), "update()"))
            end;
            !success
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            let error : string ref = ref (("Failed to update: " ^ id)) in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLTAGSERROR)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#eXCEPTION, (Obj.magic self), "update()", e))
            end;
            !error
        end)
        end [@@warning "-7"]

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        basicItemData <- ((BasicItemData.getInstance ()) :> BasicItemData.basicItemData);
        ();
        request <- Obj.repr ((Obj.magic ((Obj.magic pageContext)#getRequest ())));
        (self#getFormData ())
      end
    method jvmBinaryClassName () = "admin.taghelpers.BasicGroupItemsRequestHelper"
  end [@@warning "-20"]
let () = java_register_constructor "BasicGroupItemsRequestHelper" (fun arguments -> Obj.repr (new basicGroupItemsRequestHelper (Obj.obj arguments)))


