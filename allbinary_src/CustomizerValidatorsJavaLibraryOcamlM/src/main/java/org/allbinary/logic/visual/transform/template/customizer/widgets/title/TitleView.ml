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
(* package org.allbinary.logic.visual.transform.template.customizer.widgets.title *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.util.HashMap *)
(* import org.allbinary.data.tree.dom.DomData *)
(* import org.allbinary.data.tree.dom.DomNodeHelper *)
(* import org.allbinary.data.tree.dom.DomNodeInterface *)
(* import org.allbinary.data.tree.dom.DomSearchHelper *)
(* import org.allbinary.data.tree.dom.ModDomHelper *)
(* import org.allbinary.logic.StdUtil *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.string.StringValidationUtil *)
(* import org.allbinary.string.CommonStrings *)
(* import org.w3c.dom.Document *)
(* import org.w3c.dom.Node *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

let nAME : string = "None"
let get_nAME () = nAME
let () = java_register_static "TitleView.get_nAME" (fun _ -> Obj.repr (get_nAME ()))
let jskip_titleView : bool ref = ref false
class titleView () =
  object (self)
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable commonStrings : CommonStrings.commonStrings = (Obj.magic 0)
    method commonStrings = commonStrings
    method set_commonStrings value' = commonStrings <- value'
    val mutable title : string = ""
    method title = title
    method set_title value' = title <- value'
    
    
    
    

    method getTitle () : string =
        begin
        title
        end
    

    method getFormData ((hashMap : java_hash_map)) : unit =
        begin
        title <- (Obj.magic (hashMap#get ((TitleData.getInstance ())#tEXT)));
        if ((StringValidationUtil.getInstance ())#isEmpty (title)) then begin
            title <- nAME
        end
        end
    

    method toHashMap () : java_hash_map =
        begin
        let hashMap : java_hash_map ref = ref ((((Obj.magic (Allbinary_java_null.java_non_null "StdUtil.getInstance" (java_call_static "StdUtil.getInstance" (Obj.repr ()))))#createHashMap ()) :> java_hash_map)) in ();
        ignore ((!hashMap)#put ((TitleData.getInstance ())#tEXT, (self#getTitle ())));
        (!hashMap :> java_hash_map)
        end
    

    method toXmlNode : 'any1 'return. 'any1 -> 'return = fun (document) ->
        let document = Obj.repr document in
        begin
        let hashMap : java_hash_map ref = ref (((self#toHashMap ()) :> java_hash_map)) in ();
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
            ignore ((Obj.magic logUtil)#putF (("TitleView HashMap: " ^ (java_string_of (Obj.repr (!hashMap)))), (Obj.magic self), "toXmlNode()"))
        end;
        (Obj.magic ((ModDomHelper.createNameValueNodes_j3_Document_String_HashMap ((Obj.magic document), (TitleData.getInstance ())#nAME, !hashMap))))
        end [@@warning "-20"]

    initializer
      begin
        let jskip = !jskip_titleView in jskip_titleView := false;
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        commonStrings <- ((CommonStrings.getInstance ()) :> CommonStrings.commonStrings);
        ();
        if not jskip then begin ();
        title <- nAME
        end
      end
    method jvmBinaryClassName () = "org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleView"
  end [@@warning "-20"]
(* Java overloaded constructors: an OCaml class has one constructor *)
let jinit_titleView_1_Node (jself : Obj.t) (node) : unit =
  let self : titleView = Obj.magic jself in
        let titleTextNode : Obj.t ref = ref ((Obj.repr (DomSearchHelper.getNode ((TitleData.getInstance ())#tEXT, ((Obj.magic node)#getChildNodes ()))))) in ();
        let valueNode : Obj.t ref = ref ((Obj.repr (DomSearchHelper.getNode ((DomData.get_vALUE ()), ((Obj.magic (!titleTextNode))#getChildNodes ()))))) in ();
        self#set_title ((DomNodeHelper.getTextNodeValue_j1 ((Obj.magic !valueNode))));
        if ((StringValidationUtil.getInstance ())#isEmpty (self#title)) then begin
            self#set_title (nAME)
        end;
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
            ignore ((Obj.magic self#logUtil)#putF (("Title: " ^ java_string_of (Obj.repr ((self#getTitle ())))), (Obj.magic self), "Consructor()"))
        end;
  ignore self [@@warning "-26-27-32"]
let jinit_titleView_1_HashMap (jself : Obj.t) ((hashMap : java_hash_map)) : unit =
  let self : titleView = Obj.magic jself in
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
            ignore ((Obj.magic self#logUtil)#putF (("HashMap: " ^ (java_string_of (Obj.repr hashMap))), (Obj.magic self), self#commonStrings#cONSTRUCTOR))
        end;
        (self#getFormData (hashMap));
  ignore self [@@warning "-26-27-32"]
let () = java_register_constructor "TitleView" (fun arguments -> Obj.repr (new titleView (Obj.obj arguments)))
let new_titleView_1_Node (node) =
  let self = new titleView () in
        let titleTextNode : Obj.t ref = ref ((Obj.repr (DomSearchHelper.getNode ((TitleData.getInstance ())#tEXT, ((Obj.magic node)#getChildNodes ()))))) in ();
        let valueNode : Obj.t ref = ref ((Obj.repr (DomSearchHelper.getNode ((DomData.get_vALUE ()), ((Obj.magic (!titleTextNode))#getChildNodes ()))))) in ();
        self#set_title ((DomNodeHelper.getTextNodeValue_j1 ((Obj.magic !valueNode))));
        if ((StringValidationUtil.getInstance ())#isEmpty (self#title)) then begin
            self#set_title (nAME)
        end;
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
            ignore ((Obj.magic self#logUtil)#putF (("Title: " ^ java_string_of (Obj.repr ((self#getTitle ())))), (Obj.magic self), "Consructor()"))
        end;
  self [@@warning "-26-27"]
let new_titleView_1_HashMap ((hashMap : java_hash_map)) =
  let self = new titleView () in
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
            ignore ((Obj.magic self#logUtil)#putF (("HashMap: " ^ (java_string_of (Obj.repr hashMap))), (Obj.magic self), self#commonStrings#cONSTRUCTOR))
        end;
        (self#getFormData (hashMap));
  self [@@warning "-26-27"]


