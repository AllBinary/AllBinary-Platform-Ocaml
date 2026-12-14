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
(* package org.allbinary.logic.visual.transform.data *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import javax.servlet.http.HttpServletRequest *)
(* import javax.servlet.jsp.PageContext *)
(* import org.allbinary.business.context.modules.storefront.StoreFrontViewFactory *)
(* import org.allbinary.logic.communication.http.request.RequestParams *)
(* import org.allbinary.logic.communication.http.request.session.WeblisketSession *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.control.search.SearchRequest *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

let jskip_transformStoreDocument : bool ref = ref false
class transformStoreDocument ((searchRequest : SearchRequest.searchRequest)) =
  object (self)
    inherit TransformHttpRequestDocument.transformHttpRequestDocument (searchRequest)
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    
    

    initializer
      begin
        let jskip = !jskip_transformStoreDocument in jskip_transformStoreDocument := false;
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        ();
        if not jskip then begin ();
        (* super(...) is the inherit clause *) ();
        (try
            ignore ((self#getBaseNode ())#appendChild (((StoreFrontViewFactory.getInstance ((((Obj.magic searchRequest)#getStoreFront ())#getName ())))#toXmlNode ((self#getDoc ())))));
            ignore ((self#getBaseNode ())#appendChild ((((Obj.magic searchRequest)#getParams ())#getParamsNode ((self#getDoc ())))))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEWERROR)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#eXCEPTION, (Obj.magic self), (self#commonStrings)#cONSTRUCTOR, e))
            end;
            raise e
        end)
        end
      end
    method jvmBinaryClassName () = "org.allbinary.logic.visual.transform.data.TransformStoreDocument"
  end [@@warning "-20"]
(* Java overloaded constructors: an OCaml class has one constructor *)
let jinit_transformStoreDocument_2 (jself : Obj.t) (pageContext, (weblisketSession : WeblisketSession.weblisketSession)) : unit =
  let self : transformStoreDocument = Obj.magic jself in
        (* super(...) is the inherit clause *) ();
        (try
            let storeName : string ref = ref (((Obj.magic weblisketSession)#getStoreName ())) in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
                ignore ((Obj.magic self#logUtil)#putF (("Using Session StoreName: " ^ !storeName), (Obj.magic self), (self#commonStrings)#cONSTRUCTOR))
            end;
            ignore ((self#getBaseNode ())#appendChild (((StoreFrontViewFactory.getInstance (!storeName))#toXmlNode ((self#getDoc ())))));
            ignore ((self#getBaseNode ())#appendChild (((RequestParams.new_requestParams_1_HttpServletRequest ((Obj.magic ((Obj.magic pageContext)#getRequest ()))))#toXmlNode ((self#getDoc ())))))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEWERROR)) then begin
                ignore ((Obj.magic self#logUtil)#put ((self#commonStrings)#eXCEPTION, (Obj.magic self), (self#commonStrings)#cONSTRUCTOR, e))
            end;
            raise e
        end);
  ignore self [@@warning "-26-27-32"]
let () = java_register_constructor "TransformStoreDocument" (fun arguments -> Obj.repr (new transformStoreDocument (Obj.obj arguments)))
let new_transformStoreDocument_2 (pageContext, (weblisketSession : WeblisketSession.weblisketSession)) =
  jskip_transformStoreDocument := true;
  let self = new transformStoreDocument ((Obj.magic 0)) in
        (* super(...) is the inherit clause *) ();
        (try
            let storeName : string ref = ref (((Obj.magic weblisketSession)#getStoreName ())) in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
                ignore ((Obj.magic self#logUtil)#putF (("Using Session StoreName: " ^ !storeName), (Obj.magic self), (self#commonStrings)#cONSTRUCTOR))
            end;
            ignore ((self#getBaseNode ())#appendChild (((StoreFrontViewFactory.getInstance (!storeName))#toXmlNode ((self#getDoc ())))));
            ignore ((self#getBaseNode ())#appendChild (((RequestParams.new_requestParams_1_HttpServletRequest ((Obj.magic ((Obj.magic pageContext)#getRequest ()))))#toXmlNode ((self#getDoc ())))))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEWERROR)) then begin
                ignore ((Obj.magic self#logUtil)#put ((self#commonStrings)#eXCEPTION, (Obj.magic self), (self#commonStrings)#cONSTRUCTOR, e))
            end;
            raise e
        end);
  self [@@warning "-26-27"]
let () = java_register_constructor "TransformStoreDocument:2" (fun arguments -> Obj.repr (new_transformStoreDocument_2 (Obj.obj arguments)))


