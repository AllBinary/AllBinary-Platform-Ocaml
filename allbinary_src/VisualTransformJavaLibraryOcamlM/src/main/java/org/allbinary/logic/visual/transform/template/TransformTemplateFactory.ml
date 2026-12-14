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
(* package org.allbinary.logic.visual.transform.template *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.util.HashMap *)
(* import javax.servlet.jsp.PageContext *)
(* import org.allbinary.data.tables.transform.info.TransformInfoEntity *)
(* import org.allbinary.data.tables.transform.info.TransformInfoEntityBuilder *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface *)
(* import org.allbinary.logic.visual.transform.info.TransformInfoInterface *)
(* import org.allbinary.logic.visual.transform.info.TransformInfoObjectFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "TransformTemplateFactory.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "TransformTemplateFactory.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class transformTemplateFactory () =
  object (self)
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    
    

    method getInstance : 'any1 'any4 'return. 'any1 * string * java_hash_map * 'any4 -> 'return = fun (abeClientInformation, (templateName : string), (propertiesHashMap : java_hash_map), pageContext) ->
        let abeClientInformation = Obj.repr abeClientInformation in
        let pageContext = Obj.repr pageContext in
        begin
        (try
            let transformInfoEntity : TransformInfoEntity.transformInfoEntity ref = ref (((Obj.magic (java_call_static "TransformInfoEntityBuilder.getInstance" (Obj.repr ()))) :> TransformInfoEntity.transformInfoEntity)) in ();
            let transformInfoInterface : TransformInfoInterface.transformInfoInterface ref = ref ((((!transformInfoEntity)#get (templateName, propertiesHashMap, (Obj.magic pageContext))) :> TransformInfoInterface.transformInfoInterface)) in ();
            (Obj.magic ((Obj.magic ((TransformInfoObjectFactory.getInstance ())#getInstance ((Obj.magic abeClientInformation), !transformInfoInterface)))))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            let error : string ref = ref ("Failed To Get Instance") in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#tAGHELPERFACTORYERROR)) then begin
                ignore ((Obj.magic logUtil)#put (((!error ^ templateName) ^ "->TemplateFactory"), (Obj.magic self), "getInstance(viewName, HashMap, PageContext)", e))
            end;
            raise e
        end)
        end [@@warning "-20"]

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.visual.transform.template.TransformTemplateFactory"
  end [@@warning "-20"]
let () = java_register_constructor "TransformTemplateFactory" (fun arguments -> Obj.repr (new transformTemplateFactory (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "TransformTemplateFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new transformTemplateFactory ())))


