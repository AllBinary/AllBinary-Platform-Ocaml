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
(* package org.allbinary.logic.visual.transform *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.util.HashMap *)
(* import javax.servlet.jsp.PageContext *)
(* import org.allbinary.data.tables.transform.info.TransformInfoEntity *)
(* import org.allbinary.data.tables.transform.info.TransformInfoEntityBuilder *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.string.StringMaker *)
(* import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface *)
(* import org.allbinary.logic.visual.transform.info.TransformInfoData *)
(* import org.allbinary.logic.visual.transform.info.TransformInfoHttpFactory *)
(* import org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface *)
(* import org.allbinary.logic.visual.transform.info.TransformInfoInterface *)
(* import org.allbinary.logic.visual.transform.info.TransformInfoObjectFactory *)
(* import org.allbinary.string.CommonStrings *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "TransformFactory.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "TransformFactory.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class transformFactory () =
  object (self)
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable commonStrings : CommonStrings.commonStrings = (Obj.magic 0)
    method commonStrings = commonStrings
    method set_commonStrings value' = commonStrings <- value'
    
    

    method getInstance : 'any1 'any3 'return. 'any1 * string * 'any3 -> 'return = fun (abeClientInformation, (viewName : string), ownerTransformInfoInterface) ->
        let abeClientInformation = Obj.repr abeClientInformation in
        let ownerTransformInfoInterface = Obj.repr ownerTransformInfoInterface in
        begin
        (try
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#tAGHELPERFACTORY)) then begin
                ignore ((Obj.magic logUtil)#putF (("Creating Transform: " ^ viewName), (Obj.magic self), commonStrings#gET_INSTANCE))
            end;
            let ownerTransformInfoHttpInterface : TransformInfoHttpInterface.transformInfoHttpInterface ref = ref (((Obj.magic (Obj.magic ownerTransformInfoInterface)) :> TransformInfoHttpInterface.transformInfoHttpInterface)) in ();
            let transformInfoEntity : TransformInfoEntity.transformInfoEntity ref = ref (((TransformInfoEntityBuilder.getInstance ()) :> TransformInfoEntity.transformInfoEntity)) in ();
            let transformInfoInterface : TransformInfoInterface.transformInfoInterface ref = ref ((((!transformInfoEntity)#get (viewName, ((!ownerTransformInfoHttpInterface)#getPropertiesHashMap ()), ((!ownerTransformInfoHttpInterface)#getPageContext ()))) :> TransformInfoInterface.transformInfoInterface)) in ();
            if ((Obj.repr (!transformInfoInterface)) == (Obj.repr ((Obj.magic 0)))) then begin
                raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr (("No Such View In DB: " ^ viewName))))
            end;
            ignore ((!transformInfoInterface)#setChild ());
            let anyType : Obj.t ref = ref ((Obj.repr ((TransformInfoObjectFactory.getInstance ())#getInstance ((Obj.magic abeClientInformation), !transformInfoInterface)))) in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#tAGHELPERFACTORY)) then begin
                ignore ((Obj.magic logUtil)#putF (("Created Transform: " ^ viewName), (Obj.magic self), commonStrings#gET_INSTANCE))
            end;
            (Obj.magic ((Obj.magic !anyType)))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#tAGHELPERFACTORYERROR)) then begin
                ignore ((Obj.magic logUtil)#put (commonStrings#eXCEPTION, (Obj.magic self), commonStrings#gET_INSTANCE, e))
            end;
            raise e
        end)
        end [@@warning "-20"]

    method getInstance_j3 : 'any1 'any3 'return. 'any1 * string * 'any3 -> 'return = fun (abeClientInformation, (viewName : string), ownerTransformInfoInterface) ->
        let abeClientInformation = Obj.repr abeClientInformation in
        let ownerTransformInfoInterface = Obj.repr ownerTransformInfoInterface in
        begin
        (try
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#tAGHELPERFACTORY)) then begin
                ignore ((Obj.magic logUtil)#putF (("Creating Transform: " ^ viewName), (Obj.magic self), commonStrings#gET_INSTANCE))
            end;
            let ownerTransformInfoHttpInterface : TransformInfoHttpInterface.transformInfoHttpInterface ref = ref (((Obj.magic (Obj.magic ownerTransformInfoInterface)) :> TransformInfoHttpInterface.transformInfoHttpInterface)) in ();
            let transformInfoEntity : TransformInfoEntity.transformInfoEntity ref = ref (((TransformInfoEntityBuilder.getInstance ()) :> TransformInfoEntity.transformInfoEntity)) in ();
            let transformInfoInterface : TransformInfoInterface.transformInfoInterface ref = ref ((((!transformInfoEntity)#get (viewName, ((!ownerTransformInfoHttpInterface)#getPropertiesHashMap ()), ((!ownerTransformInfoHttpInterface)#getPageContext ()))) :> TransformInfoInterface.transformInfoInterface)) in ();
            if ((Obj.repr (!transformInfoInterface)) == (Obj.repr ((Obj.magic 0)))) then begin
                raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr (("No Such View In DB: " ^ viewName))))
            end;
            ignore ((!transformInfoInterface)#setChild ());
            let anyType : Obj.t ref = ref ((Obj.repr ((TransformInfoObjectFactory.getInstance ())#getInstance ((Obj.magic abeClientInformation), !transformInfoInterface)))) in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#tAGHELPERFACTORY)) then begin
                ignore ((Obj.magic logUtil)#putF (("Created Transform: " ^ viewName), (Obj.magic self), commonStrings#gET_INSTANCE))
            end;
            (Obj.magic ((Obj.magic !anyType)))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#tAGHELPERFACTORYERROR)) then begin
                ignore ((Obj.magic logUtil)#put (commonStrings#eXCEPTION, (Obj.magic self), commonStrings#gET_INSTANCE, e))
            end;
            raise e
        end)
        end [@@warning "-20"]

    method getInstance_j3_AbeClientInformationInterface_String_TransformInfoInterface : 'any1 'any3 'return. 'any1 * string * 'any3 -> 'return = fun (abeClientInformation, (viewName : string), ownerTransformInfoInterface) ->
        let abeClientInformation = Obj.repr abeClientInformation in
        let ownerTransformInfoInterface = Obj.repr ownerTransformInfoInterface in
        begin
        (try
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#tAGHELPERFACTORY)) then begin
                ignore ((Obj.magic logUtil)#putF (("Creating Transform: " ^ viewName), (Obj.magic self), commonStrings#gET_INSTANCE))
            end;
            let ownerTransformInfoHttpInterface : TransformInfoHttpInterface.transformInfoHttpInterface ref = ref (((Obj.magic (Obj.magic ownerTransformInfoInterface)) :> TransformInfoHttpInterface.transformInfoHttpInterface)) in ();
            let transformInfoEntity : TransformInfoEntity.transformInfoEntity ref = ref (((TransformInfoEntityBuilder.getInstance ()) :> TransformInfoEntity.transformInfoEntity)) in ();
            let transformInfoInterface : TransformInfoInterface.transformInfoInterface ref = ref ((((!transformInfoEntity)#get (viewName, ((!ownerTransformInfoHttpInterface)#getPropertiesHashMap ()), ((!ownerTransformInfoHttpInterface)#getPageContext ()))) :> TransformInfoInterface.transformInfoInterface)) in ();
            if ((Obj.repr (!transformInfoInterface)) == (Obj.repr ((Obj.magic 0)))) then begin
                raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr (("No Such View In DB: " ^ viewName))))
            end;
            ignore ((!transformInfoInterface)#setChild ());
            let anyType : Obj.t ref = ref ((Obj.repr ((TransformInfoObjectFactory.getInstance ())#getInstance ((Obj.magic abeClientInformation), !transformInfoInterface)))) in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#tAGHELPERFACTORY)) then begin
                ignore ((Obj.magic logUtil)#putF (("Created Transform: " ^ viewName), (Obj.magic self), commonStrings#gET_INSTANCE))
            end;
            (Obj.magic ((Obj.magic !anyType)))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#tAGHELPERFACTORYERROR)) then begin
                ignore ((Obj.magic logUtil)#put (commonStrings#eXCEPTION, (Obj.magic self), commonStrings#gET_INSTANCE, e))
            end;
            raise e
        end)
        end [@@warning "-20"]
    

    method getInstance_j3_AbeClientInformationInterface_HashMap_PageContext : 'any1 'any3 'return. 'any1 * java_hash_map * 'any3 -> 'return = fun (abeClientInformation, (propertiesHashMap : java_hash_map), pageContext) ->
        let abeClientInformation = Obj.repr abeClientInformation in
        let pageContext = Obj.repr pageContext in
        begin
        (try
            let transformInfoData : TransformInfoData.transformInfoData ref = ref (((TransformInfoData.getInstance ()) :> TransformInfoData.transformInfoData)) in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#tAGHELPERFACTORY)) then begin
                ignore ((Obj.magic logUtil)#putF (("Creating Transform: " ^ java_string_of (Obj.repr ((propertiesHashMap#get ((!transformInfoData)#nAME))))), (Obj.magic self), commonStrings#gET_INSTANCE))
            end;
            let transformInfoEntity : TransformInfoEntity.transformInfoEntity ref = ref (((TransformInfoEntityBuilder.getInstance ()) :> TransformInfoEntity.transformInfoEntity)) in ();
            let transformInfoInterface : TransformInfoInterface.transformInfoInterface ref = ref ((((!transformInfoEntity)#get ((Obj.magic (propertiesHashMap#get ((!transformInfoData)#nAME))), propertiesHashMap, (Obj.magic pageContext))) :> TransformInfoInterface.transformInfoInterface)) in ();
            if ((Obj.repr (!transformInfoInterface)) != (Obj.repr ((Obj.magic 0)))) then begin
                ignore ((!transformInfoInterface)#override (propertiesHashMap))
            end else begin
                transformInfoInterface := (Obj.magic (TransformInfoHttpFactory.getInstance (propertiesHashMap, (Obj.magic pageContext))))
            end;
            let anyType : Obj.t ref = ref ((Obj.repr ((TransformInfoObjectFactory.getInstance ())#getInstance ((Obj.magic abeClientInformation), !transformInfoInterface)))) in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#tAGHELPERFACTORY)) then begin
                ignore ((Obj.magic logUtil)#putF (("Created Transform: " ^ java_string_of (Obj.repr ((propertiesHashMap#get ((!transformInfoData)#nAME))))), (Obj.magic self), commonStrings#gET_INSTANCE))
            end;
            (Obj.magic ((Obj.magic !anyType)))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#tAGHELPERFACTORYERROR)) then begin
                let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
                ignore ((!stringBuffer)#append ("Failed To Get Instance: "));
                ignore ((!stringBuffer)#append ((Obj.magic (propertiesHashMap#get ((TransformInfoData.getInstance ())#nAME)))));
                ignore ((!stringBuffer)#append ("->TransformFactory"));
                ignore ((Obj.magic logUtil)#put ((java_string_of (Obj.repr (!stringBuffer))), (Obj.magic self), commonStrings#gET_INSTANCE, e))
            end;
            raise e
        end)
        end [@@warning "-20"]
    

    method getInstance_j2 : 'any1 'any2 'return. 'any1 * 'any2 -> 'return = fun (abeClientInformation, transformInfoInterface) ->
        let abeClientInformation = Obj.repr abeClientInformation in
        let transformInfoInterface = Obj.repr transformInfoInterface in
        begin
        (try
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#tAGHELPERFACTORY)) then begin
                ignore ((Obj.magic logUtil)#putF (("Creating Transform: " ^ ((Obj.magic transformInfoInterface)#getName ())), (Obj.magic self), "getInstance(TransformInfoInterface)"))
            end;
            let anyType : Obj.t ref = ref ((Obj.repr ((TransformInfoObjectFactory.getInstance ())#getInstance ((Obj.magic abeClientInformation), (Obj.magic transformInfoInterface))))) in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#tAGHELPERFACTORY)) then begin
                ignore ((Obj.magic logUtil)#putF (("Created Transform: " ^ ((Obj.magic transformInfoInterface)#getName ())), (Obj.magic self), "getInstance(TransformInfoInterface)"))
            end;
            (Obj.magic ((Obj.magic !anyType)))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#tAGHELPERFACTORYERROR)) then begin
                ignore ((Obj.magic logUtil)#put (commonStrings#eXCEPTION, (Obj.magic self), "getInstance(TransformInfoInterface)", e))
            end;
            raise e
        end)
        end [@@warning "-20"]

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        commonStrings <- ((CommonStrings.getInstance ()) :> CommonStrings.commonStrings);
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.visual.transform.TransformFactory"
  end [@@warning "-20"]
let () = java_register_constructor "TransformFactory" (fun arguments -> Obj.repr (new transformFactory (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "TransformFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new transformFactory ())))


