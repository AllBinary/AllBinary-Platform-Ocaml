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
(* import java.util.HashMap *)
(* import org.allbinary.util.BasicArrayList *)
(* import org.allbinary.util.BasicArrayListD *)
(* import javax.servlet.jsp.PageContext *)
(* import admin.tags.AbTagData *)
(* import org.allbinary.business.user.commerce.inventory.item.download.DownloadableItem *)
(* import org.allbinary.data.tables.user.commerce.inventory.item.downloads.DownloadItemsEntityFactory *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.string.CommonSeps *)
(* import tags.HelperTag *)
(* import views.admin.inventory.download.DownloadableInventoryItemView *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

class downloadItemsRequestHelper ((hashMap : java_hash_map), _pageContext) =
  object (self)
    inherit ModifyTable.modifyTable ()
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable downloadableItem : DownloadableItem.downloadableItem = (Obj.magic 0)
    method downloadableItem = downloadableItem
    method set_downloadableItem value' = downloadableItem <- value'
    
    

    method insert () : string =
        begin
        (try
            let vector : BasicArrayList.basicArrayList ref = ref (((downloadableItem#toVector ()) :> BasicArrayList.basicArrayList)) in ();
            ignore (((DownloadItemsEntityFactory.getInstance ())#getDownloadItemsEntityInstance ())#insert (!vector));
            let success : string ref = ref ((("Successfully inserted " ^ java_string_of (Obj.repr ((downloadableItem#getId ())))) ^ " into downloaditems table")) in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLTAGS)) then begin
                ignore ((Obj.magic logUtil)#putF (!success, (Obj.magic self), "insert()"))
            end;
            !success
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            let error : string ref = ref ((("Failed to insert " ^ java_string_of (Obj.repr ((downloadableItem#getId ())))) ^ " into downloaditems table")) in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLTAGSERROR)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#eXCEPTION, (Obj.magic self), "inserts()", e))
            end;
            !error
        end)
        end [@@warning "-7"]
    

    method delete () : string =
        begin
        (try
            ignore (((DownloadItemsEntityFactory.getInstance ())#getDownloadItemsEntityInstance ())#delete ((downloadableItem#getId ())));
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
            let success : string ref = ref ("Update Successful") in ();
            let values : java_hash_map ref = ref (((downloadableItem#toHashMap ()) :> java_hash_map)) in ();
            ignore (((DownloadItemsEntityFactory.getInstance ())#getDownloadItemsEntityInstance ())#update (!values));
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLTAGS)) then begin
                ignore ((Obj.magic logUtil)#putF (((java_string_of (Obj.repr ((downloadableItem#getId ()))) ^ (CommonSeps.getInstance ())#sPACE) ^ !success), (Obj.magic self), "update()"))
            end;
            !success
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            let error : string ref = ref (("Failed to update: " ^ java_string_of (Obj.repr ((downloadableItem#getId ()))))) in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLTAGSERROR)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#eXCEPTION, (Obj.magic self), "update()", e))
            end;
            !error
        end)
        end [@@warning "-7"]

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        ();
        let inventoryTag : Obj.t ref = ref ((Obj.repr (Obj.magic (hashMap#get ((AbTagData.get_pARENT ())))))) in ();
        let inventoryItemViewParentTagHelper : InventoryItemViewParentTagHelper.inventoryItemViewParentTagHelper ref = ref (((InventoryItemViewParentTagHelper.getInstance ()) :> InventoryItemViewParentTagHelper.inventoryItemViewParentTagHelper)) in ();
        let downloadableInventoryItemView : Obj.t ref = ref ((Obj.repr ((!inventoryItemViewParentTagHelper)#getDownloadableInventoryItemView ((Obj.magic !inventoryTag))))) in ();
        downloadableItem <- ((Obj.magic (!downloadableInventoryItemView))#getDownloadableItem ())
      end
    method jvmBinaryClassName () = "admin.taghelpers.DownloadItemsRequestHelper"
  end [@@warning "-20"]
let () = java_register_constructor "DownloadItemsRequestHelper" (fun arguments -> Obj.repr (new downloadItemsRequestHelper (Obj.obj arguments)))


