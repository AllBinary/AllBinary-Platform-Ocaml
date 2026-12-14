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
(* package org.allbinary.business.category.properties.root.store *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.util.HashMap *)
(* import org.allbinary.business.category.properties.CategoryPropertiesFactoryInterface *)
(* import org.allbinary.business.category.properties.CategoryPropertiesInterface *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.io.path.AbPath *)
(* import org.allbinary.logic.visual.transform.info.TransformInfoInterface *)
(* import org.allbinary.string.CommonStrings *)
(* import org.w3c.dom.Node *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

let jskip_rootStoreCategoryPropertiesFactory : bool ref = ref false
class rootStoreCategoryPropertiesFactory ((transformInfoInterface : TransformInfoInterface.transformInfoInterface)) =
  object (self)
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable categoryPropertiesInterface : CategoryPropertiesInterface.categoryPropertiesInterface = (Obj.magic 0)
    method categoryPropertiesInterface = categoryPropertiesInterface
    method set_categoryPropertiesInterface value' = categoryPropertiesInterface <- value'
    
    
    
    
    

    method getInstance : 'return. unit -> 'return = fun () ->
        begin
        (try
            (Obj.magic ((Obj.magic categoryPropertiesInterface)))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            let commonStrings : CommonStrings.commonStrings ref = ref (((CommonStrings.getInstance ()) :> CommonStrings.commonStrings)) in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#eNTITYFACTORYERROR)) then begin
                ignore ((Obj.magic logUtil)#put ((!commonStrings)#eXCEPTION, (Obj.magic self), (!commonStrings)#gET_INSTANCE, e))
            end;
            (Obj.magic ((Obj.magic 0)))
        end)
        end

    initializer
      begin
        let jskip = !jskip_rootStoreCategoryPropertiesFactory in jskip_rootStoreCategoryPropertiesFactory := false;
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        ();
        if not jskip then begin ();
        categoryPropertiesInterface <- (Obj.magic (new RootStoreCategoryProperties.rootStoreCategoryProperties (transformInfoInterface)))
        end
      end
    method jvmBinaryClassName () = "org.allbinary.business.category.properties.root.store.RootStoreCategoryPropertiesFactory"
  end [@@warning "-20"]
(* Java overloaded constructors: an OCaml class has one constructor *)
let jinit_rootStoreCategoryPropertiesFactory_2_TransformInfoInterface_AbPath (jself : Obj.t) ((transformInfoInterface : TransformInfoInterface.transformInfoInterface), (abPath : AbPath.abPath)) : unit =
  let self : rootStoreCategoryPropertiesFactory = Obj.magic jself in
        self#set_categoryPropertiesInterface ((Obj.magic (RootStoreCategoryProperties.new_rootStoreCategoryProperties_2_TransformInfoInterface_AbPath (Obj.magic (transformInfoInterface, abPath)))));
  ignore self [@@warning "-26-27-32"]
let jinit_rootStoreCategoryPropertiesFactory_2_TransformInfoInterface_Node (jself : Obj.t) ((transformInfoInterface : TransformInfoInterface.transformInfoInterface), node) : unit =
  let self : rootStoreCategoryPropertiesFactory = Obj.magic jself in
        self#set_categoryPropertiesInterface ((Obj.magic (RootStoreCategoryProperties.new_rootStoreCategoryProperties_2_TransformInfoInterface_Node (Obj.magic (transformInfoInterface, node)))));
  ignore self [@@warning "-26-27-32"]
let jinit_rootStoreCategoryPropertiesFactory_2_TransformInfoInterface_HashMap (jself : Obj.t) ((transformInfoInterface : TransformInfoInterface.transformInfoInterface), (categoryPropertiesHashMap : java_hash_map)) : unit =
  let self : rootStoreCategoryPropertiesFactory = Obj.magic jself in
        self#set_categoryPropertiesInterface ((Obj.magic (RootStoreCategoryProperties.new_rootStoreCategoryProperties_2_TransformInfoInterface_HashMap (Obj.magic (transformInfoInterface, categoryPropertiesHashMap)))));
  ignore self [@@warning "-26-27-32"]
let () = java_register_constructor "RootStoreCategoryPropertiesFactory" (fun arguments -> Obj.repr (new rootStoreCategoryPropertiesFactory (Obj.obj arguments)))
let new_rootStoreCategoryPropertiesFactory_2_TransformInfoInterface_AbPath jarguments =
  jskip_rootStoreCategoryPropertiesFactory := true;
  let self = new rootStoreCategoryPropertiesFactory ((Obj.magic 0)) in
  jinit_rootStoreCategoryPropertiesFactory_2_TransformInfoInterface_AbPath (Obj.repr self) jarguments;
  self
let () = java_register_constructor "RootStoreCategoryPropertiesFactory:2_TransformInfoInterface_AbPath" (fun arguments -> Obj.repr (new_rootStoreCategoryPropertiesFactory_2_TransformInfoInterface_AbPath (Obj.obj arguments)))
let new_rootStoreCategoryPropertiesFactory_2_TransformInfoInterface_Node jarguments =
  jskip_rootStoreCategoryPropertiesFactory := true;
  let self = new rootStoreCategoryPropertiesFactory ((Obj.magic 0)) in
  jinit_rootStoreCategoryPropertiesFactory_2_TransformInfoInterface_Node (Obj.repr self) jarguments;
  self
let () = java_register_constructor "RootStoreCategoryPropertiesFactory:2_TransformInfoInterface_Node" (fun arguments -> Obj.repr (new_rootStoreCategoryPropertiesFactory_2_TransformInfoInterface_Node (Obj.obj arguments)))
let new_rootStoreCategoryPropertiesFactory_2_TransformInfoInterface_HashMap jarguments =
  jskip_rootStoreCategoryPropertiesFactory := true;
  let self = new rootStoreCategoryPropertiesFactory ((Obj.magic 0)) in
  jinit_rootStoreCategoryPropertiesFactory_2_TransformInfoInterface_HashMap (Obj.repr self) jarguments;
  self
let () = java_register_constructor "RootStoreCategoryPropertiesFactory:2_TransformInfoInterface_HashMap" (fun arguments -> Obj.repr (new_rootStoreCategoryPropertiesFactory_2_TransformInfoInterface_HashMap (Obj.obj arguments)))


