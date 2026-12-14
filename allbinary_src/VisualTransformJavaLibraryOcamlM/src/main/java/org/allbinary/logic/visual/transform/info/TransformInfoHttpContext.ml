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
(* import org.allbinary.globals.FREEBLISKET_PATH_GLOBALS *)
(* import org.allbinary.globals.URLGLOBALS *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.io.path.AbPath *)
(* import org.allbinary.logic.io.path.AbPathData *)
(* import org.allbinary.logic.string.StringMaker *)
(* import org.allbinary.logic.string.StringUtil *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

let jskip_transformInfoHttpContext : bool ref = ref false
class transformInfoHttpContext ((propertiesHashMap : java_hash_map), pageContext) =
  object (self)
    inherit TransformInfoHttp.transformInfoHttp (TransformInfoHttp.jskip_transformInfoHttp := true; Obj.magic (0))
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    
    
    

    method getPath () : string =
        begin
        let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
        ignore ((!stringBuffer)#append ((URLGLOBALS.getMainPath ())));
        ignore ((!stringBuffer)#append ((FREEBLISKET_PATH_GLOBALS.getInstance ())#xSLPATH));
        ignore ((!stringBuffer)#append ((FREEBLISKET_PATH_GLOBALS.getInstance ())#iNSTALLPATH));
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

    initializer
      begin
        let jskip = !jskip_transformInfoHttpContext in jskip_transformInfoHttpContext := false;
        if not jskip then begin
        ignore (TransformInfoHttp.jinit_transformInfoHttp_2 (Obj.repr self) (Obj.magic (propertiesHashMap, pageContext))); () end;
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        ();
        if not jskip then begin ();
        (* super(...) is the inherit clause *) ();
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
            ignore ((Obj.magic logUtil)#putF (("Properties HashMap: " ^ (java_string_of (Obj.repr propertiesHashMap))), (Obj.magic self), (self#commonStrings)#cONSTRUCTOR))
        end;
        ignore (self#setStoreName ((StringUtil.getInstance ())#eMPTY_STRING))
        end
      end
    method jvmBinaryClassName () = "org.allbinary.logic.visual.transform.info.TransformInfoHttpContext"
  end [@@warning "-20"]
(* Java overloaded constructors: an OCaml class has one constructor *)
let jinit_transformInfoHttpContext_3 (jself : Obj.t) ((databaseHashMap : java_hash_map), (propertiesHashMap : java_hash_map), pageContext) : unit =
  let self : transformInfoHttpContext = Obj.magic jself in
        (* super(...) is the inherit clause *) ();
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
            let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
            ignore ((!stringBuffer)#append ("Database HashMap: "));
            ignore ((!stringBuffer)#append ((java_string_of (Obj.repr databaseHashMap))));
            ignore ((!stringBuffer)#append ("\nProperties HashMap: "));
            ignore ((!stringBuffer)#append ((java_string_of (Obj.repr propertiesHashMap))));
            ignore ((Obj.magic self#logUtil)#putF ((java_string_of (Obj.repr (!stringBuffer))), (Obj.magic self), (self#commonStrings)#cONSTRUCTOR))
        end;
        ignore (self#setStoreName ((StringUtil.getInstance ())#eMPTY_STRING));
  ignore self [@@warning "-26-27-32"]
let () = java_register_constructor "TransformInfoHttpContext" (fun arguments -> Obj.repr (new transformInfoHttpContext (Obj.obj arguments)))
let new_transformInfoHttpContext_3 ((databaseHashMap : java_hash_map), (propertiesHashMap : java_hash_map), pageContext) =
  jskip_transformInfoHttpContext := true;
  let self = new transformInfoHttpContext ((Obj.magic propertiesHashMap), (Obj.magic pageContext)) in
        (* super(...) is the inherit clause *) ();
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
            let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
            ignore ((!stringBuffer)#append ("Database HashMap: "));
            ignore ((!stringBuffer)#append ((java_string_of (Obj.repr databaseHashMap))));
            ignore ((!stringBuffer)#append ("\nProperties HashMap: "));
            ignore ((!stringBuffer)#append ((java_string_of (Obj.repr propertiesHashMap))));
            ignore ((Obj.magic self#logUtil)#putF ((java_string_of (Obj.repr (!stringBuffer))), (Obj.magic self), (self#commonStrings)#cONSTRUCTOR))
        end;
        ignore (self#setStoreName ((StringUtil.getInstance ())#eMPTY_STRING));
  self [@@warning "-26-27"]
let () = java_register_constructor "TransformInfoHttpContext:3" (fun arguments -> Obj.repr (new_transformInfoHttpContext_3 (Obj.obj arguments)))


