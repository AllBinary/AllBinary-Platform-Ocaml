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
(* package org.allbinary.logic.communication.log.config *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.business.entry.EntryData *)
(* import org.allbinary.data.tree.dom.DomNodeHelper *)
(* import org.allbinary.data.tree.dom.DomSearchHelper *)
(* import org.allbinary.data.tree.dom.document.DomDocumentHelper *)
(* import org.allbinary.globals.PATH_GLOBALS *)
(* import org.allbinary.globals.URLGLOBALS *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigType *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeData *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypesData *)
(* import org.allbinary.logic.io.AbFileLocalInputStream *)
(* import org.allbinary.logic.io.file.AbFile *)
(* import org.allbinary.logic.java.bool.BooleanUtil *)
(* import org.allbinary.logic.string.StringMaker *)
(* import org.allbinary.util.BasicArrayList *)
(* import org.allbinary.util.BasicArrayListD *)
(* import org.w3c.dom.Document *)
(* import org.w3c.dom.Node *)
(* import org.w3c.dom.NodeList *)

let jskip_logConfig : bool ref = ref false
class logConfig (node) =
  object (self)
    val mutable isEnabled : bool = false
    method jfield_isEnabled = isEnabled
    method set_isEnabled value' = isEnabled <- value'
    val mutable name : string = ""
    method name = name
    method set_name value' = name <- value'
    val mutable description : string = ""
    method description = description
    method set_description value' = description <- value'
    val mutable path : string = ""
    method path = path
    method set_path value' = path <- value'
    val mutable fileName : string = ""
    method fileName = fileName
    method set_fileName value' = fileName <- value'
    
    
    

    method getName () : string =
        begin
        name
        end
    

    method isEnabled () : bool =
        begin
        isEnabled
        end
    

    method enable () : unit =
        begin
        isEnabled <- true
        end
    

    method disable () : unit =
        begin
        isEnabled <- false
        end
    

    method getDescription () : string =
        begin
        description
        end
    

    method getFileName () : string =
        begin
        fileName
        end
    

    method setName ((value : string)) : unit =
        begin
        name <- value
        end
    

    method setDescription ((value : string)) : unit =
        begin
        description <- value
        end
    

    method setPath ((value : string)) : unit =
        begin
        path <- value
        end
    

    method setFileName ((value : string)) : unit =
        begin
        fileName <- value
        end
    

    method getDoc : 'return. unit -> 'return = fun () ->
        begin
        let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
        ignore ((!stringBuffer)#append ((URLGLOBALS.getWebappPath ())));
        ignore ((!stringBuffer)#append ((PATH_GLOBALS.getInstance ())#iNIT_PATH));
        ignore ((!stringBuffer)#append ((self#getFileName ())));
        let file : Obj.t ref = ref ((Obj.repr (Obj.magic (java_call_static "AbFile.createAbFile" (Obj.repr ((java_string_of (Obj.repr (!stringBuffer))))))))) in ();
        let document : Obj.t ref = ref ((Obj.repr (DomDocumentHelper.create_j1_InputStream ((Obj.obj (java_new "AbFileLocalInputStream" (Obj.repr ((Obj.magic !file))))))))) in ();
        (Obj.magic ((Obj.magic !document)))
        end
    

    method getTypeVector : 'return. unit -> 'return = fun () ->
        begin
        let logKeyVector : BasicArrayList.basicArrayList ref = ref (((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList)) in ();
        let document : Obj.t ref = ref ((Obj.repr (self#getDoc ()))) in ();
        let logConfigTypesNodeList : Obj.t ref = ref ((Obj.repr ((Obj.magic (!document))#getElementsByTagName ((LogConfigTypesData.getInstance ())#nAME)))) in ();
        let logConfigTypesNode : Obj.t ref = ref ((Obj.repr ((Obj.magic (!logConfigTypesNodeList))#item (0)))) in ();
        let logConfigTypeNodeVector : BasicArrayList.basicArrayList ref = ref (((DomSearchHelper.getAllNodes ((LogConfigTypeData.getInstance ())#nAME, ((Obj.magic (!logConfigTypesNode))#getChildNodes ()))) :> BasicArrayList.basicArrayList)) in ();
        let size : int ref = ref (((!logConfigTypeNodeVector)#size ())) in ();
        for i = 0 to !size - 1 do
            let node : Obj.t ref = ref ((Obj.repr (Obj.magic ((!logConfigTypeNodeVector)#get (i))))) in ();
            let logType : Obj.t ref = ref ((Obj.repr (Obj.magic (java_call_static "LogConfigTypes.getInstance" (Obj.repr ((Obj.magic !node))))))) in ();
            ignore ((!logKeyVector)#add ((Obj.magic !logType)))
        done;
        (Obj.magic (!logKeyVector))
        end

    initializer
      begin
        let jskip = !jskip_logConfig in jskip_logConfig := false;
        ();
        if not jskip then begin ();
        let enabledValueNode : Obj.t ref = ref ((Obj.repr (DomSearchHelper.getNode ((EntryData.getInstance ())#eNABLE, ((Obj.magic node)#getChildNodes ()))))) in ();
        let isEnabledString : string ref = ref ((DomNodeHelper.getTextNodeValue_j1 ((Obj.magic !enabledValueNode)))) in ();
        isEnabled <- ((BooleanUtil.getInstance ())#getFromString (!isEnabledString));
        let logConfigData : LogConfigData.logConfigData ref = ref (((LogConfigData.getInstance ()) :> LogConfigData.logConfigData)) in ();
        let nameValueNode : Obj.t ref = ref ((Obj.repr (DomSearchHelper.getNode ((!logConfigData)#nAME, ((Obj.magic node)#getChildNodes ()))))) in ();
        name <- (DomNodeHelper.getTextNodeValue_j1 ((Obj.magic !nameValueNode)));
        let descriptionValueNode : Obj.t ref = ref ((Obj.repr (DomSearchHelper.getNode ((!logConfigData)#dESCRIPTION, ((Obj.magic node)#getChildNodes ()))))) in ();
        description <- (DomNodeHelper.getTextNodeValue_j1 ((Obj.magic !descriptionValueNode)));
        let fileValueNode : Obj.t ref = ref ((Obj.repr (DomSearchHelper.getNode ((!logConfigData)#fILE, ((Obj.magic node)#getChildNodes ()))))) in ();
        fileName <- (DomNodeHelper.getTextNodeValue_j1 ((Obj.magic !fileValueNode)))
        end
      end
    method jvmBinaryClassName () = "org.allbinary.logic.communication.log.config.LogConfig"
  end
(* Java overloaded constructors: an OCaml class has one constructor *)
let jinit_logConfig_4 (jself : Obj.t) ((aName : string), (aDescription : string), (aPath : string), (aFileName : string)) : unit =
  let self : logConfig = Obj.magic jself in
        self#set_isEnabled (false);
        self#set_name (aName);
        self#set_description (aDescription);
        self#set_path (aPath);
        self#set_fileName (aFileName);
  ignore self [@@warning "-26-27-32"]
let () = java_register_constructor "LogConfig" (fun arguments -> Obj.repr (new logConfig (Obj.obj arguments)))
let new_logConfig_4 ((aName : string), (aDescription : string), (aPath : string), (aFileName : string)) =
  jskip_logConfig := true;
  let self = new logConfig ((Obj.magic 0)) in
        self#set_isEnabled (false);
        self#set_name (aName);
        self#set_description (aDescription);
        self#set_path (aPath);
        self#set_fileName (aFileName);
  self [@@warning "-26-27"]
let () = java_register_constructor "LogConfig:4" (fun arguments -> Obj.repr (new_logConfig_4 (Obj.obj arguments)))


