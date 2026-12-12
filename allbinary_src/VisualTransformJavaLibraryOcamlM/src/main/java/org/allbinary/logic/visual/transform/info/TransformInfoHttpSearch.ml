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
(* import org.allbinary.globals.FREEBLISKET_PATH_GLOBALS *)
(* import org.allbinary.globals.URLGLOBALS *)
(* import org.allbinary.logic.control.search.SearchRequest *)
(* import org.allbinary.logic.io.path.AbPath *)
(* import org.allbinary.logic.io.path.AbPathData *)
(* import org.allbinary.logic.string.StringMaker *)
(* import org.allbinary.logic.string.StringUtil *)

class transformInfoHttpSearch ((searchRequest : SearchRequest.searchRequest)) =
  object (self)
    inherit TransformInfoHttp.transformInfoHttp (TransformInfoHttp.jskip_transformInfoHttp := true; Obj.magic (0))
    
    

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

    initializer
      begin
        ignore (TransformInfoHttp.jinit_transformInfoHttp_2 (Obj.repr self) (Obj.magic (((Obj.magic searchRequest)#getPropertiesHashMap ()), ((Obj.magic searchRequest)#getPageContext ()))));
        ();
        (* super(...) is the inherit clause *) ();
        if ((Obj.repr ((((Obj.magic searchRequest)#getStoreFront ())#getName ()))) != (Obj.repr ((Obj.magic 0)))) then begin
            ignore (self#setStoreName ((((Obj.magic searchRequest)#getStoreFront ())#getName ())))
        end else begin
            ignore (self#setStoreName ((StringUtil.getInstance ())#eMPTY_STRING))
        end;
        let dataFileName : string ref = ref (((Obj.magic searchRequest)#getXslFile ())) in ();
        ignore (self#setTemplateFile (!dataFileName))
      end
    method jvmBinaryClassName () = "org.allbinary.logic.visual.transform.info.TransformInfoHttpSearch"
  end
let () = java_register_constructor "TransformInfoHttpSearch" (fun arguments -> Obj.repr (new transformInfoHttpSearch (Obj.obj arguments)))


