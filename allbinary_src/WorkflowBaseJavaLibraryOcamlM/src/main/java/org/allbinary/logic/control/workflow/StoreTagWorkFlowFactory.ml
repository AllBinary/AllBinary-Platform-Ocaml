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
(* package org.allbinary.logic.control.workflow *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.util.HashMap *)
(* import javax.servlet.jsp.PageContext *)
(* import org.allbinary.business.DynamicObjectData *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.string.StringMaker *)
(* import org.allbinary.logic.system.loader.AbeFactory *)
(* import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface *)
(* import org.allbinary.logic.system.security.licensing.LicensingException *)
(* import org.allbinary.string.CommonStrings *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "StoreTagWorkFlowFactory.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "StoreTagWorkFlowFactory.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class storeTagWorkFlowFactory () =
  object (self)
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    
    

    method getInstance : 'any1 'any3 'return. 'any1 * java_hash_map * 'any3 -> 'return = fun (abeClientInformation, (propertiesHashMap : java_hash_map), pageContext) ->
        let abeClientInformation = Obj.repr abeClientInformation in
        let pageContext = Obj.repr pageContext in
        begin
        (try
            let workFlowClassName : string ref = ref ((Obj.magic (propertiesHashMap#get ((DynamicObjectData.get_nAME ()))))) in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#tAGHELPERFACTORY)) then begin
                let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
                ignore ((!stringBuffer)#append ("Creating WorkFlow: "));
                ignore ((!stringBuffer)#append (!workFlowClassName));
                ignore ((!stringBuffer)#append ("->"));
                ignore ((!stringBuffer)#append ((java_get_class (Obj.repr (Obj.magic (get_instance ()))))));
                let commonStrings : CommonStrings.commonStrings ref = ref (((CommonStrings.getInstance ()) :> CommonStrings.commonStrings)) in ();
                ignore ((Obj.magic logUtil)#putF ((java_string_of (Obj.repr (!stringBuffer))), (Obj.magic self), (!commonStrings)#gET_INSTANCE))
            end;
            let params : Obj.t array ref = ref ((Array.make (2) (Obj.magic 0))) in ();
            let classes : string array ref = ref ((Array.make (2) (Obj.magic 0))) in ();
            !classes.(0) <- (java_get_class (Obj.repr propertiesHashMap));
            !classes.(1) <- ((AbeFactory.getInstance ())#getClass ((Obj.magic abeClientInformation), "javax.servlet.jsp.PageContext"));
            !params.(0) <- (Obj.repr ((Obj.magic propertiesHashMap)));
            !params.(1) <- (Obj.repr ((Obj.magic (Obj.magic pageContext))));
            (Obj.magic ((Obj.magic ((AbeFactory.getInstance ())#getInstance ((Obj.magic abeClientInformation), !workFlowClassName, !classes, !params)))))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#tAGHELPERFACTORYERROR)) then begin
                let workFlowClassName : string ref = ref ((Obj.magic (propertiesHashMap#get ((DynamicObjectData.get_nAME ()))))) in ();
                let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
                ignore ((!stringBuffer)#append ("Error Creating WorkFlow: "));
                ignore ((!stringBuffer)#append (!workFlowClassName));
                ignore ((!stringBuffer)#append ("->"));
                ignore ((!stringBuffer)#append ((java_get_class (Obj.repr (Obj.magic (get_instance ()))))));
                let commonStrings : CommonStrings.commonStrings ref = ref (((CommonStrings.getInstance ()) :> CommonStrings.commonStrings)) in ();
                ignore ((Obj.magic logUtil)#put ((java_string_of (Obj.repr (!stringBuffer))), (Obj.magic self), (!commonStrings)#gET_INSTANCE, e))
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
    method jvmBinaryClassName () = "org.allbinary.logic.control.workflow.StoreTagWorkFlowFactory"
  end [@@warning "-20"]
let () = java_register_constructor "StoreTagWorkFlowFactory" (fun arguments -> Obj.repr (new storeTagWorkFlowFactory (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "StoreTagWorkFlowFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new storeTagWorkFlowFactory ())))


