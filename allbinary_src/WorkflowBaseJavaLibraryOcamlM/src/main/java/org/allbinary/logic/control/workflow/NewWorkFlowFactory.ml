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
(* import org.allbinary.logic.string.StringUtil *)
(* import org.allbinary.logic.system.loader.AbeFactory *)
(* import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface *)
(* import org.allbinary.logic.system.security.licensing.LicensingException *)
(* import org.allbinary.string.CommonStrings *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "NewWorkFlowFactory.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "NewWorkFlowFactory.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class newWorkFlowFactory () =
  object (self)
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    
    

    method getInstance : 'any1 'any3 'return. 'any1 * java_hash_map * 'any3 -> 'return = fun (abeClientInformation, (hashMap : java_hash_map), pageContext) ->
        let abeClientInformation = Obj.repr abeClientInformation in
        let pageContext = Obj.repr pageContext in
        begin
        (try
            let className : string ref = ref ((Obj.magic (hashMap#get ((DynamicObjectData.get_nAME ()))))) in ();
            let params : Obj.t array ref = ref ((Array.make (2) (Obj.magic 0))) in ();
            let classes : string array ref = ref ((Array.make (2) (Obj.magic 0))) in ();
            !classes.(0) <- (java_get_class (Obj.repr hashMap));
            !classes.(1) <- ((AbeFactory.getInstance ())#getClass ((Obj.magic abeClientInformation), "javax.servlet.jsp.PageContext"));
            !params.(0) <- (Obj.repr ((Obj.magic hashMap)));
            !params.(1) <- (Obj.repr ((Obj.magic (Obj.magic pageContext))));
            let anyType : Obj.t ref = ref ((Obj.repr ((AbeFactory.getInstance ())#getInstance ((Obj.magic abeClientInformation), !className, !classes, !params)))) in ();
            (Obj.magic ((Obj.magic (new WorkFlowWrapper.workFlowWrapper ((Obj.repr (!anyType)))))))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#tAGHELPERFACTORYERROR)) then begin
                let commonStrings : CommonStrings.commonStrings ref = ref (((CommonStrings.getInstance ()) :> CommonStrings.commonStrings)) in ();
                ignore ((Obj.magic logUtil)#put ((!commonStrings)#eXCEPTION, (Obj.magic self), "getInstance(HashMap)", e))
            end;
            raise e
        end)
        end [@@warning "-20"]

    method getInstance_j3 : 'any1 'any3 'return. 'any1 * java_hash_map * 'any3 -> 'return = fun (abeClientInformation, (hashMap : java_hash_map), pageContext) ->
        let abeClientInformation = Obj.repr abeClientInformation in
        let pageContext = Obj.repr pageContext in
        begin
        (try
            let className : string ref = ref ((Obj.magic (hashMap#get ((DynamicObjectData.get_nAME ()))))) in ();
            let params : Obj.t array ref = ref ((Array.make (2) (Obj.magic 0))) in ();
            let classes : string array ref = ref ((Array.make (2) (Obj.magic 0))) in ();
            !classes.(0) <- (java_get_class (Obj.repr hashMap));
            !classes.(1) <- ((AbeFactory.getInstance ())#getClass ((Obj.magic abeClientInformation), "javax.servlet.jsp.PageContext"));
            !params.(0) <- (Obj.repr ((Obj.magic hashMap)));
            !params.(1) <- (Obj.repr ((Obj.magic (Obj.magic pageContext))));
            let anyType : Obj.t ref = ref ((Obj.repr ((AbeFactory.getInstance ())#getInstance ((Obj.magic abeClientInformation), !className, !classes, !params)))) in ();
            (Obj.magic ((Obj.magic (new WorkFlowWrapper.workFlowWrapper ((Obj.repr (!anyType)))))))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#tAGHELPERFACTORYERROR)) then begin
                let commonStrings : CommonStrings.commonStrings ref = ref (((CommonStrings.getInstance ()) :> CommonStrings.commonStrings)) in ();
                ignore ((Obj.magic logUtil)#put ((!commonStrings)#eXCEPTION, (Obj.magic self), "getInstance(HashMap)", e))
            end;
            raise e
        end)
        end [@@warning "-20"]
    

    method getInstance_j2 : 'any1 'return. 'any1 * string -> 'return = fun (abeClientInformation, (className : string)) ->
        let abeClientInformation = Obj.repr abeClientInformation in
        try
        begin
        (try
            let stringUtil : StringUtil.stringUtil ref = ref (((StringUtil.getInstance ()) :> StringUtil.stringUtil)) in ();
            if (((Obj.repr (className)) != (Obj.repr ((Obj.magic 0)))) && ((String.compare className ((!stringUtil)#eMPTY_STRING)) != 0)) then begin
                let anyType : Obj.t ref = ref ((Obj.repr ((AbeFactory.getInstance ())#getInstance ((Obj.magic abeClientInformation), className, (Obj.magic 0), (Obj.magic 0))))) in ();
                raise (Java_return (Obj.repr ((Obj.magic (new WorkFlowWrapper.workFlowWrapper ((Obj.repr (!anyType))))))))
            end else begin
                raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr ("No WorkFlow ClassName")))
            end
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#tAGHELPERFACTORYERROR)) then begin
                let commonStrings : CommonStrings.commonStrings ref = ref (((CommonStrings.getInstance ()) :> CommonStrings.commonStrings)) in ();
                ignore ((Obj.magic logUtil)#put ((!commonStrings)#eXCEPTION, (Obj.magic self), (!commonStrings)#gET_INSTANCE, e))
            end;
            raise e
        end)
        end
        with Java_return value -> Obj.obj value [@@warning "-20"]

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.control.workflow.NewWorkFlowFactory"
  end [@@warning "-20"]
let () = java_register_constructor "NewWorkFlowFactory" (fun arguments -> Obj.repr (new newWorkFlowFactory (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "NewWorkFlowFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new newWorkFlowFactory ())))


