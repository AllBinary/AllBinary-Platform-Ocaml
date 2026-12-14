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
(* package org.allbinary.business.context.modules.storefront *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.data.tables.context.module.storefronts.StoreFrontsEntity *)
(* import org.allbinary.data.tables.context.module.storefronts.StoreFrontsEntityFactory *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.string.CommonStrings *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)


let getInstance : 'return. string -> 'return = fun ((storeName : string)) ->
        begin
        let logUtil : Obj.t ref = ref ((Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))))) in ();
        (try
            let storeFronts : StoreFrontsEntity.storeFrontsEntity ref = ref ((((StoreFrontsEntityFactory.getInstance ())#getStoreFrontsEntityInstance ()) :> StoreFrontsEntity.storeFrontsEntity)) in ();
            (Obj.magic (((!storeFronts)#getStoreFrontInterface (storeName))))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            let commonStrings : CommonStrings.commonStrings ref = ref (((CommonStrings.getInstance ()) :> CommonStrings.commonStrings)) in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#fACTORYERROR)) then begin
                ignore ((Obj.magic (!logUtil))#put ((!commonStrings)#eXCEPTION, "StoreFrontFactory", (!commonStrings)#gET_INSTANCE, e))
            end;
            (Obj.magic ((Obj.magic 0)))
        end)
        end

let () = java_register_static "StoreFrontFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))
class storeFrontFactory () =
  object
    

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.business.context.modules.storefront.StoreFrontFactory"
  end
let () = java_register_constructor "StoreFrontFactory" (fun arguments -> Obj.repr (new storeFrontFactory (Obj.obj arguments)))


