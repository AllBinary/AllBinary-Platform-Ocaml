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
(* package org.allbinary.logic.visual.transform.info *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.util.HashMap *)
(* import javax.servlet.http.HttpServletRequest *)
(* import javax.servlet.jsp.PageContext *)
(* import org.allbinary.business.context.AbContext *)
(* import org.allbinary.business.context.modules.storefront.StoreFrontData *)
(* import org.allbinary.globals.FREEBLISKET_PATH_GLOBALS *)
(* import org.allbinary.globals.URLGLOBALS *)
(* import org.allbinary.logic.communication.http.request.RequestParams *)
(* import org.allbinary.logic.communication.http.request.session.WeblisketSessionInterface *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.communication.sql.AbSqlData *)
(* import org.allbinary.logic.io.path.AbPath *)
(* import org.allbinary.logic.string.StringValidationUtil *)
(* import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfig *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

let jskip_transformInfoHttp : bool ref = ref false
class transformInfoHttp (parentViewOfThisTransformInfoInterface) =
  object (self)
    inherit TransformInfo.transformInfo ()
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable abContext : AbContext.abContext = (Obj.magic 0)
    method abContext = abContext
    method set_abContext value' = abContext <- value'
    
    
    
    
    
    

    method set ((hashMap : java_hash_map)) : unit =
        begin
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
            ignore ((Obj.magic logUtil)#putF (("Properties HashMap: " ^ (java_string_of (Obj.repr hashMap))), (Obj.magic self), "set()"))
        end;
        let transformInfoData : TransformInfoData.transformInfoData ref = ref (((TransformInfoData.getInstance ()) :> TransformInfoData.transformInfoData)) in ();
        ignore (self#setName ((Obj.magic (hashMap#get ((!transformInfoData)#nAME)))));
        ignore (self#setStoreName ((Obj.magic (hashMap#get ((StoreFrontData.getInstance ())#nAME)))));
        ignore (self#setObjectFile ((Obj.magic (hashMap#get ((!transformInfoData)#oBJECTFILENAME)))));
        ignore (self#setObject ((Obj.magic (hashMap#get ((!transformInfoData)#oBJECT)))));
        let stringValidationUtil : StringValidationUtil.stringValidationUtil ref = ref (((StringValidationUtil.getInstance ()) :> StringValidationUtil.stringValidationUtil)) in ();
        let objectConfigString : string ref = ref ((Obj.magic (hashMap#get ((!transformInfoData)#oBJECTCONFIG)))) in ();
        if ((!stringValidationUtil)#isValidRequired (!objectConfigString, 10, (AbSqlData.get_mAXBLOB ()))) then begin
            ignore (self#setObjectConfig (!objectConfigString))
        end else begin
            ignore (self#setObjectConfig ((java_string_of (Obj.repr (Obj.obj (java_new "TransformInfoObjectConfig" (Obj.repr ((Obj.magic self)))))))))
        end;
        if (not ((!stringValidationUtil)#isEmpty ((Obj.magic (hashMap#get ((!transformInfoData)#oBJECTCONFIGFILENAME)))))) then begin
            ignore (self#setObjectConfigFile ((Obj.magic (hashMap#get ((!transformInfoData)#oBJECTCONFIGFILENAME)))))
        end;
        ignore (self#setTemplateFile ((Obj.magic (hashMap#get ((!transformInfoData)#tEMPLATEFILENAME)))));
        ignore (self#setTemplate ((Obj.magic (hashMap#get ((!transformInfoData)#tEMPLATE)))));
        ignore (self#setDataFile ((Obj.magic (hashMap#get ((!transformInfoData)#dATAFILENAME)))));
        ignore (self#setData ((Obj.magic (hashMap#get ((!transformInfoData)#dATA)))));
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#tAGHELPERFACTORY)) then begin
            ignore ((Obj.magic logUtil)#putF ((self#log ()), (Obj.magic self), "set()"))
        end
        end [@@warning "-7"]
    

    method getWeblisketSession : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((abContext#getWeblisketSession ())))
        end [@@warning "-7"]
    

    method getPageContext : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((abContext#getPageContext ())))
        end [@@warning "-7"]
    

    method getPropertiesHashMap () : java_hash_map =
        begin
        ((abContext#getPropertiesHashMap ()) :> java_hash_map)
        end [@@warning "-7"]
    

    method getTemplateFilePath : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((new AbPath.abPath (((URLGLOBALS.getMainPath ()) ^ java_string_of (Obj.repr ((FREEBLISKET_PATH_GLOBALS.getInstance ())#xSLPATH))), (self#getTemplateFile ())))))
        end [@@warning "-7"]
    

    method getObjectConfigFilePath : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((new AbPath.abPath (((URLGLOBALS.getMainPath ()) ^ java_string_of (Obj.repr ((FREEBLISKET_PATH_GLOBALS.getInstance ())#xSLPATH))), (self#getObjectConfigFile ())))))
        end [@@warning "-7"]
    

    method getDataFilePath : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((new AbPath.abPath (((URLGLOBALS.getMainPath ()) ^ java_string_of (Obj.repr ((FREEBLISKET_PATH_GLOBALS.getInstance ())#xSLPATH))), (self#getDataFile ())))))
        end [@@warning "-7"]

    initializer
      begin
        let jskip = !jskip_transformInfoHttp in jskip_transformInfoHttp := false;
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        ();
        if not jskip then begin ();
        (* super(...) is the inherit clause *) ();
        abContext <- (new AbContext.abContext (((Obj.magic parentViewOfThisTransformInfoInterface)#getPropertiesHashMap ()), ((Obj.magic parentViewOfThisTransformInfoInterface)#getPageContext ())))
        end
      end
    method jvmBinaryClassName () = "org.allbinary.logic.visual.transform.info.TransformInfoHttp"
  end [@@warning "-20"]
(* Java overloaded constructors: an OCaml class has one constructor *)
let jinit_transformInfoHttp_3_HashMap_PageContext_boolean (jself : Obj.t) ((propertiesHashMap : java_hash_map), pageContext, (_crud : bool)) : unit =
  let self : transformInfoHttp = Obj.magic jself in
        (* super(...) is the inherit clause *) ();
        self#set_abContext ((new AbContext.abContext (propertiesHashMap, pageContext)));
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
            ignore ((Obj.magic self#logUtil)#putF (("Properties HashMap: " ^ (java_string_of (Obj.repr propertiesHashMap))), (Obj.magic self), "Constructor(HashMap, PageContext, boolean)"))
        end;
        ignore (self#override (propertiesHashMap));
  ignore self [@@warning "-26-27-32"]
let jinit_transformInfoHttp_3_HttpServletRequest_HashMap_PageContext (jself : Obj.t) (request, (propertiesHashMap : java_hash_map), pageContext) : unit =
  let self : transformInfoHttp = Obj.magic jself in
        (* super(...) is the inherit clause *) ();
        self#set_abContext ((new AbContext.abContext (propertiesHashMap, pageContext)));
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
            ignore ((Obj.magic self#logUtil)#putF (("Properties HashMap: " ^ (java_string_of (Obj.repr propertiesHashMap))), (Obj.magic self), "Constructor(HttpServletRequest, HashMap, PageContext)"))
        end;
        (self#set (((RequestParams.new_requestParams_1_HttpServletRequest ((Obj.magic request)))#toHashMap ())));
        ignore (self#override (propertiesHashMap));
  ignore self [@@warning "-26-27-32"]
let jinit_transformInfoHttp_3_HashMap_HashMap_PageContext (jself : Obj.t) ((databaseHashMap : java_hash_map), (propertiesHashMap : java_hash_map), pageContext) : unit =
  let self : transformInfoHttp = Obj.magic jself in
        (* super(...) is the inherit clause *) ();
        self#set_abContext ((new AbContext.abContext (propertiesHashMap, pageContext)));
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
            ignore ((Obj.magic self#logUtil)#putF (("Properties HashMap: " ^ (java_string_of (Obj.repr propertiesHashMap))), (Obj.magic self), "Constructor(HashMap, HashMap, PageContext)"))
        end;
        (self#set (databaseHashMap));
  ignore self [@@warning "-26-27-32"]
let jinit_transformInfoHttp_2 (jself : Obj.t) ((propertiesHashMap : java_hash_map), pageContext) : unit =
  let self : transformInfoHttp = Obj.magic jself in
        (* super(...) is the inherit clause *) ();
        self#set_abContext ((new AbContext.abContext (propertiesHashMap, pageContext)));
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
            ignore ((Obj.magic self#logUtil)#putF (("Properties HashMap: " ^ (java_string_of (Obj.repr propertiesHashMap))), (Obj.magic self), "Constructor(HashMap, PageContext)"))
        end;
        (self#set (propertiesHashMap));
  ignore self [@@warning "-26-27-32"]
let () = java_register_constructor "TransformInfoHttp" (fun arguments -> Obj.repr (new transformInfoHttp (Obj.obj arguments)))
let new_transformInfoHttp_2 ((propertiesHashMap : java_hash_map), pageContext) =
  jskip_transformInfoHttp := true;
  let self = new transformInfoHttp ((Obj.magic 0)) in
        (* super(...) is the inherit clause *) ();
        self#set_abContext ((new AbContext.abContext (propertiesHashMap, pageContext)));
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
            ignore ((Obj.magic self#logUtil)#putF (("Properties HashMap: " ^ (java_string_of (Obj.repr propertiesHashMap))), (Obj.magic self), "Constructor(HashMap, PageContext)"))
        end;
        (self#set (propertiesHashMap));
  self [@@warning "-26-27"]
let () = java_register_constructor "TransformInfoHttp:2" (fun arguments -> Obj.repr (new_transformInfoHttp_2 (Obj.obj arguments)))
let new_transformInfoHttp_3_HashMap_PageContext_boolean jarguments =
  jskip_transformInfoHttp := true;
  let self = new transformInfoHttp ((Obj.magic 0)) in
  jinit_transformInfoHttp_3_HashMap_PageContext_boolean (Obj.repr self) jarguments;
  self
let () = java_register_constructor "TransformInfoHttp:3_HashMap_PageContext_boolean" (fun arguments -> Obj.repr (new_transformInfoHttp_3_HashMap_PageContext_boolean (Obj.obj arguments)))
let new_transformInfoHttp_3_HttpServletRequest_HashMap_PageContext jarguments =
  jskip_transformInfoHttp := true;
  let self = new transformInfoHttp ((Obj.magic 0)) in
  jinit_transformInfoHttp_3_HttpServletRequest_HashMap_PageContext (Obj.repr self) jarguments;
  self
let () = java_register_constructor "TransformInfoHttp:3_HttpServletRequest_HashMap_PageContext" (fun arguments -> Obj.repr (new_transformInfoHttp_3_HttpServletRequest_HashMap_PageContext (Obj.obj arguments)))
let new_transformInfoHttp_3_HashMap_HashMap_PageContext jarguments =
  jskip_transformInfoHttp := true;
  let self = new transformInfoHttp ((Obj.magic 0)) in
  jinit_transformInfoHttp_3_HashMap_HashMap_PageContext (Obj.repr self) jarguments;
  self
let () = java_register_constructor "TransformInfoHttp:3_HashMap_HashMap_PageContext" (fun arguments -> Obj.repr (new_transformInfoHttp_3_HashMap_HashMap_PageContext (Obj.obj arguments)))


