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
(* package views.admin.inventory.listings *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.control.search.SearchRequest *)
(* import org.allbinary.logic.system.security.licensing.LicensingException *)
(* import org.allbinary.string.CommonStrings *)
(* import views.generic.inventory.InventorySearch *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)


let getInstance : 'any1 'return. 'any1 -> 'return = fun (searchRequest) ->
        let searchRequest = Obj.repr searchRequest in
        begin
        let logUtil : Obj.t ref = ref ((Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))))) in ();
        (try
            (Obj.magic ((new InventorySearch.inventorySearch ((Obj.magic searchRequest)))))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#tAGHELPERFACTORYERROR)) then begin
                let commonStrings : CommonStrings.commonStrings ref = ref (((CommonStrings.getInstance ()) :> CommonStrings.commonStrings)) in ();
                ignore ((Obj.magic (!logUtil))#put ((!commonStrings)#eXCEPTION, "InventoryViewFactory", "getInstance(SearchRequest)", e))
            end;
            (Obj.magic ((Obj.magic 0)))
        end)
        end [@@warning "-20"]

let () = java_register_static "InventoryViewFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))
class inventoryViewFactory () =
  object
    

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "views.admin.inventory.listings.InventoryViewFactory"
  end
let () = java_register_constructor "InventoryViewFactory" (fun arguments -> Obj.repr (new inventoryViewFactory (Obj.obj arguments)))


