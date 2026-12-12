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
(* import org.allbinary.util.BasicArrayList *)
(* import org.allbinary.util.BasicArrayListD *)
(* import org.allbinary.business.category.Category *)
(* import org.allbinary.business.category.CategoryInterface *)
(* import org.allbinary.business.category.properties.CategoryPropertiesFactoryInterface *)
(* import org.allbinary.data.tree.dom.DomSearchHelper *)
(* import org.allbinary.logic.StdUtil *)
(* import org.allbinary.logic.visual.theme.ThemeData *)
(* import org.allbinary.logic.visual.theme.ThemeValidation *)
(* import org.allbinary.logic.visual.theme.ThemesData *)
(* import org.allbinary.logic.visual.transform.info.TransformInfoInterface *)
(* import org.w3c.dom.Node *)
(* import org.w3c.dom.NodeList *)

let jskip_storeThemeCategory : bool ref = ref false
class storeThemeCategory ((transformInfoInterface_arg : TransformInfoInterface.transformInfoInterface), (categoryPropertiesFactoryInterface : CategoryPropertiesFactoryInterface.categoryPropertiesFactoryInterface), (level : int)) =
  object (self)
    inherit Category.category (Category.jskip_category := true; Obj.magic (0)) as super
    val mutable transformInfoInterface : TransformInfoInterface.transformInfoInterface = (Obj.magic 0)
    method transformInfoInterface = transformInfoInterface
    method set_transformInfoInterface value' = transformInfoInterface <- value'
    val mutable themeVector : BasicArrayList.basicArrayList = (Obj.magic 0)
    method themeVector = themeVector
    method set_themeVector value' = themeVector <- value'
    
    
    
    
    

    method getTransformInfoInterface : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic (transformInfoInterface))
        end [@@warning "-7"]
    

    method addThemes : 'any1. 'any1 -> unit = fun (node) ->
        let node = Obj.repr node in
        begin
        let themesNode : Obj.t ref = ref ((Obj.repr (DomSearchHelper.getNode ((ThemesData.getInstance ())#nAME, ((Obj.magic node)#getChildNodes ()))))) in ();
        let nodeList : Obj.t ref = ref ((Obj.repr ((Obj.magic (!themesNode))#getChildNodes ()))) in ();
        for index = 0 to ((Obj.magic (!nodeList))#getLength ()) - 1 do
            let themeNode : Obj.t ref = ref ((Obj.repr ((Obj.magic (!nodeList))#item (index)))) in ();
            if ((((Obj.magic (!themeNode))#getNodeName ())#compareTo ((ThemeData.getInstance ())#nAME)) == 0) then begin
                ignore (themeVector#add ((Obj.obj (java_new "ThemeValidation:2_TransformInfoInterface_HashMap" (Obj.repr ((Obj.magic self), (Obj.magic !themeNode)))))))
            end
        done
        end [@@warning "-7-20"]
    

    method addTheme : 'any1. 'any1 -> unit = fun (themeValidation) ->
        let themeValidation = Obj.repr themeValidation in
        begin
        ignore (themeVector#add ((Obj.magic themeValidation)))
        end [@@warning "-7-20"]
    

    method getThemes : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic (themeVector))
        end [@@warning "-7"]
    

    method isValid () : bool =
        try
        begin
        if (not (java_boolean_value (Obj.repr (super#isValid ())))) then begin
            raise (Java_return (Obj.repr (false)))
        end;
        true
        end
        with Java_return value -> Obj.obj value [@@warning "-7"]
    

    method toHashMap () : java_hash_map =
        begin
        let categoryHashMap : java_hash_map ref = ref (((super#toHashMap ()) :> java_hash_map)) in ();
        ignore ((!categoryHashMap)#put ((ThemesData.getInstance ())#nAME, themeVector));
        (!categoryHashMap :> java_hash_map)
        end [@@warning "-7"]
    

    method toVector : 'return. unit -> 'return = fun () ->
        begin
        let categoryVector : BasicArrayList.basicArrayList ref = ref (((super#toVector ()) :> BasicArrayList.basicArrayList)) in ();
        (Obj.magic (!categoryVector))
        end [@@warning "-7"]

    initializer
      begin
        let jskip = !jskip_storeThemeCategory in jskip_storeThemeCategory := false;
        if not jskip then begin
        ignore (Category.jinit_category_2 (Obj.repr self) (Obj.magic (categoryPropertiesFactoryInterface, level))); () end;
        ();
        if not jskip then begin ();
        (* super(...) is the inherit clause *) ();
        transformInfoInterface <- transformInfoInterface_arg;
        themeVector <- ((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList)
        end
      end
    method jvmBinaryClassName () = "org.allbinary.business.category.store.theme.StoreThemeCategory"
  end
(* Java overloaded constructors: an OCaml class has one constructor *)
let jinit_storeThemeCategory_4_TransformInfoInterface_CategoryInterface_CategoryInterface_CategoryPropertiesFactoryInterface (jself : Obj.t) ((transformInfoInterface_arg : TransformInfoInterface.transformInfoInterface), (rootCategoryInterface : CategoryInterface.categoryInterface), (parentCategoryInterface : CategoryInterface.categoryInterface), (categoryPropertiesFactoryInterface : CategoryPropertiesFactoryInterface.categoryPropertiesFactoryInterface)) : unit =
  let self : storeThemeCategory = Obj.magic jself in
        (* super(...) is the inherit clause *) ();
        self#set_transformInfoInterface (transformInfoInterface_arg);
        self#set_themeVector (((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList));
  ignore self [@@warning "-26-27-32"]
let jinit_storeThemeCategory_4_TransformInfoInterface_Node_CategoryPropertiesFactoryInterface_int (jself : Obj.t) ((transformInfoInterface_arg : TransformInfoInterface.transformInfoInterface), node, (categoryPropertiesFactoryInterface : CategoryPropertiesFactoryInterface.categoryPropertiesFactoryInterface), (level : int)) : unit =
  let self : storeThemeCategory = Obj.magic jself in
        (* super(...) is the inherit clause *) ();
        self#set_transformInfoInterface (transformInfoInterface_arg);
        self#set_themeVector (((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList));
        (self#addThemes (node));
  ignore self [@@warning "-26-27-32"]
let jinit_storeThemeCategory_5 (jself : Obj.t) ((transformInfoInterface_arg : TransformInfoInterface.transformInfoInterface), node, (rootCategoryInterface : CategoryInterface.categoryInterface), (parentCategoryInterface : CategoryInterface.categoryInterface), (categoryPropertiesFactoryInterface : CategoryPropertiesFactoryInterface.categoryPropertiesFactoryInterface)) : unit =
  let self : storeThemeCategory = Obj.magic jself in
        (* super(...) is the inherit clause *) ();
        self#set_transformInfoInterface (transformInfoInterface_arg);
        self#set_themeVector (((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList));
        (self#addThemes (node));
  ignore self [@@warning "-26-27-32"]
let () = java_register_constructor "StoreThemeCategory" (fun arguments -> Obj.repr (new storeThemeCategory (Obj.obj arguments)))
let new_storeThemeCategory_5 ((transformInfoInterface_arg : TransformInfoInterface.transformInfoInterface), node, (rootCategoryInterface : CategoryInterface.categoryInterface), (parentCategoryInterface : CategoryInterface.categoryInterface), (categoryPropertiesFactoryInterface : CategoryPropertiesFactoryInterface.categoryPropertiesFactoryInterface)) =
  jskip_storeThemeCategory := true;
  let self = new storeThemeCategory ((Obj.magic transformInfoInterface_arg), (Obj.magic categoryPropertiesFactoryInterface), (Obj.magic 0)) in
        (* super(...) is the inherit clause *) ();
        self#set_transformInfoInterface (transformInfoInterface_arg);
        self#set_themeVector (((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList));
        (self#addThemes (node));
  self [@@warning "-26-27"]
let () = java_register_constructor "StoreThemeCategory:5" (fun arguments -> Obj.repr (new_storeThemeCategory_5 (Obj.obj arguments)))
let new_storeThemeCategory_4_TransformInfoInterface_CategoryInterface_CategoryInterface_CategoryPropertiesFactoryInterface jarguments =
  jskip_storeThemeCategory := true;
  let self = new storeThemeCategory ((Obj.magic 0), (Obj.magic 0), (Obj.magic 0)) in
  jinit_storeThemeCategory_4_TransformInfoInterface_CategoryInterface_CategoryInterface_CategoryPropertiesFactoryInterface (Obj.repr self) jarguments;
  self
let () = java_register_constructor "StoreThemeCategory:4_TransformInfoInterface_CategoryInterface_CategoryInterface_CategoryPropertiesFactoryInterface" (fun arguments -> Obj.repr (new_storeThemeCategory_4_TransformInfoInterface_CategoryInterface_CategoryInterface_CategoryPropertiesFactoryInterface (Obj.obj arguments)))
let new_storeThemeCategory_4_TransformInfoInterface_Node_CategoryPropertiesFactoryInterface_int jarguments =
  jskip_storeThemeCategory := true;
  let self = new storeThemeCategory ((Obj.magic 0), (Obj.magic 0), (Obj.magic 0)) in
  jinit_storeThemeCategory_4_TransformInfoInterface_Node_CategoryPropertiesFactoryInterface_int (Obj.repr self) jarguments;
  self
let () = java_register_constructor "StoreThemeCategory:4_TransformInfoInterface_Node_CategoryPropertiesFactoryInterface_int" (fun arguments -> Obj.repr (new_storeThemeCategory_4_TransformInfoInterface_Node_CategoryPropertiesFactoryInterface_int (Obj.obj arguments)))


