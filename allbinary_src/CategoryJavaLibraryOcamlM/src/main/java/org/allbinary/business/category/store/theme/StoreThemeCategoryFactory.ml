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
(* package org.allbinary.business.category.store.theme *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.util.HashMap *)
(* import org.allbinary.business.category.CategoryFactoryInterface *)
(* import org.allbinary.business.category.CategoryInterface *)
(* import org.allbinary.business.category.CategoryUtil *)
(* import org.allbinary.business.category.properties.CategoryPropertiesFactory *)
(* import org.allbinary.business.category.properties.CategoryPropertiesFactoryInterface *)
(* import org.allbinary.business.category.properties.root.store.theme.RootStoreThemeCategoryPropertiesFactory *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.io.path.AbPath *)
(* import org.allbinary.logic.string.StringUtil *)
(* import org.allbinary.logic.visual.transform.info.TransformInfoInterface *)
(* import org.allbinary.string.CommonStrings *)
(* import org.w3c.dom.Node *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

class storeThemeCategoryFactory ((transformInfoInterface_arg : TransformInfoInterface.transformInfoInterface)) =
  object (self)
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable commonStrings : CommonStrings.commonStrings = (Obj.magic 0)
    method commonStrings = commonStrings
    method set_commonStrings value' = commonStrings <- value'
    val mutable transformInfoInterface : TransformInfoInterface.transformInfoInterface = (Obj.magic 0)
    method transformInfoInterface = transformInfoInterface
    method set_transformInfoInterface value' = transformInfoInterface <- value'
    
    

    method getRootInstance : 'return. unit -> 'return = fun () ->
        begin
        (try
            let categoryPropertiesFactoryInterface : CategoryPropertiesFactoryInterface.categoryPropertiesFactoryInterface ref = ref (((Obj.magic (new RootStoreThemeCategoryPropertiesFactory.rootStoreThemeCategoryPropertiesFactory (transformInfoInterface))) :> CategoryPropertiesFactoryInterface.categoryPropertiesFactoryInterface)) in ();
            (Obj.magic ((Obj.magic (Obj.obj (java_new "StoreThemeCategory" (Obj.repr (transformInfoInterface, !categoryPropertiesFactoryInterface, 0)))))))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#eNTITYFACTORYERROR)) then begin
                ignore ((Obj.magic logUtil)#put (commonStrings#eXCEPTION, (Obj.magic self), "getRootInstance()", e))
            end;
            (Obj.magic ((Obj.magic 0)))
        end)
        end

    method getRootInstance_j0 : 'return. unit -> 'return = fun () ->
        begin
        (try
            let categoryPropertiesFactoryInterface : CategoryPropertiesFactoryInterface.categoryPropertiesFactoryInterface ref = ref (((Obj.magic (new RootStoreThemeCategoryPropertiesFactory.rootStoreThemeCategoryPropertiesFactory (transformInfoInterface))) :> CategoryPropertiesFactoryInterface.categoryPropertiesFactoryInterface)) in ();
            (Obj.magic ((Obj.magic (Obj.obj (java_new "StoreThemeCategory" (Obj.repr (transformInfoInterface, !categoryPropertiesFactoryInterface, 0)))))))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#eNTITYFACTORYERROR)) then begin
                ignore ((Obj.magic logUtil)#put (commonStrings#eXCEPTION, (Obj.magic self), "getRootInstance()", e))
            end;
            (Obj.magic ((Obj.magic 0)))
        end)
        end
    

    method getRootInstance_j1 : 'any1 'return. 'any1 -> 'return = fun (categoryAbPath) ->
        let categoryAbPath = Obj.repr categoryAbPath in
        begin
        (try
            let level : int ref = ref ((CategoryUtil.getPathLevel ((Obj.magic categoryAbPath)))) in ();
            let categoryPropertiesFactoryInterface : CategoryPropertiesFactoryInterface.categoryPropertiesFactoryInterface ref = ref (((Obj.magic (RootStoreThemeCategoryPropertiesFactory.new_rootStoreThemeCategoryPropertiesFactory_2_TransformInfoInterface_AbPath (Obj.magic (transformInfoInterface, (Obj.magic categoryAbPath))))) :> CategoryPropertiesFactoryInterface.categoryPropertiesFactoryInterface)) in ();
            (Obj.magic ((Obj.magic (Obj.obj (java_new "StoreThemeCategory" (Obj.repr (transformInfoInterface, !categoryPropertiesFactoryInterface, !level)))))))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#eNTITYFACTORYERROR)) then begin
                ignore ((Obj.magic logUtil)#put (commonStrings#eXCEPTION, (Obj.magic self), "getRootInstance(String)", e))
            end;
            (Obj.magic ((Obj.magic 0)))
        end)
        end [@@warning "-20"]
    

    method getRootInstanceFromNode : 'any1 'return. 'any1 -> 'return = fun (node) ->
        let node = Obj.repr node in
        begin
        (try
            let categoryPropertiesFactoryInterface : CategoryPropertiesFactoryInterface.categoryPropertiesFactoryInterface ref = ref (((Obj.magic (RootStoreThemeCategoryPropertiesFactory.new_rootStoreThemeCategoryPropertiesFactory_2_TransformInfoInterface_Node (Obj.magic (transformInfoInterface, (Obj.magic node))))) :> CategoryPropertiesFactoryInterface.categoryPropertiesFactoryInterface)) in ();
            let categoryPath : AbPath.abPath ref = ref (((new AbPath.abPath ((CategoryUtil.getNameFromNode ((Obj.magic node))), (StringUtil.getInstance ())#eMPTY_STRING)) :> AbPath.abPath)) in ();
            let level : int ref = ref ((CategoryUtil.getPathLevel (!categoryPath))) in ();
            (Obj.magic ((Obj.magic (Obj.obj (java_new "StoreThemeCategory:4_TransformInfoInterface_Node_CategoryPropertiesFactoryInterface_int" (Obj.repr (transformInfoInterface, (Obj.magic node), !categoryPropertiesFactoryInterface, !level)))))))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#eNTITYFACTORYERROR)) then begin
                ignore ((Obj.magic logUtil)#put (commonStrings#eXCEPTION, (Obj.magic self), "getRootInstance(node)", e))
            end;
            (Obj.magic ((Obj.magic 0)))
        end)
        end [@@warning "-20"]
    

    method getInstance : 'return. string * int -> 'return = fun ((categoryPath : string), (level : int)) ->
        begin
        (try
            let categoryPropertiesFactoryInterface : CategoryPropertiesFactoryInterface.categoryPropertiesFactoryInterface ref = ref (((Obj.magic (CategoryPropertiesFactory.new_categoryPropertiesFactory_1_String (categoryPath))) :> CategoryPropertiesFactoryInterface.categoryPropertiesFactoryInterface)) in ();
            (Obj.magic ((Obj.magic (Obj.obj (java_new "StoreThemeCategory" (Obj.repr (transformInfoInterface, !categoryPropertiesFactoryInterface, level)))))))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#eNTITYFACTORYERROR)) then begin
                ignore ((Obj.magic logUtil)#put (commonStrings#eXCEPTION, (Obj.magic self), "getInstance(String, int)", e))
            end;
            (Obj.magic ((Obj.magic 0)))
        end)
        end

    method getInstance_j2 : 'return. string * int -> 'return = fun ((categoryPath : string), (level : int)) ->
        begin
        (try
            let categoryPropertiesFactoryInterface : CategoryPropertiesFactoryInterface.categoryPropertiesFactoryInterface ref = ref (((Obj.magic (CategoryPropertiesFactory.new_categoryPropertiesFactory_1_String (categoryPath))) :> CategoryPropertiesFactoryInterface.categoryPropertiesFactoryInterface)) in ();
            (Obj.magic ((Obj.magic (Obj.obj (java_new "StoreThemeCategory" (Obj.repr (transformInfoInterface, !categoryPropertiesFactoryInterface, level)))))))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#eNTITYFACTORYERROR)) then begin
                ignore ((Obj.magic logUtil)#put (commonStrings#eXCEPTION, (Obj.magic self), "getInstance(String, int)", e))
            end;
            (Obj.magic ((Obj.magic 0)))
        end)
        end

    method getInstance_j2_String_int : 'return. string * int -> 'return = fun ((categoryPath : string), (level : int)) ->
        begin
        (try
            let categoryPropertiesFactoryInterface : CategoryPropertiesFactoryInterface.categoryPropertiesFactoryInterface ref = ref (((Obj.magic (CategoryPropertiesFactory.new_categoryPropertiesFactory_1_String (categoryPath))) :> CategoryPropertiesFactoryInterface.categoryPropertiesFactoryInterface)) in ();
            (Obj.magic ((Obj.magic (Obj.obj (java_new "StoreThemeCategory" (Obj.repr (transformInfoInterface, !categoryPropertiesFactoryInterface, level)))))))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#eNTITYFACTORYERROR)) then begin
                ignore ((Obj.magic logUtil)#put (commonStrings#eXCEPTION, (Obj.magic self), "getInstance(String, int)", e))
            end;
            (Obj.magic ((Obj.magic 0)))
        end)
        end
    

    method getInstance_j3 : 'any1 'any2 'return. 'any1 * 'any2 * string -> 'return = fun (rootCategoryInterface, parentCategoryInterface, (categoryPath : string)) ->
        let rootCategoryInterface = Obj.repr rootCategoryInterface in
        let parentCategoryInterface = Obj.repr parentCategoryInterface in
        begin
        (try
            let categoryPropertiesFactoryInterface : CategoryPropertiesFactoryInterface.categoryPropertiesFactoryInterface ref = ref (((Obj.magic (CategoryPropertiesFactory.new_categoryPropertiesFactory_1_String (categoryPath))) :> CategoryPropertiesFactoryInterface.categoryPropertiesFactoryInterface)) in ();
            (Obj.magic ((Obj.magic (Obj.obj (java_new "StoreThemeCategory:4_TransformInfoInterface_CategoryInterface_CategoryInterface_CategoryPropertiesFactoryInterface" (Obj.repr (transformInfoInterface, (Obj.magic rootCategoryInterface), (Obj.magic parentCategoryInterface), !categoryPropertiesFactoryInterface)))))))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#eNTITYFACTORYERROR)) then begin
                ignore ((Obj.magic logUtil)#put (commonStrings#eXCEPTION, (Obj.magic self), "getInstance(CategoryInterface, CategoryInterface , String, int)", e))
            end;
            (Obj.magic ((Obj.magic 0)))
        end)
        end [@@warning "-20"]

    method getInstance_j3_CategoryInterface_CategoryInterface_String : 'any1 'any2 'return. 'any1 * 'any2 * string -> 'return = fun (rootCategoryInterface, parentCategoryInterface, (categoryPath : string)) ->
        let rootCategoryInterface = Obj.repr rootCategoryInterface in
        let parentCategoryInterface = Obj.repr parentCategoryInterface in
        begin
        (try
            let categoryPropertiesFactoryInterface : CategoryPropertiesFactoryInterface.categoryPropertiesFactoryInterface ref = ref (((Obj.magic (CategoryPropertiesFactory.new_categoryPropertiesFactory_1_String (categoryPath))) :> CategoryPropertiesFactoryInterface.categoryPropertiesFactoryInterface)) in ();
            (Obj.magic ((Obj.magic (Obj.obj (java_new "StoreThemeCategory:4_TransformInfoInterface_CategoryInterface_CategoryInterface_CategoryPropertiesFactoryInterface" (Obj.repr (transformInfoInterface, (Obj.magic rootCategoryInterface), (Obj.magic parentCategoryInterface), !categoryPropertiesFactoryInterface)))))))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#eNTITYFACTORYERROR)) then begin
                ignore ((Obj.magic logUtil)#put (commonStrings#eXCEPTION, (Obj.magic self), "getInstance(CategoryInterface, CategoryInterface , String, int)", e))
            end;
            (Obj.magic ((Obj.magic 0)))
        end)
        end [@@warning "-20"]
    

    method getInstance_j2_Node_int : 'any1 'return. 'any1 * int -> 'return = fun (node, (level : int)) ->
        let node = Obj.repr node in
        begin
        (try
            let categoryPropertiesFactoryInterface : CategoryPropertiesFactoryInterface.categoryPropertiesFactoryInterface ref = ref (((Obj.magic (CategoryPropertiesFactory.new_categoryPropertiesFactory_1_Node ((Obj.magic node)))) :> CategoryPropertiesFactoryInterface.categoryPropertiesFactoryInterface)) in ();
            (Obj.magic ((Obj.magic (Obj.obj (java_new "StoreThemeCategory" (Obj.repr (transformInfoInterface, !categoryPropertiesFactoryInterface, level)))))))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#eNTITYFACTORYERROR)) then begin
                ignore ((Obj.magic logUtil)#put (commonStrings#eXCEPTION, (Obj.magic self), "getInstance(Node, int)", e))
            end;
            (Obj.magic ((Obj.magic 0)))
        end)
        end [@@warning "-20"]
    

    method getInstance_j3_CategoryInterface_CategoryInterface_Node : 'any1 'any2 'any3 'return. 'any1 * 'any2 * 'any3 -> 'return = fun (rootCategoryInterface, parentCategoryInterface, node) ->
        let rootCategoryInterface = Obj.repr rootCategoryInterface in
        let parentCategoryInterface = Obj.repr parentCategoryInterface in
        let node = Obj.repr node in
        begin
        (try
            let categoryPropertiesFactoryInterface : CategoryPropertiesFactoryInterface.categoryPropertiesFactoryInterface ref = ref (((Obj.magic (CategoryPropertiesFactory.new_categoryPropertiesFactory_1_Node ((Obj.magic node)))) :> CategoryPropertiesFactoryInterface.categoryPropertiesFactoryInterface)) in ();
            (Obj.magic ((Obj.magic (Obj.obj (java_new "StoreThemeCategory:4_TransformInfoInterface_CategoryInterface_CategoryInterface_CategoryPropertiesFactoryInterface" (Obj.repr (transformInfoInterface, (Obj.magic rootCategoryInterface), (Obj.magic parentCategoryInterface), !categoryPropertiesFactoryInterface)))))))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#eNTITYFACTORYERROR)) then begin
                ignore ((Obj.magic logUtil)#put (commonStrings#eXCEPTION, (Obj.magic self), "getInstance(CategoryInterface, CategoryInterface, Node, int)", e))
            end;
            (Obj.magic ((Obj.magic 0)))
        end)
        end [@@warning "-20"]
    

    method getInstance_j2_HashMap_int : 'return. java_hash_map * int -> 'return = fun ((categoryPropertiesHashMap : java_hash_map), (level : int)) ->
        begin
        (try
            let categoryPropertiesFactoryInterface : CategoryPropertiesFactoryInterface.categoryPropertiesFactoryInterface ref = ref (((Obj.magic (CategoryPropertiesFactory.new_categoryPropertiesFactory_1_HashMap (categoryPropertiesHashMap))) :> CategoryPropertiesFactoryInterface.categoryPropertiesFactoryInterface)) in ();
            (Obj.magic ((Obj.magic (Obj.obj (java_new "StoreThemeCategory" (Obj.repr (transformInfoInterface, !categoryPropertiesFactoryInterface, level)))))))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#eNTITYFACTORYERROR)) then begin
                ignore ((Obj.magic logUtil)#put (commonStrings#eXCEPTION, (Obj.magic self), "getInstance(HashMap)", e))
            end;
            (Obj.magic ((Obj.magic 0)))
        end)
        end
    

    method getInstance_j3_CategoryInterface_CategoryInterface_HashMap : 'any1 'any2 'return. 'any1 * 'any2 * java_hash_map -> 'return = fun (rootCategoryInterface, parentCategoryInterface, (categoryPropertiesHashMap : java_hash_map)) ->
        let rootCategoryInterface = Obj.repr rootCategoryInterface in
        let parentCategoryInterface = Obj.repr parentCategoryInterface in
        begin
        (try
            let categoryPropertiesFactoryInterface : CategoryPropertiesFactoryInterface.categoryPropertiesFactoryInterface ref = ref (((Obj.magic (CategoryPropertiesFactory.new_categoryPropertiesFactory_1_HashMap (categoryPropertiesHashMap))) :> CategoryPropertiesFactoryInterface.categoryPropertiesFactoryInterface)) in ();
            (Obj.magic ((Obj.magic (Obj.obj (java_new "StoreThemeCategory:4_TransformInfoInterface_CategoryInterface_CategoryInterface_CategoryPropertiesFactoryInterface" (Obj.repr (transformInfoInterface, (Obj.magic rootCategoryInterface), (Obj.magic parentCategoryInterface), !categoryPropertiesFactoryInterface)))))))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#eNTITYFACTORYERROR)) then begin
                ignore ((Obj.magic logUtil)#put (commonStrings#eXCEPTION, (Obj.magic self), "getInstance(CategoryInterface, CategoryInterface, HashMap)", e))
            end;
            (Obj.magic ((Obj.magic 0)))
        end)
        end [@@warning "-20"]

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        commonStrings <- ((CommonStrings.getInstance ()) :> CommonStrings.commonStrings);
        ();
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#cATEGORY)) then begin
            ignore ((Obj.magic logUtil)#putF (commonStrings#sTART, (Obj.magic self), "StoreCategoryFactory(TransformInfoInterface transformInfoInterface)"))
        end;
        transformInfoInterface <- transformInfoInterface_arg
      end
    method jvmBinaryClassName () = "org.allbinary.business.category.store.theme.StoreThemeCategoryFactory"
  end [@@warning "-20"]
let () = java_register_constructor "StoreThemeCategoryFactory" (fun arguments -> Obj.repr (new storeThemeCategoryFactory (Obj.obj arguments)))


