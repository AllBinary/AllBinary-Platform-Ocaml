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
(* package org.allbinary.logic.visual.dhtml.style *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.util.HashMap *)
(* import org.allbinary.util.BasicArrayList *)
(* import org.allbinary.util.BasicArrayListD *)
(* import org.allbinary.data.tree.dom.DomSearchHelper *)
(* import org.allbinary.data.tree.dom.document.XmlDocumentHelper *)
(* import org.allbinary.logic.communication.http.request.NameSpaceRequestParamData *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.visual.dhtml.style.css.CssElementData *)
(* import org.allbinary.logic.visual.dhtml.style.css.CssElementsValidationFactory *)
(* import org.allbinary.string.CommonStrings *)
(* import org.w3c.dom.Document *)
(* import org.w3c.dom.Node *)
(* import org.w3c.dom.NodeList *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "StylesValidationFactory.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "StylesValidationFactory.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class stylesValidationFactory () =
  object (self)
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    
    

    method getInstance : 'any1 'return. 'any1 -> 'return = fun (document) ->
        let document = Obj.repr document in
        try
        begin
        let commonStrings : CommonStrings.commonStrings ref = ref (((CommonStrings.getInstance ()) :> CommonStrings.commonStrings)) in ();
        let nodeList : Obj.t ref = ref ((Obj.repr ((Obj.magic document)#getElementsByTagName ((StylesData.getInstance ())#nAME)))) in ();
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
            ignore ((Obj.magic logUtil)#putF (("Style Present: " ^ (XmlDocumentHelper.toString ((Obj.magic document)))), (Obj.magic self), (!commonStrings)#gET_INSTANCE))
        end;
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
            ignore ((Obj.magic logUtil)#putF (("Styles Present: " ^ java_string_of (Obj.repr (((Obj.magic (!nodeList))#getLength ())))), (Obj.magic self), (!commonStrings)#gET_INSTANCE))
        end;
        for index = 0 to ((Obj.magic (!nodeList))#getLength ()) - 1 do
            let stylesNode : Obj.t ref = ref ((Obj.repr ((Obj.magic (!nodeList))#item (index)))) in ();
            let styleNodeList : BasicArrayList.basicArrayList ref = ref (((DomSearchHelper.getAllNodes ((StyleData.getInstance ())#nAME, ((Obj.magic (!stylesNode))#getChildNodes ()))) :> BasicArrayList.basicArrayList)) in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
                ignore ((Obj.magic logUtil)#putF (("Number Of Style Nodes Present: " ^ java_string_of (Obj.repr (((!styleNodeList)#size ())))), (Obj.magic self), (!commonStrings)#gET_INSTANCE))
            end;
            for styleNodesIndex = 0 to ((!styleNodeList)#size ()) - 1 do
                let styleNode : Obj.t ref = ref ((Obj.repr (Obj.magic ((!styleNodeList)#get (styleNodesIndex))))) in ();
                let cssElementStyleNodeList : BasicArrayList.basicArrayList ref = ref (((DomSearchHelper.getAllNodes ((CssElementData.getInstance ())#nAME, ((Obj.magic (!styleNode))#getChildNodes ()))) :> BasicArrayList.basicArrayList)) in ();
                if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
                    ignore ((Obj.magic logUtil)#putF (("Number Of Element Nodes Present: " ^ java_string_of (Obj.repr (((!cssElementStyleNodeList)#size ())))), (Obj.magic self), (!commonStrings)#gET_INSTANCE))
                end;
                raise (Java_return (Obj.repr ((CssElementsValidationFactory.getInstance_j1_BasicArrayList (!cssElementStyleNodeList)))))
            done
        done;
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
            ignore ((Obj.magic logUtil)#putF ("No Style Present", (Obj.magic self), (!commonStrings)#gET_INSTANCE))
        end;
        (Obj.magic ((new BasicArrayListD.basicArrayListD ())))
        end
        with Java_return value -> Obj.obj value [@@warning "-20"]

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.visual.dhtml.style.StylesValidationFactory"
  end [@@warning "-20"]
let () = java_register_constructor "StylesValidationFactory" (fun arguments -> Obj.repr (new stylesValidationFactory (Obj.obj arguments)))

let rec getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
and getInstance_j0 : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end

and getInstance_j1 : 'return. java_hash_map -> 'return = fun ((hashMap : java_hash_map)) ->
        begin
        let stylesDocument : Obj.t ref = ref ((Obj.repr (Obj.magic (hashMap#get ((NameSpaceRequestParamData.get_dOCUMENT ())))))) in ();
        (Obj.magic (((getInstance_j0 ())#getInstance ((Obj.magic !stylesDocument)))))
        end
let () = java_register_static "StylesValidationFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))
let () = java_register_static "StylesValidationFactory.getInstance_j0" (fun arguments -> Obj.repr (getInstance_j0 (Obj.obj arguments)))
let () = java_register_static "StylesValidationFactory.getInstance_j1" (fun arguments -> Obj.repr (getInstance_j1 (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new stylesValidationFactory ())))


