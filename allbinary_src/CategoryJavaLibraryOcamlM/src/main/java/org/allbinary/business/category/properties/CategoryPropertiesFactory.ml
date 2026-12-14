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
(* package org.allbinary.business.category.properties *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.util.HashMap *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.string.CommonStrings *)
(* import org.w3c.dom.Node *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

let jskip_categoryPropertiesFactory : bool ref = ref false
class categoryPropertiesFactory () =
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
        let jskip = !jskip_categoryPropertiesFactory in jskip_categoryPropertiesFactory := false;
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        ();
        if not jskip then begin ()
        end
      end
    method jvmBinaryClassName () = "org.allbinary.business.category.properties.CategoryPropertiesFactory"
  end [@@warning "-20"]
(* Java overloaded constructors: an OCaml class has one constructor *)
let jinit_categoryPropertiesFactory_1_String (jself : Obj.t) ((name : string)) : unit =
  let self : categoryPropertiesFactory = Obj.magic jself in
        self#set_categoryPropertiesInterface ((Obj.magic (CategoryProperties.new_categoryProperties_1_String (name))));
  ignore self [@@warning "-26-27-32"]
let jinit_categoryPropertiesFactory_1_Node (jself : Obj.t) (node) : unit =
  let self : categoryPropertiesFactory = Obj.magic jself in
        self#set_categoryPropertiesInterface ((Obj.magic (CategoryProperties.new_categoryProperties_1_Node (node))));
  ignore self [@@warning "-26-27-32"]
let jinit_categoryPropertiesFactory_1_HashMap (jself : Obj.t) ((categoryPropertiesHashMap : java_hash_map)) : unit =
  let self : categoryPropertiesFactory = Obj.magic jself in
        self#set_categoryPropertiesInterface ((Obj.magic (CategoryProperties.new_categoryProperties_1_HashMap (categoryPropertiesHashMap))));
  ignore self [@@warning "-26-27-32"]
let () = java_register_constructor "CategoryPropertiesFactory" (fun arguments -> Obj.repr (new categoryPropertiesFactory (Obj.obj arguments)))
let new_categoryPropertiesFactory_1_String ((name : string)) =
  let self = new categoryPropertiesFactory () in
        self#set_categoryPropertiesInterface ((Obj.magic (CategoryProperties.new_categoryProperties_1_String (name))));
  self [@@warning "-26-27"]
let new_categoryPropertiesFactory_1_Node (node) =
  let self = new categoryPropertiesFactory () in
        self#set_categoryPropertiesInterface ((Obj.magic (CategoryProperties.new_categoryProperties_1_Node (node))));
  self [@@warning "-26-27"]
let new_categoryPropertiesFactory_1_HashMap ((categoryPropertiesHashMap : java_hash_map)) =
  let self = new categoryPropertiesFactory () in
        self#set_categoryPropertiesInterface ((Obj.magic (CategoryProperties.new_categoryProperties_1_HashMap (categoryPropertiesHashMap))));
  self [@@warning "-26-27"]


