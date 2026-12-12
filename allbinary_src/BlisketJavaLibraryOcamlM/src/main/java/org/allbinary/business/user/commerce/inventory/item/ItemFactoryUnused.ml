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
(* package org.allbinary.business.user.commerce.inventory.item *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.util.HashMap *)
(* import javax.servlet.http.HttpServletRequest *)
(* import org.allbinary.business.user.commerce.money.MoneyException *)
(* import org.allbinary.data.tables.TableMappingInterface *)
(* import org.allbinary.logic.communication.http.request.RequestParams *)


let getInstance : 'return. java_hash_map -> 'return = fun ((hashMap : java_hash_map)) ->
        begin
        (Obj.magic ((Obj.magic (Item.new_item_1 (hashMap)))))
        end
and getInstance_j1_HashMap : 'return. java_hash_map -> 'return = fun ((hashMap : java_hash_map)) ->
        begin
        (Obj.magic ((Obj.magic (Item.new_item_1 (hashMap)))))
        end

and getInstance_j1_HttpServletRequest : 'any1 'return. 'any1 -> 'return = fun (request) ->
        let request = Obj.repr request in
        begin
        (Obj.magic ((Obj.magic (Item.new_item_1 (((RequestParams.new_requestParams_1_HttpServletRequest ((Obj.magic request)))#toHashMap ()))))))
        end [@@warning "-20"]

let () = java_register_static "ItemFactoryUnused.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))
let () = java_register_static "ItemFactoryUnused.getInstance_j1_HashMap" (fun arguments -> Obj.repr (getInstance_j1_HashMap (Obj.obj arguments)))
let () = java_register_static "ItemFactoryUnused.getInstance_j1_HttpServletRequest" (fun arguments -> Obj.repr (getInstance_j1_HttpServletRequest (Obj.obj arguments)))
class itemFactoryUnused () =
  object
    

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.business.user.commerce.inventory.item.ItemFactoryUnused"
  end
let () = java_register_constructor "ItemFactoryUnused" (fun arguments -> Obj.repr (new itemFactoryUnused (Obj.obj arguments)))


