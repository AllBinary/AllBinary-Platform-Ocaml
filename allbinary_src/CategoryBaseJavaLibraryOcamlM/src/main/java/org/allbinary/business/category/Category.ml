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
(* import org.allbinary.util.BasicArrayList *)
(* import org.allbinary.util.BasicArrayListD *)
(* import org.allbinary.business.category.hierarchy.CategoryHierarchy *)
(* import org.allbinary.business.category.hierarchy.CategoryHierarchyInterface *)
(* import org.allbinary.business.category.properties.CategoryPropertiesFactoryInterface *)
(* import org.allbinary.business.category.properties.CategoryPropertiesInterface *)
(* import org.allbinary.business.category.properties.root.RootCategoryPropertiesInterface *)
(* import org.allbinary.logic.StdUtil *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.io.path.AbPath *)
(* import org.allbinary.logic.string.StringMaker *)
(* import org.allbinary.logic.string.StringUtil *)
(* import org.allbinary.string.CommonStrings *)
(* import org.w3c.dom.Document *)
(* import org.w3c.dom.Node *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

let nOT_ROOT : string = "This is not the root so it has no file path."
let get_nOT_ROOT () = nOT_ROOT
let () = java_register_static "Category.get_nOT_ROOT" (fun _ -> Obj.repr (get_nOT_ROOT ()))
let jskip_category : bool ref = ref false
class category ((categoryPropertiesFactoryInterface : CategoryPropertiesFactoryInterface.categoryPropertiesFactoryInterface)) =
  object (self)
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable commonStrings : CommonStrings.commonStrings = (Obj.magic 0)
    method commonStrings = commonStrings
    method set_commonStrings value' = commonStrings <- value'
    val mutable categoryHierarchyInterface : CategoryHierarchyInterface.categoryHierarchyInterface = (Obj.magic 0)
    method categoryHierarchyInterface = categoryHierarchyInterface
    method set_categoryHierarchyInterface value' = categoryHierarchyInterface <- value'
    val mutable categoryPropertiesInterface : CategoryPropertiesInterface.categoryPropertiesInterface = (Obj.magic 0)
    method categoryPropertiesInterface = categoryPropertiesInterface
    method set_categoryPropertiesInterface value' = categoryPropertiesInterface <- value'
    val mutable childCategoryVector : BasicArrayList.basicArrayList = (Obj.magic 0)
    method childCategoryVector = childCategoryVector
    method set_childCategoryVector value' = childCategoryVector <- value'
    val mutable typeVector : BasicArrayList.basicArrayList = (Obj.magic 0)
    method typeVector = typeVector
    method set_typeVector value' = typeVector <- value'
    val mutable pROPERTIES : int = (Obj.magic 0)
    method pROPERTIES = pROPERTIES
    method set_pROPERTIES value' = pROPERTIES <- value'
    val mutable cATEGORY : int = (Obj.magic 0)
    method cATEGORY = cATEGORY
    method set_cATEGORY value' = cATEGORY <- value'
    
    
    
    

    method getKey () : Obj.t =
        begin
        (Obj.repr ((categoryPropertiesInterface#getKey ())))
        end
    

    method getRootFilePath : 'return. unit -> 'return = fun () ->
        begin
        let rootAbPath : AbPath.abPath ref = ref (((new AbPath.abPath (nOT_ROOT, (StringUtil.getInstance ())#eMPTY_STRING)) :> AbPath.abPath)) in ();
        let categoryInterface : CategoryInterface.categoryInterface ref = ref (((categoryHierarchyInterface#getRoot ()) :> CategoryInterface.categoryInterface)) in ();
        if (((!categoryInterface)#getProperties ())#isRoot ()) then begin
            let rootCategoryPropertiesInterface : RootCategoryPropertiesInterface.rootCategoryPropertiesInterface ref = ref (((Obj.magic ((!categoryInterface)#getProperties ())) :> RootCategoryPropertiesInterface.rootCategoryPropertiesInterface)) in ();
            rootAbPath := ((!rootCategoryPropertiesInterface)#getRootFilePath ())
        end;
        (Obj.magic (!rootAbPath))
        end
    

    method getFilePath : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((new AbPath.abPath (((java_string_of (Obj.repr (self#getRootFilePath ()))) ^ (java_string_of (Obj.repr ((self#getProperties ())#getPath ((self#getHierarchy ())))))), ((self#getProperties ())#getFileName ())))))
        end
    

    method getWebAppPath : 'return. unit -> 'return = fun () ->
        begin
        let categoryInterface : CategoryInterface.categoryInterface ref = ref (((categoryHierarchyInterface#getRoot ()) :> CategoryInterface.categoryInterface)) in ();
        (Obj.magic ((((!categoryInterface)#getProperties ())#getWebAppPath ())))
        end
    

    method getPath : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((categoryPropertiesInterface#getPath (categoryHierarchyInterface))))
        end
    

    method addChildProperty : 'any1. 'any1 -> bool = fun (categoryPropertiesInterface_arg) ->
        let categoryPropertiesInterface_arg = Obj.repr categoryPropertiesInterface_arg in
        begin
        ignore (typeVector#add (pROPERTIES));
        (childCategoryVector#add ((Obj.magic categoryPropertiesInterface_arg)))
        end [@@warning "-20"]
    

    method addChild : 'any1. 'any1 -> bool = fun (categoryInterface) ->
        let categoryInterface = Obj.repr categoryInterface in
        begin
        ignore (self#removeDuplicateChild ((Obj.magic categoryInterface)));
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#cATEGORY)) then begin
            ignore ((Obj.magic logUtil)#putF ("adding", (Obj.magic self), "addChild"))
        end;
        let childCategoryHierarchyInterface : CategoryHierarchyInterface.categoryHierarchyInterface ref = ref ((((Obj.magic categoryInterface)#getHierarchy ()) :> CategoryHierarchyInterface.categoryHierarchyInterface)) in ();
        ignore ((!childCategoryHierarchyInterface)#setParent ((Obj.magic self)));
        ignore ((!childCategoryHierarchyInterface)#setRoot (((self#getHierarchy ())#getRoot ())));
        ignore ((Obj.magic categoryInterface)#setHierarchy (!childCategoryHierarchyInterface));
        ignore (typeVector#add (cATEGORY));
        (childCategoryVector#add ((Obj.magic categoryInterface)))
        end [@@warning "-20"]
    

    method getChildNodes : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic (childCategoryVector))
        end
    

    method removeChild : 'any1. 'any1 -> bool = fun (categoryInterface) ->
        let categoryInterface = Obj.repr categoryInterface in
        begin
        let removalVector : BasicArrayList.basicArrayList ref = ref (((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList)) in ();
        let bool_return : bool ref = ref (false) in ();
        let size : int ref = ref ((childCategoryVector#size ())) in ();
        for index = 0 to !size - 1 do
            if ((Obj.repr cATEGORY) == (Obj.repr (typeVector#get (index)))) then begin
                let anyType : Obj.t ref = ref ((Obj.repr (childCategoryVector#get (index)))) in ();
                let currentCategoryInterface : CategoryInterface.categoryInterface ref = ref (((Obj.magic !anyType) :> CategoryInterface.categoryInterface)) in ();
                if ((String.compare (((!currentCategoryInterface)#getProperties ())#getValue ()) ((((Obj.magic categoryInterface)#getProperties ())#getValue ()))) == 0) then begin
                    ignore ((!removalVector)#add (!currentCategoryInterface));
                    bool_return := true
                end
            end
        done;
        (self#removal (!removalVector));
        !bool_return
        end [@@warning "-20"]
    

    method removal : 'any1. 'any1 -> unit = fun (removalVector) ->
        let removalVector = Obj.repr removalVector in
        begin
        let removalSize : int ref = ref (((Obj.magic removalVector)#size ())) in ();
        for index = 0 to !removalSize - 1 do
            let anyType : Obj.t ref = ref ((Obj.repr ((Obj.magic removalVector)#get (index)))) in ();
            let objectIndex : int ref = ref ((childCategoryVector#indexOf (!anyType))) in ();
            ignore (typeVector#remove (!objectIndex));
            ignore (childCategoryVector#remove (!objectIndex))
        done
        end [@@warning "-20"]
    

    method removeDuplicateChild : 'any1. 'any1 -> bool = fun (categoryInterface) ->
        let categoryInterface = Obj.repr categoryInterface in
        begin
        let removalVector : BasicArrayList.basicArrayList ref = ref (((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList)) in ();
        let bool_return : bool ref = ref (false) in ();
        let size : int ref = ref ((childCategoryVector#size ())) in ();
        (try for index = 0 to !size - 1 do
            let anyType : Obj.t ref = ref ((Obj.repr (childCategoryVector#get (index)))) in ();
            if ((Obj.repr pROPERTIES) == (Obj.repr (typeVector#get (index)))) then begin
                let categoryPropertiesInterface_arg : CategoryPropertiesInterface.categoryPropertiesInterface ref = ref (((Obj.magic !anyType) :> CategoryPropertiesInterface.categoryPropertiesInterface)) in ();
                if ((String.compare (((Obj.magic categoryInterface)#getProperties ())#getValue ()) (((!categoryPropertiesInterface_arg)#getValue ()))) == 0) then begin
                    ignore ((!removalVector)#add (!categoryPropertiesInterface_arg));
                    bool_return := true;
                    raise Java_break
                end
            end else if ((Obj.repr cATEGORY) == (Obj.repr (typeVector#get (index)))) then begin
                let existingCategoryInterface : CategoryInterface.categoryInterface ref = ref (((Obj.magic !anyType) :> CategoryInterface.categoryInterface)) in ();
                let categoryPropertiesInterface_arg : CategoryPropertiesInterface.categoryPropertiesInterface ref = ref ((((!existingCategoryInterface)#getProperties ()) :> CategoryPropertiesInterface.categoryPropertiesInterface)) in ();
                if ((String.compare (((Obj.magic categoryInterface)#getProperties ())#getValue ()) (((!categoryPropertiesInterface_arg)#getValue ()))) == 0) then begin
                    ignore ((!removalVector)#add (!existingCategoryInterface));
                    bool_return := true;
                    raise Java_break
                end
            end
        done with Java_break -> ());
        (self#removal (!removalVector));
        !bool_return
        end [@@warning "-20"]
    

    method isLeaf () : bool =
        try
        begin
        if ((Obj.repr (childCategoryVector)) == (Obj.repr ((Obj.magic 0)))) then begin
            raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr ("Category Error")))
        end;
        if ((childCategoryVector#size ()) = 0) then begin
            raise (Java_return (Obj.repr (true)))
        end else begin
            raise (Java_return (Obj.repr (false)))
        end
        end
        with Java_return value -> Obj.obj value
    

    method getProperties : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic (categoryPropertiesInterface))
        end
    

    method setProperties : 'any1. 'any1 -> unit = fun (categoryPropertiesInterface_arg) ->
        let categoryPropertiesInterface_arg = Obj.repr categoryPropertiesInterface_arg in
        begin
        categoryPropertiesInterface <- (Obj.magic categoryPropertiesInterface_arg)
        end [@@warning "-20"]
    

    method getHierarchy : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic (categoryHierarchyInterface))
        end
    

    method setHierarchy : 'any1. 'any1 -> unit = fun (categoryHierarchyInterface_arg) ->
        let categoryHierarchyInterface_arg = Obj.repr categoryHierarchyInterface_arg in
        begin
        categoryHierarchyInterface <- (Obj.magic categoryHierarchyInterface_arg)
        end [@@warning "-20"]
    

    method isValid () : bool =
        try
        begin
        if (not (java_boolean_value (Obj.repr (categoryPropertiesInterface#isValid ())))) then begin
            raise (Java_return (Obj.repr (false)))
        end;
        let size : int ref = ref ((childCategoryVector#size ())) in ();
        for index = 0 to !size - 1 do
            let anyType : Obj.t ref = ref ((Obj.repr (childCategoryVector#get (index)))) in ();
            if ((Obj.repr pROPERTIES) == (Obj.repr (typeVector#get (index)))) then begin
                let categoryPropertiesInterface_arg : CategoryPropertiesInterface.categoryPropertiesInterface ref = ref (((Obj.magic !anyType) :> CategoryPropertiesInterface.categoryPropertiesInterface)) in ();
                if (not (java_boolean_value (Obj.repr ((!categoryPropertiesInterface_arg)#isValid ())))) then begin
                    raise (Java_return (Obj.repr (false)))
                end
            end else if ((Obj.repr cATEGORY) == (Obj.repr (typeVector#get (index)))) then begin
                let categoryInterface : CategoryInterface.categoryInterface ref = ref (((Obj.magic !anyType) :> CategoryInterface.categoryInterface)) in ();
                if (not (java_boolean_value (Obj.repr ((!categoryInterface)#isValid ())))) then begin
                    raise (Java_return (Obj.repr (false)))
                end
            end
        done;
        true
        end
        with Java_return value -> Obj.obj value
    

    method toValidationInfoDoc : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic 0)))
        end
    

    method toValidationInfoNode : 'any1 'return. 'any1 -> 'return = fun (_document) ->
        begin
        (Obj.magic ((Obj.magic 0)))
        end [@@warning "-20"]
    

    method validationInfo () : string =
        begin
        (Obj.magic 0)
        end
    

    method toHashMap () : java_hash_map =
        begin
        let categoryHashMap : java_hash_map ref = ref (((categoryPropertiesInterface#toHashMap ()) :> java_hash_map)) in ();
        (!categoryHashMap :> java_hash_map)
        end
    

    method toVector : 'return. unit -> 'return = fun () ->
        begin
        let categoryVector : BasicArrayList.basicArrayList ref = ref (((categoryPropertiesInterface#toVector ()) :> BasicArrayList.basicArrayList)) in ();
        ignore ((!categoryVector)#add (childCategoryVector));
        (Obj.magic (!categoryVector))
        end
    

    method log () : unit =
        begin
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#cATEGORY)) then begin
            let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
            ignore ((!stringBuffer)#append ("Category Name: "));
            ignore ((!stringBuffer)#append ((categoryPropertiesInterface#getValue ())));
            ignore ((!stringBuffer)#append ("\nPath = "));
            ignore ((!stringBuffer)#append ((java_string_of (Obj.repr (self#getPath ())))));
            ignore ((!stringBuffer)#append ("\nFile Path: "));
            ignore ((!stringBuffer)#append ((java_string_of (Obj.repr (self#getFilePath ())))));
            ignore ((Obj.magic logUtil)#putF ((java_string_of (Obj.repr (!stringBuffer))), (Obj.magic self), "log()"))
        end
        end

    initializer
      begin
        let jskip = !jskip_category in jskip_category := false;
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        commonStrings <- ((CommonStrings.getInstance ()) :> CommonStrings.commonStrings);
        childCategoryVector <- ((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList);
        typeVector <- ((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList);
        pROPERTIES <- 1;
        cATEGORY <- 0;
        ();
        if not jskip then begin ();
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#cATEGORY)) then begin
            ignore ((Obj.magic logUtil)#putF (commonStrings#cONSTRUCTOR, (Obj.magic self), "Category(CategoryPropertiesFactoryInterface)"))
        end;
        categoryPropertiesInterface <- ((Obj.magic categoryPropertiesFactoryInterface)#getInstance ());
        categoryHierarchyInterface <- (Obj.magic (new CategoryHierarchy.categoryHierarchy ((Obj.magic self), (Obj.magic self))));
        (self#log ())
        end
      end
    method jvmBinaryClassName () = "org.allbinary.business.category.Category"
  end [@@warning "-20"]
(* Java overloaded constructors: an OCaml class has one constructor *)
let jinit_category_2 (jself : Obj.t) ((categoryPropertiesFactoryInterface : CategoryPropertiesFactoryInterface.categoryPropertiesFactoryInterface), (level : int)) : unit =
  let self : category = Obj.magic jself in
        self#set_categoryPropertiesInterface (((Obj.magic categoryPropertiesFactoryInterface)#getInstance ()));
        self#set_categoryHierarchyInterface ((Obj.magic (CategoryHierarchy.new_categoryHierarchy_3_CategoryInterface_CategoryInterface_int (Obj.magic ((Obj.magic self), (Obj.magic self), level)))));
        (self#log ());
  ignore self [@@warning "-26-27-32"]
let jinit_category_3 (jself : Obj.t) ((rootCategoryInterface : CategoryInterface.categoryInterface), (parentCategoryInterface : CategoryInterface.categoryInterface), (categoryPropertiesFactoryInterface : CategoryPropertiesFactoryInterface.categoryPropertiesFactoryInterface)) : unit =
  let self : category = Obj.magic jself in
        self#set_categoryPropertiesInterface ((Obj.magic ((Obj.magic categoryPropertiesFactoryInterface)#getInstance ())));
        self#set_categoryHierarchyInterface ((Obj.magic (new CategoryHierarchy.categoryHierarchy (rootCategoryInterface, parentCategoryInterface))));
        (self#log ());
  ignore self [@@warning "-26-27-32"]
let () = java_register_constructor "Category" (fun arguments -> Obj.repr (new category (Obj.obj arguments)))
let new_category_2 ((categoryPropertiesFactoryInterface : CategoryPropertiesFactoryInterface.categoryPropertiesFactoryInterface), (level : int)) =
  jskip_category := true;
  let self = new category ((Obj.magic categoryPropertiesFactoryInterface)) in
        self#set_categoryPropertiesInterface (((Obj.magic categoryPropertiesFactoryInterface)#getInstance ()));
        self#set_categoryHierarchyInterface ((Obj.magic (CategoryHierarchy.new_categoryHierarchy_3_CategoryInterface_CategoryInterface_int (Obj.magic ((Obj.magic self), (Obj.magic self), level)))));
        (self#log ());
  self [@@warning "-26-27"]
let () = java_register_constructor "Category:2" (fun arguments -> Obj.repr (new_category_2 (Obj.obj arguments)))
let new_category_3 ((rootCategoryInterface : CategoryInterface.categoryInterface), (parentCategoryInterface : CategoryInterface.categoryInterface), (categoryPropertiesFactoryInterface : CategoryPropertiesFactoryInterface.categoryPropertiesFactoryInterface)) =
  jskip_category := true;
  let self = new category ((Obj.magic categoryPropertiesFactoryInterface)) in
        self#set_categoryPropertiesInterface ((Obj.magic ((Obj.magic categoryPropertiesFactoryInterface)#getInstance ())));
        self#set_categoryHierarchyInterface ((Obj.magic (new CategoryHierarchy.categoryHierarchy (rootCategoryInterface, parentCategoryInterface))));
        (self#log ());
  self [@@warning "-26-27"]
let () = java_register_constructor "Category:3" (fun arguments -> Obj.repr (new_category_3 (Obj.obj arguments)))


