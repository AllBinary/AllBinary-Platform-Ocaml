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
(* package org.allbinary.logic.visual.transform.info.objectConfig *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.data.tree.dom.document.DomDocumentHelper *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.control.crypt.file.CryptFileReader *)
(* import org.allbinary.logic.io.path.AbPath *)
(* import org.allbinary.logic.string.StringValidationUtil *)
(* import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface *)
(* import org.allbinary.logic.visual.transform.info.TransformInfoInterface *)
(* import org.w3c.dom.Document *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "TransformInfoObjectConfigAndManipulatorFactory.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "TransformInfoObjectConfigAndManipulatorFactory.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class transformInfoObjectConfigAndManipulatorFactory () =
  object (self)
    inherit TransformInfoObjectConfigAndManipulatorFactoryBase.transformInfoObjectConfigAndManipulatorFactoryBase ()
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    
    

    method getInstance : 'any1 'any2 'any3 'return. 'any1 * 'any2 * 'any3 -> 'return = fun (abeClientInformation, transformInfoInterface, objectConfigFileAbPath) ->
        let abeClientInformation = Obj.repr abeClientInformation in
        let transformInfoInterface = Obj.repr transformInfoInterface in
        let objectConfigFileAbPath = Obj.repr objectConfigFileAbPath in
        begin
        (try
            let data : string ref = ref (((Obj.obj (java_new "CryptFileReader" (Obj.repr ((TransformInfoObjectConfigData.getInstance ())#uNCRYPTED_EXTENSION, (TransformInfoObjectConfigData.getInstance ())#eNCRYPTED_EXTENSION))))#get ((Obj.magic objectConfigFileAbPath)))) in ();
            (Obj.magic ((self#getInstance_j3_AbeClientInformationInterface_TransformInfoInterface_Document ((Obj.magic abeClientInformation), (Obj.magic transformInfoInterface), (DomDocumentHelper.create_j1_String (!data))))))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEWERROR)) then begin
                ignore ((Obj.magic logUtil)#put ("Could Not Load Object Config", (Obj.magic (java_call_static "TransformInfoObjectConfigAndManipulatorFactory.getInstance" (Obj.repr ()))), (self#commonStrings)#gET_INSTANCE, e))
            end;
            raise e
        end)
        end [@@warning "-7-20"]

    method getInstance_j3 : 'any1 'any2 'any3 'return. 'any1 * 'any2 * 'any3 -> 'return = fun (abeClientInformation, transformInfoInterface, objectConfigFileAbPath) ->
        let abeClientInformation = Obj.repr abeClientInformation in
        let transformInfoInterface = Obj.repr transformInfoInterface in
        let objectConfigFileAbPath = Obj.repr objectConfigFileAbPath in
        begin
        (try
            let data : string ref = ref (((Obj.obj (java_new "CryptFileReader" (Obj.repr ((TransformInfoObjectConfigData.getInstance ())#uNCRYPTED_EXTENSION, (TransformInfoObjectConfigData.getInstance ())#eNCRYPTED_EXTENSION))))#get ((Obj.magic objectConfigFileAbPath)))) in ();
            (Obj.magic ((self#getInstance_j3_AbeClientInformationInterface_TransformInfoInterface_Document ((Obj.magic abeClientInformation), (Obj.magic transformInfoInterface), (DomDocumentHelper.create_j1_String (!data))))))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEWERROR)) then begin
                ignore ((Obj.magic logUtil)#put ("Could Not Load Object Config", (Obj.magic (java_call_static "TransformInfoObjectConfigAndManipulatorFactory.getInstance" (Obj.repr ()))), (self#commonStrings)#gET_INSTANCE, e))
            end;
            raise e
        end)
        end [@@warning "-7-20"]

    method getInstance_j3_AbeClientInformationInterface_TransformInfoInterface_AbPath : 'any1 'any2 'any3 'return. 'any1 * 'any2 * 'any3 -> 'return = fun (abeClientInformation, transformInfoInterface, objectConfigFileAbPath) ->
        let abeClientInformation = Obj.repr abeClientInformation in
        let transformInfoInterface = Obj.repr transformInfoInterface in
        let objectConfigFileAbPath = Obj.repr objectConfigFileAbPath in
        begin
        (try
            let data : string ref = ref (((Obj.obj (java_new "CryptFileReader" (Obj.repr ((TransformInfoObjectConfigData.getInstance ())#uNCRYPTED_EXTENSION, (TransformInfoObjectConfigData.getInstance ())#eNCRYPTED_EXTENSION))))#get ((Obj.magic objectConfigFileAbPath)))) in ();
            (Obj.magic ((self#getInstance_j3_AbeClientInformationInterface_TransformInfoInterface_Document ((Obj.magic abeClientInformation), (Obj.magic transformInfoInterface), (DomDocumentHelper.create_j1_String (!data))))))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEWERROR)) then begin
                ignore ((Obj.magic logUtil)#put ("Could Not Load Object Config", (Obj.magic (java_call_static "TransformInfoObjectConfigAndManipulatorFactory.getInstance" (Obj.repr ()))), (self#commonStrings)#gET_INSTANCE, e))
            end;
            raise e
        end)
        end [@@warning "-7-20"]
    

    method getInstance_j2 : 'any1 'any2 'return. 'any1 * 'any2 -> 'return = fun (abeClientInformation, transformInfoInterface) ->
        let abeClientInformation = Obj.repr abeClientInformation in
        let transformInfoInterface = Obj.repr transformInfoInterface in
        try
        begin
        (try
            let stringValidationUtil : StringValidationUtil.stringValidationUtil ref = ref (((StringValidationUtil.getInstance ()) :> StringValidationUtil.stringValidationUtil)) in ();
            if (((Obj.repr ((Obj.magic transformInfoInterface))) != (Obj.repr ((Obj.magic 0)))) && (not ((!stringValidationUtil)#isEmpty (((Obj.magic transformInfoInterface)#getStoreName ()))))) then begin
                raise (Java_return (Obj.repr ((Obj.magic (Obj.obj (java_new "GenericStoreTransformInfoObjectConfig" (Obj.repr ((Obj.magic abeClientInformation), (Obj.magic transformInfoInterface)))))))))
            end else begin
                raise (Java_return (Obj.repr ((Obj.magic (Obj.obj (java_new "TransformInfoObjectConfig" (Obj.repr ((Obj.magic transformInfoInterface)))))))))
            end
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            let error : string ref = ref ("Failed To Get Instance: ") in ();
            if ((Obj.repr ((Obj.magic transformInfoInterface))) != (Obj.repr ((Obj.magic 0)))) then begin
                error := (!error ^ ((Obj.magic transformInfoInterface)#getName ()))
            end;
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#tAGHELPERFACTORYERROR)) then begin
                ignore ((Obj.magic logUtil)#put ((Obj.magic commonStrings)#eXCEPTION, (Obj.magic (java_call_static "TransformInfoObjectConfigAndManipulatorFactory.getInstance" (Obj.repr ()))), (Obj.magic commonStrings)#gET_INSTANCE, e))
            end;
            raise e
        end)
        end
        with Java_return value -> Obj.obj value [@@warning "-7-20"]
    

    method getInstance_j3_AbeClientInformationInterface_TransformInfoInterface_Document : 'any1 'any2 'any3 'return. 'any1 * 'any2 * 'any3 -> 'return = fun (abeClientInformation, transformInfoInterface, document) ->
        let abeClientInformation = Obj.repr abeClientInformation in
        let transformInfoInterface = Obj.repr transformInfoInterface in
        let document = Obj.repr document in
        try
        begin
        (try
            let stringValidationUtil : StringValidationUtil.stringValidationUtil ref = ref (((StringValidationUtil.getInstance ()) :> StringValidationUtil.stringValidationUtil)) in ();
            if (((Obj.repr ((Obj.magic transformInfoInterface))) != (Obj.repr ((Obj.magic 0)))) && (not ((!stringValidationUtil)#isEmpty (((Obj.magic transformInfoInterface)#getStoreName ()))))) then begin
                raise (Java_return (Obj.repr ((Obj.magic (Obj.obj (java_new "GenericStoreTransformInfoObjectConfig:3" (Obj.repr ((Obj.magic abeClientInformation), (Obj.magic transformInfoInterface), (Obj.magic document)))))))))
            end else begin
                raise (Java_return (Obj.repr ((Obj.magic (Obj.obj (java_new "TransformInfoObjectConfig:2" (Obj.repr ((Obj.magic transformInfoInterface), (Obj.magic document)))))))))
            end
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            let error : string ref = ref ("Failed To Get Instance: ") in ();
            if ((Obj.repr ((Obj.magic transformInfoInterface))) != (Obj.repr ((Obj.magic 0)))) then begin
                error := (!error ^ ((Obj.magic transformInfoInterface)#getName ()))
            end;
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#tAGHELPERFACTORYERROR)) then begin
                ignore ((Obj.magic logUtil)#put ((Obj.magic commonStrings)#eXCEPTION, (Obj.magic (java_call_static "TransformInfoObjectConfigAndManipulatorFactory.getInstance" (Obj.repr ()))), "getInstance(document)", e))
            end;
            raise e
        end)
        end
        with Java_return value -> Obj.obj value [@@warning "-7-20"]

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigAndManipulatorFactory"
  end [@@warning "-20"]
let () = java_register_constructor "TransformInfoObjectConfigAndManipulatorFactory" (fun arguments -> Obj.repr (new transformInfoObjectConfigAndManipulatorFactory (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "TransformInfoObjectConfigAndManipulatorFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new transformInfoObjectConfigAndManipulatorFactory ())))


