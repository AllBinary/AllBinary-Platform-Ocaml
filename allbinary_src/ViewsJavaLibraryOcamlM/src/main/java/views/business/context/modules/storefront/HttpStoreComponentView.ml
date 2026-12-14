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
(* package views.business.context.modules.storefront *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.data.tree.dom.document.XmlDocumentHelper *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.visual.transform.StoreTransformer *)
(* import org.allbinary.logic.visual.transform.data.TransformStoreDocumentFactory *)
(* import org.allbinary.logic.visual.transform.info.TransformInfoInterface *)
(* import org.allbinary.string.CommonStrings *)
(* import views.HttpComponentView *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

class httpStoreComponentView ((transformInfoInterface_arg : TransformInfoInterface.transformInfoInterface)) =
  object (self)
    inherit HttpComponentView.httpComponentView (transformInfoInterface_arg)
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable commonStrings : CommonStrings.commonStrings = (Obj.magic 0)
    method commonStrings = commonStrings
    method set_commonStrings value' = commonStrings <- value'
    
    

    method view () : string =
        begin
        (try
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
                ignore ((Obj.magic logUtil)#putF (commonStrings#sTART, (Obj.magic self), "view"))
            end;
            ignore (self#toXmlDoc ());
            let success : string ref = ref ((XmlDocumentHelper.toString ((self#getDoc ())))) in ();
            let result : string ref = ref (((new StoreTransformer.storeTransformer ((self#abeClientInformation), (self#getTransformInfoInterface ())))#translate (!success))) in ();
            !result
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEWERROR)) then begin
                ignore ((Obj.magic logUtil)#put (commonStrings#eXCEPTION, (Obj.magic self), "view", e))
            end;
            raise e
        end)
        end [@@warning "-7"]

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        commonStrings <- ((CommonStrings.getInstance ()) :> CommonStrings.commonStrings);
        ();
        (* super(...) is the inherit clause *) ();
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
            ignore ((Obj.magic logUtil)#putF (("View Name: " ^ ((Obj.magic transformInfoInterface_arg)#getName ())), (Obj.magic self), commonStrings#cONSTRUCTOR))
        end;
        ignore (self#setTransformDocumentInterface ((TransformStoreDocumentFactory.getInstance_j2 ((self#getPageContext ()), (self#getWeblisketSession ())))))
      end
    method jvmBinaryClassName () = "views.business.context.modules.storefront.HttpStoreComponentView"
  end [@@warning "-20"]
let () = java_register_constructor "HttpStoreComponentView" (fun arguments -> Obj.repr (new httpStoreComponentView (Obj.obj arguments)))


