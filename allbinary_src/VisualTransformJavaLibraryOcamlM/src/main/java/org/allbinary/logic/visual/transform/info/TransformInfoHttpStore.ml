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
(* import javax.servlet.jsp.PageContext *)
(* import org.allbinary.business.context.modules.storefront.StoreFrontData *)
(* import org.allbinary.business.context.modules.storefront.StoreFrontInterface *)
(* import org.allbinary.globals.FREEBLISKET_PATH_GLOBALS *)
(* import org.allbinary.globals.URLGLOBALS *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.io.path.AbPath *)
(* import org.allbinary.logic.io.path.AbPathData *)
(* import org.allbinary.logic.string.StringMaker *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

let jskip_transformInfoHttpStore : bool ref = ref false
class transformInfoHttpStore ((propertiesHashMap : java_hash_map), pageContext) =
  object (self)
    inherit TransformInfoHttp.transformInfoHttp (TransformInfoHttp.jskip_transformInfoHttp := true; Obj.magic (0)) as super
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    
    
    
    

    method getPath () : string =
        begin
        let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
        ignore ((!stringBuffer)#append ((URLGLOBALS.getMainPath ())));
        ignore ((!stringBuffer)#append ((FREEBLISKET_PATH_GLOBALS.getInstance ())#xSLPATH));
        ignore ((!stringBuffer)#append ((self#getStoreName ())));
        ignore ((!stringBuffer)#append ((Obj.magic (java_call_static "AbPathData.getInstance" (Obj.repr ())))#sEPARATOR));
        (java_string_of (Obj.repr (!stringBuffer)))
        end [@@warning "-7"]
    

    method getTemplateFilePath : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((new AbPath.abPath ((self#getPath ()), (self#getTemplateFile ())))))
        end [@@warning "-7"]
    

    method getObjectConfigFilePath : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((new AbPath.abPath ((self#getPath ()), (self#getObjectConfigFile ())))))
        end [@@warning "-7"]
    

    method getDataFilePath : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((new AbPath.abPath ((self#getPath ()), (self#getDataFile ())))))
        end [@@warning "-7"]
    

    method setStoreName ((value : string)) : unit =
        begin
        ignore (super#setStoreName (value))
        end [@@warning "-7"]
    

    method getStoreName () : string =
        begin
        (super#getStoreName ())
        end [@@warning "-7"]

    initializer
      begin
        let jskip = !jskip_transformInfoHttpStore in jskip_transformInfoHttpStore := false;
        if not jskip then begin
        ignore (TransformInfoHttp.jinit_transformInfoHttp_3_HashMap_PageContext_boolean (Obj.repr self) (Obj.magic (propertiesHashMap, pageContext, true))); () end;
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        ();
        if not jskip then begin ();
        (* super(...) is the inherit clause *) ();
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
            ignore ((Obj.magic logUtil)#putF (("Properties HashMap: " ^ (java_string_of (Obj.repr propertiesHashMap))), (Obj.magic self), (self#commonStrings)#cONSTRUCTOR))
        end
        end
      end
    method jvmBinaryClassName () = "org.allbinary.logic.visual.transform.info.TransformInfoHttpStore"
  end [@@warning "-20"]
(* Java overloaded constructors: an OCaml class has one constructor *)
let jinit_transformInfoHttpStore_3_HashMap_HashMap_PageContext (jself : Obj.t) ((databaseHashMap : java_hash_map), (propertiesHashMap : java_hash_map), pageContext) : unit =
  let self : transformInfoHttpStore = Obj.magic jself in
        (* super(...) is the inherit clause *) ();
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
            let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
            ignore ((!stringBuffer)#append ("Database HashMap: "));
            ignore ((!stringBuffer)#append ((java_string_of (Obj.repr databaseHashMap))));
            ignore ((!stringBuffer)#append ("\nProperties HashMap: "));
            ignore ((!stringBuffer)#append ((java_string_of (Obj.repr propertiesHashMap))));
            ignore ((Obj.magic self#logUtil)#putF ((java_string_of (Obj.repr (!stringBuffer))), (Obj.magic self), "Constructor(HashMap, HashMap , PageContext)"))
        end;
        (self#setStoreName ((Obj.magic (databaseHashMap#get ((StoreFrontData.getInstance ())#nAME)))));
  ignore self [@@warning "-26-27-32"]
let jinit_transformInfoHttpStore_3_StoreFrontInterface_HashMap_PageContext (jself : Obj.t) ((storeFrontInterface : StoreFrontInterface.storeFrontInterface), (propertiesHashMap : java_hash_map), pageContext) : unit =
  let self : transformInfoHttpStore = Obj.magic jself in
        (* super(...) is the inherit clause *) ();
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
            ignore ((Obj.magic self#logUtil)#putF (("Properties HashMap: " ^ (java_string_of (Obj.repr propertiesHashMap))), (Obj.magic self), (self#commonStrings)#cONSTRUCTOR))
        end;
        (self#setStoreName (((Obj.magic storeFrontInterface)#getName ())));
  ignore self [@@warning "-26-27-32"]
let () = java_register_constructor "TransformInfoHttpStore" (fun arguments -> Obj.repr (new transformInfoHttpStore (Obj.obj arguments)))
let new_transformInfoHttpStore_3_HashMap_HashMap_PageContext jarguments =
  jskip_transformInfoHttpStore := true;
  let self = new transformInfoHttpStore ((Obj.magic 0), (Obj.magic 0)) in
  jinit_transformInfoHttpStore_3_HashMap_HashMap_PageContext (Obj.repr self) jarguments;
  self
let () = java_register_constructor "TransformInfoHttpStore:3_HashMap_HashMap_PageContext" (fun arguments -> Obj.repr (new_transformInfoHttpStore_3_HashMap_HashMap_PageContext (Obj.obj arguments)))
let new_transformInfoHttpStore_3_StoreFrontInterface_HashMap_PageContext jarguments =
  jskip_transformInfoHttpStore := true;
  let self = new transformInfoHttpStore ((Obj.magic 0), (Obj.magic 0)) in
  jinit_transformInfoHttpStore_3_StoreFrontInterface_HashMap_PageContext (Obj.repr self) jarguments;
  self
let () = java_register_constructor "TransformInfoHttpStore:3_StoreFrontInterface_HashMap_PageContext" (fun arguments -> Obj.repr (new_transformInfoHttpStore_3_StoreFrontInterface_HashMap_PageContext (Obj.obj arguments)))


