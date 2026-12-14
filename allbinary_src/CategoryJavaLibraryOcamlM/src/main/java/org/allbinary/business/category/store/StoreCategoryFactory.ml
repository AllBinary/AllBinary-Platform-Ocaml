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
(* package org.allbinary.business.category.store *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.business.category.Category *)
(* import org.allbinary.business.category.CategoryAbstractFactory *)
(* import org.allbinary.business.category.CategoryFactoryInterface *)
(* import org.allbinary.business.category.CategoryInterface *)
(* import org.allbinary.business.category.CategoryUtil *)
(* import org.allbinary.business.category.properties.CategoryPropertiesFactoryInterface *)
(* import org.allbinary.business.category.properties.root.store.RootStoreCategoryPropertiesFactory *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.io.path.AbPath *)
(* import org.allbinary.logic.string.StringUtil *)
(* import org.allbinary.logic.visual.transform.info.TransformInfoInterface *)
(* import org.w3c.dom.Node *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

class storeCategoryFactory ((transformInfoInterface_arg : TransformInfoInterface.transformInfoInterface)) =
  object (self)
    inherit CategoryAbstractFactory.categoryAbstractFactory ()
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable transformInfoInterface : TransformInfoInterface.transformInfoInterface = (Obj.magic 0)
    method transformInfoInterface = transformInfoInterface
    method set_transformInfoInterface value' = transformInfoInterface <- value'
    
    

    method getRootInstance : 'return. unit -> 'return = fun () ->
        begin
        (try
            let categoryPropertiesFactoryInterface : CategoryPropertiesFactoryInterface.categoryPropertiesFactoryInterface ref = ref (((Obj.magic (new RootStoreCategoryPropertiesFactory.rootStoreCategoryPropertiesFactory (transformInfoInterface))) :> CategoryPropertiesFactoryInterface.categoryPropertiesFactoryInterface)) in ();
            (Obj.magic ((Obj.magic (new Category.category (!categoryPropertiesFactoryInterface)))))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#eNTITYFACTORYERROR)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#eXCEPTION, (Obj.magic self), "getInstance(String, int)", e))
            end;
            (Obj.magic ((Obj.magic 0)))
        end)
        end [@@warning "-7"]

    method getRootInstance_j0 : 'return. unit -> 'return = fun () ->
        begin
        (try
            let categoryPropertiesFactoryInterface : CategoryPropertiesFactoryInterface.categoryPropertiesFactoryInterface ref = ref (((Obj.magic (new RootStoreCategoryPropertiesFactory.rootStoreCategoryPropertiesFactory (transformInfoInterface))) :> CategoryPropertiesFactoryInterface.categoryPropertiesFactoryInterface)) in ();
            (Obj.magic ((Obj.magic (new Category.category (!categoryPropertiesFactoryInterface)))))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#eNTITYFACTORYERROR)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#eXCEPTION, (Obj.magic self), "getInstance(String, int)", e))
            end;
            (Obj.magic ((Obj.magic 0)))
        end)
        end [@@warning "-7"]
    

    method getRootInstance_j1 : 'any1 'return. 'any1 -> 'return = fun (categoryPath) ->
        let categoryPath = Obj.repr categoryPath in
        begin
        (try
            let level : int ref = ref ((CategoryUtil.getPathLevel ((Obj.magic categoryPath)))) in ();
            let categoryPropertiesFactoryInterface : CategoryPropertiesFactoryInterface.categoryPropertiesFactoryInterface ref = ref (((Obj.magic (RootStoreCategoryPropertiesFactory.new_rootStoreCategoryPropertiesFactory_2_TransformInfoInterface_AbPath (Obj.magic (transformInfoInterface, (Obj.magic categoryPath))))) :> CategoryPropertiesFactoryInterface.categoryPropertiesFactoryInterface)) in ();
            (Obj.magic ((Obj.magic (Category.new_category_2 (!categoryPropertiesFactoryInterface, !level)))))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#eNTITYFACTORYERROR)) then begin
                ignore ((Obj.magic logUtil)#put ((Obj.magic commonStrings)#eXCEPTION, (Obj.magic self), "getInstance(String, int)", e))
            end;
            (Obj.magic ((Obj.magic 0)))
        end)
        end [@@warning "-7-20"]
    

    method getRootInstanceFromNode : 'any1 'return. 'any1 -> 'return = fun (node) ->
        let node = Obj.repr node in
        begin
        (try
            let categoryPropertiesFactoryInterface : CategoryPropertiesFactoryInterface.categoryPropertiesFactoryInterface ref = ref (((Obj.magic (RootStoreCategoryPropertiesFactory.new_rootStoreCategoryPropertiesFactory_2_TransformInfoInterface_Node (Obj.magic (transformInfoInterface, (Obj.magic node))))) :> CategoryPropertiesFactoryInterface.categoryPropertiesFactoryInterface)) in ();
            let categoryPath : AbPath.abPath ref = ref (((new AbPath.abPath ((CategoryUtil.getNameFromNode ((Obj.magic node))), (StringUtil.getInstance ())#eMPTY_STRING)) :> AbPath.abPath)) in ();
            let level : int ref = ref ((CategoryUtil.getPathLevel (!categoryPath))) in ();
            (Obj.magic ((Obj.magic (Category.new_category_2 (!categoryPropertiesFactoryInterface, !level)))))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#eNTITYFACTORYERROR)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#eXCEPTION, (Obj.magic self), "getInstance(String, int)", e))
            end;
            (Obj.magic ((Obj.magic 0)))
        end)
        end [@@warning "-7-20"]

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        ();
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#cATEGORY)) then begin
            ignore ((Obj.magic logUtil)#putF ((self#commonStrings)#sTART, (Obj.magic self), "StoreCategoryFactory(TransformInfoInterface transformInfoInterface)"))
        end;
        transformInfoInterface <- transformInfoInterface_arg
      end
    method jvmBinaryClassName () = "org.allbinary.business.category.store.StoreCategoryFactory"
  end [@@warning "-20"]
let () = java_register_constructor "StoreCategoryFactory" (fun arguments -> Obj.repr (new storeCategoryFactory (Obj.obj arguments)))


