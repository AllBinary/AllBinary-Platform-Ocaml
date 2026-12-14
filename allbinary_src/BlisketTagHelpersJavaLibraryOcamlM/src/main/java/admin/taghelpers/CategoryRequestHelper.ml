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
(* package admin.taghelpers *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.util.HashMap *)
(* import java.util.Map *)
(* import java.util.Set *)
(* import javax.servlet.http.HttpServletRequest *)
(* import javax.servlet.jsp.PageContext *)
(* import org.allbinary.business.category.CategoryComponent *)
(* import org.allbinary.business.category.CategoryData *)
(* import org.allbinary.business.category.CategoryInterface *)
(* import org.allbinary.business.category.store.StoreCategoryFactory *)
(* import org.allbinary.business.context.modules.storefront.StoreFrontData *)
(* import org.allbinary.business.context.modules.storefront.StoreFrontFactory *)
(* import org.allbinary.business.context.modules.storefront.StoreFrontInterface *)
(* import org.allbinary.data.tree.category.CategoryLoaderFactory *)
(* import org.allbinary.data.tree.category.CategoryLoaderInterface *)
(* import org.allbinary.data.tree.dom.DomNodeHelper *)
(* import org.allbinary.data.tree.dom.DomSearchHelper *)
(* import org.allbinary.data.tree.dom.document.DomDocumentHelper *)
(* import org.allbinary.data.tree.dom.document.XmlDocumentHelper *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.string.StringMaker *)
(* import org.allbinary.logic.string.StringUtil *)
(* import org.allbinary.logic.visual.transform.info.TransformInfoBasic *)
(* import org.allbinary.logic.visual.transform.info.TransformInfoInterface *)
(* import org.w3c.dom.Document *)
(* import org.w3c.dom.Node *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

let categoryRequest_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_categoryRequest : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !categoryRequest_cell with Lazy.Undefined -> java_null)
let set_categoryRequest value' = categoryRequest_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "CategoryRequestHelper.get_categoryRequest" (fun _ -> Obj.repr (get_categoryRequest ()))
let () = java_register_static "CategoryRequestHelper.set_categoryRequest" (fun value' -> set_categoryRequest value'; Obj.repr ())
class categoryRequestHelper ((hashMap_arg : java_hash_map), pageContext_arg) =
  object (self)
    inherit ModifyTable.modifyTable ()
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable pageContext : Obj.t = Obj.repr 0
    method pageContext : 'r. 'r = Obj.magic pageContext
    method set_pageContext : 'v. 'v -> unit = fun value' -> pageContext <- Obj.repr value'
    val mutable hashMap : java_hash_map = (Obj.magic 0)
    method hashMap = hashMap
    method set_hashMap value' = hashMap <- value'
    val mutable request : Obj.t = Obj.repr 0
    method request : 'r. 'r = Obj.magic request
    method set_request : 'v. 'v -> unit = fun value' -> request <- Obj.repr value'
    val mutable categoryLoaderInterface : CategoryLoaderInterface.categoryLoaderInterface = (Obj.magic 0)
    method categoryLoaderInterface = categoryLoaderInterface
    method set_categoryLoaderInterface value' = categoryLoaderInterface <- value'
    val mutable categoryInterface : CategoryInterface.categoryInterface = (Obj.magic 0)
    method categoryInterface = categoryInterface
    method set_categoryInterface value' = categoryInterface <- value'
    val mutable childCategoryInterface : CategoryInterface.categoryInterface = (Obj.magic 0)
    method childCategoryInterface = childCategoryInterface
    method set_childCategoryInterface value' = childCategoryInterface <- value'
    val mutable transformInfoInterface : TransformInfoInterface.transformInfoInterface = (Obj.magic 0)
    method transformInfoInterface = transformInfoInterface
    method set_transformInfoInterface value' = transformInfoInterface <- value'
    
    

    method getXmlData () : unit =
        begin
        (try
            let map : Obj.t ref = ref ((Obj.repr ((Obj.magic request)#getParameterMap ()))) in ();
            let categoryData : CategoryData.categoryData ref = ref (((CategoryData.getInstance ()) :> CategoryData.categoryData)) in ();
            let keys : Obj.t ref = ref ((Obj.repr ((Obj.magic (!map))#keySet ()))) in ();
            let keyArray : Obj.t array ref = ref (((Obj.magic (!keys))#toArray ())) in ();
            let size : int ref = ref ((Array.length (!keyArray))) in ();
            if (!size > 0) then begin
                let xmlRequest : string ref = ref ((Obj.magic !keyArray.(0))) in ();
                let index : int ref = ref (1) in ();
                (try while ((!index < !size) && (not (String.starts_with ~prefix:((Obj.obj (get_categoryRequest ()) : string)) (!xmlRequest)))) do
                    xmlRequest := (Obj.magic !keyArray.(!index));
                    if (String.starts_with ~prefix:((Obj.obj (get_categoryRequest ()) : string)) (!xmlRequest)) then begin
                        raise Java_break
                    end
                done with Java_break -> ());
                if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#tAGHELPER)) then begin
                    ignore ((Obj.magic logUtil)#putF (!xmlRequest, (Obj.magic self), "getXmlData()"))
                end;
                let document : Obj.t ref = ref ((Obj.repr (DomDocumentHelper.create_j1_String (!xmlRequest)))) in ();
                let requestNode : Obj.t ref = ref ((Obj.repr (DomSearchHelper.getNode ((!categoryData)#rEQUEST, ((Obj.magic (!document))#getChildNodes ()))))) in ();
                if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#tAGHELPER)) then begin
                    ignore ((Obj.magic logUtil)#putF ((XmlDocumentHelper.toString ((Obj.magic !document))), (Obj.magic self), "getXmlData()"))
                end;
                (self#setCategoryLoader ((Obj.magic !requestNode)));
                let parentCategoryNode : Obj.t ref = ref ((Obj.repr (DomSearchHelper.getNode ((!categoryData)#pARENT, ((Obj.magic (!requestNode))#getChildNodes ()))))) in ();
                let categoryNode : Obj.t ref = ref ((Obj.repr (DomSearchHelper.getNode ((!categoryData)#nAME, ((Obj.magic (!parentCategoryNode))#getChildNodes ()))))) in ();
                categoryInterface <- (Obj.magic ((new StoreCategoryFactory.storeCategoryFactory (transformInfoInterface))#getRootInstanceFromNode ((Obj.magic !categoryNode))));
                categoryInterface <- (categoryLoaderInterface#get (categoryInterface));
                if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#tAGHELPER)) then begin
                    ignore (categoryInterface#log ());
                    ignore ((Obj.magic logUtil)#putF ("Loaded Parent Category", (Obj.magic self), "getXmlData()"))
                end;
                let childCategoryNode : Obj.t ref = ref ((Obj.repr (DomSearchHelper.getNodeNoThrow ((!categoryData)#nAME, ((Obj.magic (!requestNode))#getChildNodes ()))))) in ();
                if ((Obj.repr ((Obj.magic !childCategoryNode))) != (Obj.repr ((Obj.magic 0)))) then begin
                    if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#tAGHELPER)) then begin
                        ignore ((Obj.magic logUtil)#putF ("Loading Child Category", (Obj.magic self), "getXmlData()"))
                    end;
                    childCategoryInterface <- (Obj.magic ((new StoreCategoryFactory.storeCategoryFactory (transformInfoInterface))#getInstance_j1_Node ((Obj.magic !childCategoryNode))));
                    if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#tAGHELPER)) then begin
                        ignore (childCategoryInterface#log ());
                        ignore ((Obj.magic logUtil)#putF ("Loaded Child Category", (Obj.magic self), "getXmlData()"))
                    end
                end else begin
                    childCategoryInterface <- categoryInterface
                end
            end
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#tAGHELPERERROR)) then begin
                ignore ((Obj.magic logUtil)#put ((Obj.magic commonStrings)#eXCEPTION, (Obj.magic self), "getXmlData()", e))
            end
        end)
        end [@@warning "-7"]
    

    method setCategoryLoader : 'any1. 'any1 -> unit = fun (requestNode) ->
        let requestNode = Obj.repr requestNode in
        begin
        let storeNameNode : Obj.t ref = ref ((Obj.repr (DomSearchHelper.getNode ((StoreFrontData.getInstance ())#nAME, ((Obj.magic requestNode)#getChildNodes ()))))) in ();
        if ((Obj.repr ((Obj.magic !storeNameNode))) != (Obj.repr ((Obj.magic 0)))) then begin
            let storeName : string ref = ref ((DomNodeHelper.getTextNodeValue_j1 ((Obj.magic !storeNameNode)))) in ();
            if ((Obj.repr (!storeName)) != (Obj.repr ((Obj.magic 0)))) then begin
                let storeFrontInterface : StoreFrontInterface.storeFrontInterface ref = ref (((StoreFrontFactory.getInstance (!storeName)) :> StoreFrontInterface.storeFrontInterface)) in ();
                transformInfoInterface <- (Obj.magic (new TransformInfoBasic.transformInfoBasic (!storeFrontInterface, hashMap, (Obj.magic pageContext))));
                if ((Obj.repr (transformInfoInterface)) == (Obj.repr ((Obj.magic 0)))) then begin
                    raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr ("TransformInfo null")))
                end;
                let storeCategoryFactory : StoreCategoryFactory.storeCategoryFactory ref = ref (((new StoreCategoryFactory.storeCategoryFactory (transformInfoInterface)) :> StoreCategoryFactory.storeCategoryFactory)) in ();
                categoryLoaderInterface <- (CategoryLoaderFactory.getInstance (!storeCategoryFactory))
            end else begin
                raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr (("Store Name Error: " ^ !storeName))))
            end
        end
        end [@@warning "-7-20"]
    

    method insert () : string =
        begin
        (try
            let success : string ref = ref ("Successfully Added the following to the Category table") in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLTAGS)) then begin
                ignore ((Obj.magic logUtil)#putF ("inserting", (Obj.magic self), "insert()"))
            end;
            ignore (categoryLoaderInterface#insert (categoryInterface, childCategoryInterface));
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLTAGS)) then begin
                ignore ((Obj.magic logUtil)#putF (!success, (Obj.magic self), "insert()"))
            end;
            !success
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            let error : string ref = ref ("Failed to add item to Category") in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLTAGSERROR)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#eXCEPTION, (Obj.magic self), "insert()", e))
            end;
            !error
        end)
        end [@@warning "-7"]
    

    method delete () : string =
        begin
        (try
            let success : string ref = ref (((("Successfully Removed " ^ (CategoryData.getInstance ())#nAME) ^ "=") ^ java_string_of (Obj.repr ((childCategoryInterface#getPath ()))))) in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLTAGS)) then begin
                ignore ((Obj.magic logUtil)#putF ("Deleting", (Obj.magic self), "delete()"))
            end;
            ignore (categoryLoaderInterface#delete (categoryInterface, childCategoryInterface));
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLTAGS)) then begin
                ignore ((Obj.magic logUtil)#putF (!success, (Obj.magic self), "delete()"))
            end;
            !success
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            (try
                let error : string ref = ref (("Failed to remove category: " ^ java_string_of (Obj.repr ((childCategoryInterface#getPath ()))))) in ();
                if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLTAGSERROR)) then begin
                    ignore ((Obj.magic logUtil)#put ((self#commonStrings)#eXCEPTION, (Obj.magic self), "delete()", e))
                end;
                !error
            with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e2 -> begin
                let error : string ref = ref ("Failed to remove category and show the path of the failed category") in ();
                if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLTAGSERROR)) then begin
                    ignore ((Obj.magic logUtil)#put ((self#commonStrings)#eXCEPTION, (Obj.magic self), "delete()", e2))
                end;
                !error
            end)
        end)
        end [@@warning "-7"]
    

    method viewCategory () : string =
        begin
        (try
            let document : Obj.t ref = ref ((Obj.repr ((new CategoryComponent.categoryComponent (childCategoryInterface))#toXmlDoc ()))) in ();
            let xmlString : string ref = ref ((XmlDocumentHelper.toString ((Obj.magic !document)))) in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLTAGS)) then begin
                ignore ((Obj.magic logUtil)#putF (!xmlString, (Obj.magic self), "viewCategory()"))
            end;
            !xmlString
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            let error : string ref = ref ("Failed to get Category") in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLTAGSERROR)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#eXCEPTION, (Obj.magic self), "viewCategory()", e))
            end;
            !error
        end)
        end [@@warning "-7"]
    

    method viewCategories () : string =
        begin
        (try
            let success : string ref = ref ((StringUtil.getInstance ())#eMPTY_STRING) in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLTAGS)) then begin
                ignore ((Obj.magic logUtil)#putF (!success, (Obj.magic self), "viewCategories()"))
            end;
            !success
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            let error : string ref = ref ("Failed to view Categories table") in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLTAGSERROR)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#eXCEPTION, (Obj.magic self), "viewCategories()", e))
            end;
            !error
        end)
        end [@@warning "-7"]
    

    method update () : string =
        begin
        (try
            let success : string ref = ref ("New Item Successfully added") in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLTAGS)) then begin
                ignore ((Obj.magic logUtil)#putF (!success, (Obj.magic self), "update()"))
            end;
            !success
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            let error : string ref = ref ("Failed to add Item") in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLTAGSERROR)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#eXCEPTION, (Obj.magic self), "update()", e))
            end;
            !error
        end)
        end [@@warning "-7"]

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        ();
        (try
            request <- Obj.repr ((Obj.magic ((Obj.magic pageContext_arg)#getRequest ())));
            pageContext <- Obj.repr (pageContext_arg);
            hashMap <- hashMap_arg;
            (self#getXmlData ())
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#tAGHELPERERROR)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#eXCEPTION, (Obj.magic self), "CategoryRequestHelper()", e))
            end
        end)
      end
    method jvmBinaryClassName () = "admin.taghelpers.CategoryRequestHelper"
  end [@@warning "-20"]
let () = java_register_constructor "CategoryRequestHelper" (fun arguments -> Obj.repr (new categoryRequestHelper (Obj.obj arguments)))

let () = categoryRequest_cell := lazy (Obj.repr ((java_string_of (Obj.repr ((((new StringMaker.stringMaker ())#append ("<"))#append ((CategoryData.getInstance ())#rEQUEST))#append (">"))))))


