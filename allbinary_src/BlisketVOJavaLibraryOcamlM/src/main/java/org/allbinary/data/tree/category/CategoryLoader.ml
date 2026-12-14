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
(* package org.allbinary.data.tree.category *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.business.category.CategoryData *)
(* import org.allbinary.business.category.CategoryFactoryInterface *)
(* import org.allbinary.business.category.CategoryInterface *)
(* import org.allbinary.business.category.properties.CategoryProperties *)
(* import org.allbinary.business.category.properties.CategoryPropertiesInterface *)
(* import org.allbinary.data.tree.dom.DomSearchHelper *)
(* import org.allbinary.data.tree.dom.document.DomDocumentHelper *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.control.crypt.file.CryptFileReader *)
(* import org.allbinary.logic.io.file.AbFile *)
(* import org.allbinary.logic.io.path.AbPath *)
(* import org.w3c.dom.Document *)
(* import org.w3c.dom.Node *)
(* import org.w3c.dom.NodeList *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

class categoryLoader ((categoryFactoryInterface_arg : CategoryFactoryInterface.categoryFactoryInterface)) =
  object (self)
    inherit CategoryModifierTree.categoryModifierTree (categoryFactoryInterface_arg)
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    
    

    method getDoc : 'any1 'return. 'any1 -> 'return = fun (categoryInterface) ->
        let categoryInterface = Obj.repr categoryInterface in
        try
        begin
        (try
            if ((Obj.repr ((((Obj.magic categoryInterface)#getProperties ())#getPath (((Obj.magic categoryInterface)#getHierarchy ()))))) != (Obj.repr ((Obj.magic 0)))) then begin
                if ((((Obj.magic categoryInterface)#getHierarchy ())#getLevel ()) == 1) then begin
                    let rootAbFile : Obj.t ref = ref ((Obj.repr (Obj.magic (java_call_static "AbFile.createAbFileFromAbPath" (Obj.repr (((Obj.magic categoryInterface)#getRootFilePath ()))))))) in ();
                    if (not ((Obj.magic (!rootAbFile))#isDirectory ())) then begin
                        ignore ((Obj.magic (!rootAbFile))#mkdirs ());
                        if (not ((Obj.magic (!rootAbFile))#isDirectory ())) then begin
                            raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr ("Could Not Create Directory")))
                        end;
                        ignore (self#save ((Obj.magic categoryInterface)))
                    end
                end;
                let fileAbPath : AbPath.abPath ref = ref ((((Obj.magic categoryInterface)#getFilePath ()) :> AbPath.abPath)) in ();
                let cryptFileReader : Obj.t ref = ref ((Obj.repr (Obj.obj (java_new "CryptFileReader" (Obj.repr ((CategoryData.getInstance ())#uNCRYPTED_EXTENSION, (CategoryData.getInstance ())#eNCRYPTED_EXTENSION)))))) in ();
                let document : Obj.t ref = ref ((Obj.repr (DomDocumentHelper.create_j1_String (((Obj.magic (!cryptFileReader))#get (!fileAbPath)))))) in ();
                raise (Java_return (Obj.repr ((Obj.magic !document))))
            end else begin
                raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr ("Null Category")))
            end
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLLOGGING)) then begin
                (try
                    ignore ((Obj.magic categoryInterface)#log ())
                with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e2 -> begin
                    ignore ((Obj.magic logUtil)#put ("Could Not Log Category", (Obj.magic self), "getDoc", e))
                end);
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#fAILURE, (Obj.magic self), "getDoc", e))
            end;
            (Obj.magic ((Obj.magic 0)))
        end)
        end
        with Java_return value -> Obj.obj value [@@warning "-7-20"]
    

    method get : 'any1 'return. 'any1 -> 'return = fun (categoryInterface) ->
        let categoryInterface = Obj.repr categoryInterface in
        begin
        (try
            let document : Obj.t ref = ref ((Obj.repr (self#getDoc ((Obj.magic categoryInterface))))) in ();
            let categoryNode : Obj.t ref = ref ((Obj.repr (DomSearchHelper.getNode ((CategoryData.getInstance ())#nAME, ((Obj.magic (!document))#getChildNodes ()))))) in ();
            (Obj.magic ((self#addProperties ((Obj.magic categoryInterface), ((Obj.magic (!categoryNode))#getChildNodes ())))))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLLOGGING)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#fAILURE, (Obj.magic self), (self#commonStrings)#gET, e))
            end;
            (Obj.magic ((Obj.magic 0)))
        end)
        end [@@warning "-7-20"]

    method get_j1_CategoryInterface : 'any1 'return. 'any1 -> 'return = fun (categoryInterface) ->
        let categoryInterface = Obj.repr categoryInterface in
        begin
        (try
            let document : Obj.t ref = ref ((Obj.repr (self#getDoc ((Obj.magic categoryInterface))))) in ();
            let categoryNode : Obj.t ref = ref ((Obj.repr (DomSearchHelper.getNode ((CategoryData.getInstance ())#nAME, ((Obj.magic (!document))#getChildNodes ()))))) in ();
            (Obj.magic ((self#addProperties ((Obj.magic categoryInterface), ((Obj.magic (!categoryNode))#getChildNodes ())))))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLLOGGING)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#fAILURE, (Obj.magic self), (self#commonStrings)#gET, e))
            end;
            (Obj.magic ((Obj.magic 0)))
        end)
        end [@@warning "-7-20"]
    

    method get_j1_Document : 'any1 'return. 'any1 -> 'return = fun (document) ->
        let document = Obj.repr document in
        begin
        (try
            let categoryNode : Obj.t ref = ref ((Obj.repr (DomSearchHelper.getNode ((CategoryData.getInstance ())#nAME, ((Obj.magic document)#getChildNodes ()))))) in ();
            let loadedCategoryInterface : CategoryInterface.categoryInterface ref = ref ((((self#categoryFactoryInterface)#getRootInstanceFromNode ((Obj.magic !categoryNode))) :> CategoryInterface.categoryInterface)) in ();
            (Obj.magic ((self#addProperties (!loadedCategoryInterface, ((Obj.magic (!categoryNode))#getChildNodes ())))))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLLOGGING)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#fAILURE, (Obj.magic self), (self#commonStrings)#gET, e))
            end;
            (Obj.magic ((Obj.magic 0)))
        end)
        end [@@warning "-7-20"]
    

    method getAll_j1 : 'any1 'return. 'any1 -> 'return = fun (categoryInterface) ->
        let categoryInterface = Obj.repr categoryInterface in
        begin
        (try
            let document : Obj.t ref = ref ((Obj.repr (self#getDoc ((Obj.magic categoryInterface))))) in ();
            (Obj.magic ((self#getAll_j1_Document ((Obj.magic !document)))))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLLOGGING)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#fAILURE, (Obj.magic self), (self#commonStrings)#gET, e))
            end;
            (Obj.magic ((Obj.magic 0)))
        end)
        end [@@warning "-7-20"]

    method getAll_j1_CategoryInterface : 'any1 'return. 'any1 -> 'return = fun (categoryInterface) ->
        let categoryInterface = Obj.repr categoryInterface in
        begin
        (try
            let document : Obj.t ref = ref ((Obj.repr (self#getDoc ((Obj.magic categoryInterface))))) in ();
            (Obj.magic ((self#getAll_j1_Document ((Obj.magic !document)))))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLLOGGING)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#fAILURE, (Obj.magic self), (self#commonStrings)#gET, e))
            end;
            (Obj.magic ((Obj.magic 0)))
        end)
        end [@@warning "-7-20"]
    

    method getAll : 'any1 'return. 'any1 -> 'return = fun (document) ->
        let document = Obj.repr document in
        begin
        (try
            let categoryNode : Obj.t ref = ref ((Obj.repr (DomSearchHelper.getNode ((CategoryData.getInstance ())#nAME, ((Obj.magic document)#getChildNodes ()))))) in ();
            let loadedCategoryInterface : CategoryInterface.categoryInterface ref = ref ((((self#categoryFactoryInterface)#getRootInstanceFromNode ((Obj.magic !categoryNode))) :> CategoryInterface.categoryInterface)) in ();
            (Obj.magic ((self#addProperties (!loadedCategoryInterface, ((Obj.magic (!categoryNode))#getChildNodes ())))))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLLOGGING)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#fAILURE, (Obj.magic self), (self#commonStrings)#gET, e))
            end;
            (Obj.magic ((Obj.magic 0)))
        end)
        end [@@warning "-7-20"]

    method getAll_j1_Document : 'any1 'return. 'any1 -> 'return = fun (document) ->
        let document = Obj.repr document in
        begin
        (try
            let categoryNode : Obj.t ref = ref ((Obj.repr (DomSearchHelper.getNode ((CategoryData.getInstance ())#nAME, ((Obj.magic document)#getChildNodes ()))))) in ();
            let loadedCategoryInterface : CategoryInterface.categoryInterface ref = ref ((((self#categoryFactoryInterface)#getRootInstanceFromNode ((Obj.magic !categoryNode))) :> CategoryInterface.categoryInterface)) in ();
            (Obj.magic ((self#addProperties (!loadedCategoryInterface, ((Obj.magic (!categoryNode))#getChildNodes ())))))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLLOGGING)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#fAILURE, (Obj.magic self), (self#commonStrings)#gET, e))
            end;
            (Obj.magic ((Obj.magic 0)))
        end)
        end [@@warning "-7-20"]
    

    method getAll_j2 : 'any1 'any2 'return. 'any1 * 'any2 -> 'return = fun (parentCategoryInterface, categoryNodeList) ->
        let parentCategoryInterface = Obj.repr parentCategoryInterface in
        let categoryNodeList = Obj.repr categoryNodeList in
        begin
        (try
            if ((Obj.repr ((Obj.magic categoryNodeList))) != (Obj.repr ((Obj.magic 0)))) then begin
                for index = 0 to ((Obj.magic categoryNodeList)#getLength ()) - 1 do
                    let categoryNode : Obj.t ref = ref ((Obj.repr ((Obj.magic categoryNodeList)#item (index)))) in ();
                    if (((Obj.repr ((Obj.magic !categoryNode))) != (Obj.repr ((Obj.magic 0)))) && ((((Obj.magic (!categoryNode))#getNodeName ())#compareTo ((CategoryData.getInstance ())#nAME)) == 0)) then begin
                        let categoryInterface : CategoryInterface.categoryInterface ref = ref (((Obj.magic ((self#categoryFactoryInterface)#getInstance_j3_CategoryInterface_CategoryInterface_Node ((((Obj.magic parentCategoryInterface)#getHierarchy ())#getRoot ()), (Obj.magic parentCategoryInterface), (Obj.magic !categoryNode)))) :> CategoryInterface.categoryInterface)) in ();
                        ignore ((Obj.magic parentCategoryInterface)#addChild (!categoryInterface))
                    end
                done
            end;
            (Obj.magic ((Obj.magic parentCategoryInterface)))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLLOGGING)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#fAILURE, (Obj.magic self), (self#commonStrings)#gET, e))
            end;
            (Obj.magic ((Obj.magic 0)))
        end)
        end [@@warning "-7-20"]
    

    method addProperties : 'any1 'any2 'return. 'any1 * 'any2 -> 'return = fun (loadedCategoryInterface, categoryNodeList) ->
        let loadedCategoryInterface = Obj.repr loadedCategoryInterface in
        let categoryNodeList = Obj.repr categoryNodeList in
        begin
        (try
            if ((Obj.repr ((Obj.magic categoryNodeList))) != (Obj.repr ((Obj.magic 0)))) then begin
                for index = 0 to ((Obj.magic categoryNodeList)#getLength ()) - 1 do
                    let categoryNode : Obj.t ref = ref ((Obj.repr ((Obj.magic categoryNodeList)#item (index)))) in ();
                    if (((Obj.repr ((Obj.magic !categoryNode))) != (Obj.repr ((Obj.magic 0)))) && ((((Obj.magic (!categoryNode))#getNodeName ())#compareTo ((CategoryData.getInstance ())#nAME)) == 0)) then begin
                        let categoryPropertiesInterface : CategoryPropertiesInterface.categoryPropertiesInterface ref = ref (((Obj.magic (CategoryProperties.new_categoryProperties_1_Node ((Obj.magic !categoryNode)))) :> CategoryPropertiesInterface.categoryPropertiesInterface)) in ();
                        ignore ((Obj.magic loadedCategoryInterface)#addChildProperty (!categoryPropertiesInterface))
                    end
                done
            end;
            (Obj.magic ((Obj.magic loadedCategoryInterface)))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLLOGGING)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#fAILURE, (Obj.magic self), (self#commonStrings)#gET, e))
            end;
            (Obj.magic ((Obj.magic 0)))
        end)
        end [@@warning "-7-20"]

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        ();
        (* super(...) is the inherit clause *) ();
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#cATEGORY)) then begin
            ignore ((Obj.magic logUtil)#putF ((self#commonStrings)#sTART, (Obj.magic self), "CategoryLoader(CategoryFactoryInterface categoryFactoryInterface)"))
        end
      end
    method jvmBinaryClassName () = "org.allbinary.data.tree.category.CategoryLoader"
  end [@@warning "-20"]
let () = java_register_constructor "CategoryLoader" (fun arguments -> Obj.repr (new categoryLoader (Obj.obj arguments)))


