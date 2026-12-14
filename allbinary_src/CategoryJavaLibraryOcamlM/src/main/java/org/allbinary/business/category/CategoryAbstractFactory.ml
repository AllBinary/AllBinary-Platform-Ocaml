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
(* package org.allbinary.business.category *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.util.HashMap *)
(* import org.allbinary.business.category.properties.CategoryPropertiesFactory *)
(* import org.allbinary.business.category.properties.CategoryPropertiesFactoryInterface *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.io.path.AbPath *)
(* import org.allbinary.string.CommonStrings *)
(* import org.w3c.dom.Node *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

class categoryAbstractFactory () =
  object (self)
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable commonStrings : CommonStrings.commonStrings = (Obj.magic 0)
    method commonStrings = commonStrings
    method set_commonStrings value' = commonStrings <- value'
    
    

    method getRootInstance : 'return. unit -> 'return = fun () ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end

    method getRootInstance_j0 : 'return. unit -> 'return = fun () ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method getRootInstance_j1 : 'any1 'return. 'any1 -> 'return = fun (_categoryAbPath) ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end [@@warning "-20"]
    

    method getRootInstanceFromNode : 'any1 'return. 'any1 -> 'return = fun (_node) ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end [@@warning "-20"]
    

    method getInstance : 'return. string -> 'return = fun ((categoryName : string)) ->
        begin
        (try
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#cATEGORY)) then begin
                ignore ((Obj.magic logUtil)#putF (commonStrings#sTART, (Obj.magic self), "getInstance(String)"))
            end;
            let categoryPropertiesFactoryInterface : CategoryPropertiesFactoryInterface.categoryPropertiesFactoryInterface ref = ref (((Obj.magic (CategoryPropertiesFactory.new_categoryPropertiesFactory_1_String (categoryName))) :> CategoryPropertiesFactoryInterface.categoryPropertiesFactoryInterface)) in ();
            (Obj.magic ((Obj.magic (new Category.category (!categoryPropertiesFactoryInterface)))))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#eNTITYFACTORYERROR)) then begin
                ignore ((Obj.magic logUtil)#put (commonStrings#eXCEPTION, (Obj.magic self), "getInstance(String, int)", e))
            end;
            (Obj.magic ((Obj.magic 0)))
        end)
        end

    method getInstance_j1 : 'return. string -> 'return = fun ((categoryName : string)) ->
        begin
        (try
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#cATEGORY)) then begin
                ignore ((Obj.magic logUtil)#putF (commonStrings#sTART, (Obj.magic self), "getInstance(String)"))
            end;
            let categoryPropertiesFactoryInterface : CategoryPropertiesFactoryInterface.categoryPropertiesFactoryInterface ref = ref (((Obj.magic (CategoryPropertiesFactory.new_categoryPropertiesFactory_1_String (categoryName))) :> CategoryPropertiesFactoryInterface.categoryPropertiesFactoryInterface)) in ();
            (Obj.magic ((Obj.magic (new Category.category (!categoryPropertiesFactoryInterface)))))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#eNTITYFACTORYERROR)) then begin
                ignore ((Obj.magic logUtil)#put (commonStrings#eXCEPTION, (Obj.magic self), "getInstance(String, int)", e))
            end;
            (Obj.magic ((Obj.magic 0)))
        end)
        end

    method getInstance_j1_String : 'return. string -> 'return = fun ((categoryName : string)) ->
        begin
        (try
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#cATEGORY)) then begin
                ignore ((Obj.magic logUtil)#putF (commonStrings#sTART, (Obj.magic self), "getInstance(String)"))
            end;
            let categoryPropertiesFactoryInterface : CategoryPropertiesFactoryInterface.categoryPropertiesFactoryInterface ref = ref (((Obj.magic (CategoryPropertiesFactory.new_categoryPropertiesFactory_1_String (categoryName))) :> CategoryPropertiesFactoryInterface.categoryPropertiesFactoryInterface)) in ();
            (Obj.magic ((Obj.magic (new Category.category (!categoryPropertiesFactoryInterface)))))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#eNTITYFACTORYERROR)) then begin
                ignore ((Obj.magic logUtil)#put (commonStrings#eXCEPTION, (Obj.magic self), "getInstance(String, int)", e))
            end;
            (Obj.magic ((Obj.magic 0)))
        end)
        end
    

    method getInstance_j3 : 'any1 'any2 'return. 'any1 * 'any2 * string -> 'return = fun (rootCategoryInterface, parentCategoryInterface, (categoryName : string)) ->
        let rootCategoryInterface = Obj.repr rootCategoryInterface in
        let parentCategoryInterface = Obj.repr parentCategoryInterface in
        begin
        (try
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#cATEGORY)) then begin
                ignore ((Obj.magic logUtil)#putF (commonStrings#sTART, (Obj.magic self), "getInstance(CategoryInterface, CategoryInterface, String)"))
            end;
            let categoryPropertiesFactoryInterface : CategoryPropertiesFactoryInterface.categoryPropertiesFactoryInterface ref = ref (((Obj.magic (CategoryPropertiesFactory.new_categoryPropertiesFactory_1_String (categoryName))) :> CategoryPropertiesFactoryInterface.categoryPropertiesFactoryInterface)) in ();
            (Obj.magic ((Obj.magic (Category.new_category_3 ((Obj.magic rootCategoryInterface), (Obj.magic parentCategoryInterface), !categoryPropertiesFactoryInterface)))))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#eNTITYFACTORYERROR)) then begin
                ignore ((Obj.magic logUtil)#put (commonStrings#eXCEPTION, (Obj.magic self), "getInstance(CategoryInterface, CategoryInterface , String, int)", e))
            end;
            (Obj.magic ((Obj.magic 0)))
        end)
        end [@@warning "-20"]

    method getInstance_j3_CategoryInterface_CategoryInterface_String : 'any1 'any2 'return. 'any1 * 'any2 * string -> 'return = fun (rootCategoryInterface, parentCategoryInterface, (categoryName : string)) ->
        let rootCategoryInterface = Obj.repr rootCategoryInterface in
        let parentCategoryInterface = Obj.repr parentCategoryInterface in
        begin
        (try
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#cATEGORY)) then begin
                ignore ((Obj.magic logUtil)#putF (commonStrings#sTART, (Obj.magic self), "getInstance(CategoryInterface, CategoryInterface, String)"))
            end;
            let categoryPropertiesFactoryInterface : CategoryPropertiesFactoryInterface.categoryPropertiesFactoryInterface ref = ref (((Obj.magic (CategoryPropertiesFactory.new_categoryPropertiesFactory_1_String (categoryName))) :> CategoryPropertiesFactoryInterface.categoryPropertiesFactoryInterface)) in ();
            (Obj.magic ((Obj.magic (Category.new_category_3 ((Obj.magic rootCategoryInterface), (Obj.magic parentCategoryInterface), !categoryPropertiesFactoryInterface)))))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#eNTITYFACTORYERROR)) then begin
                ignore ((Obj.magic logUtil)#put (commonStrings#eXCEPTION, (Obj.magic self), "getInstance(CategoryInterface, CategoryInterface , String, int)", e))
            end;
            (Obj.magic ((Obj.magic 0)))
        end)
        end [@@warning "-20"]
    

    method getInstance_j1_Node : 'any1 'return. 'any1 -> 'return = fun (node) ->
        let node = Obj.repr node in
        begin
        (try
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#cATEGORY)) then begin
                ignore ((Obj.magic logUtil)#putF (commonStrings#sTART, (Obj.magic self), "getInstance(Node)"))
            end;
            let categoryPropertiesFactoryInterface : CategoryPropertiesFactoryInterface.categoryPropertiesFactoryInterface ref = ref (((Obj.magic (CategoryPropertiesFactory.new_categoryPropertiesFactory_1_Node ((Obj.magic node)))) :> CategoryPropertiesFactoryInterface.categoryPropertiesFactoryInterface)) in ();
            (Obj.magic ((Obj.magic (new Category.category (!categoryPropertiesFactoryInterface)))))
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
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#cATEGORY)) then begin
                ignore ((Obj.magic logUtil)#putF (commonStrings#sTART, (Obj.magic self), "getInstance(CategoryInterface, CategoryInterface, Node)"))
            end;
            let categoryPropertiesFactoryInterface : CategoryPropertiesFactoryInterface.categoryPropertiesFactoryInterface ref = ref (((Obj.magic (CategoryPropertiesFactory.new_categoryPropertiesFactory_1_Node ((Obj.magic node)))) :> CategoryPropertiesFactoryInterface.categoryPropertiesFactoryInterface)) in ();
            (Obj.magic ((Obj.magic (Category.new_category_3 ((Obj.magic rootCategoryInterface), (Obj.magic parentCategoryInterface), !categoryPropertiesFactoryInterface)))))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#eNTITYFACTORYERROR)) then begin
                ignore ((Obj.magic logUtil)#put (commonStrings#eXCEPTION, (Obj.magic self), "getInstance(CategoryInterface, CategoryInterface, Node, int)", e))
            end;
            (Obj.magic ((Obj.magic 0)))
        end)
        end [@@warning "-20"]
    

    method getInstance_j3_CategoryInterface_CategoryInterface_HashMap : 'any1 'any2 'return. 'any1 * 'any2 * java_hash_map -> 'return = fun (rootCategoryInterface, parentCategoryInterface, (categoryPropertiesHashMap : java_hash_map)) ->
        let rootCategoryInterface = Obj.repr rootCategoryInterface in
        let parentCategoryInterface = Obj.repr parentCategoryInterface in
        begin
        (try
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#cATEGORY)) then begin
                ignore ((Obj.magic logUtil)#putF (commonStrings#sTART, (Obj.magic self), "getInstance(CategoryInterface, CategoryInterface, HashMap)"))
            end;
            let categoryPropertiesFactoryInterface : CategoryPropertiesFactoryInterface.categoryPropertiesFactoryInterface ref = ref (((Obj.magic (CategoryPropertiesFactory.new_categoryPropertiesFactory_1_HashMap (categoryPropertiesHashMap))) :> CategoryPropertiesFactoryInterface.categoryPropertiesFactoryInterface)) in ();
            (Obj.magic ((Obj.magic (Category.new_category_3 ((Obj.magic rootCategoryInterface), (Obj.magic parentCategoryInterface), !categoryPropertiesFactoryInterface)))))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#cATEGORYERROR)) then begin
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
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.business.category.CategoryAbstractFactory"
  end [@@warning "-20"]
let () = java_register_constructor "CategoryAbstractFactory" (fun arguments -> Obj.repr (new categoryAbstractFactory (Obj.obj arguments)))


