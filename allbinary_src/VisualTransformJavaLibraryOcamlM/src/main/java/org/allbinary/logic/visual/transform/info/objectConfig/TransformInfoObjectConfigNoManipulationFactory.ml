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
(* import org.allbinary.logic.visual.transform.info.TransformInfoInterface *)
(* import org.allbinary.string.CommonStrings *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "TransformInfoObjectConfigNoManipulationFactory.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "TransformInfoObjectConfigNoManipulationFactory.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class transformInfoObjectConfigNoManipulationFactory () =
  object (self)
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    
    

    method getInstance : 'any1 'any2 'return. 'any1 * 'any2 -> 'return = fun (transformInfoInterface, objectConfigFileAbPath) ->
        let transformInfoInterface = Obj.repr transformInfoInterface in
        let objectConfigFileAbPath = Obj.repr objectConfigFileAbPath in
        begin
        (try
            let transformInfoObjectConfigData : TransformInfoObjectConfigData.transformInfoObjectConfigData ref = ref (((TransformInfoObjectConfigData.getInstance ()) :> TransformInfoObjectConfigData.transformInfoObjectConfigData)) in ();
            let data : string ref = ref (((Obj.obj (java_new "CryptFileReader" (Obj.repr ((!transformInfoObjectConfigData)#uNCRYPTED_EXTENSION, ((!transformInfoObjectConfigData)#getInstance ())#eNCRYPTED_EXTENSION))))#get ((Obj.magic objectConfigFileAbPath)))) in ();
            (Obj.magic ((TransformInfoObjectConfig.new_transformInfoObjectConfig_2 ((Obj.magic transformInfoInterface), (DomDocumentHelper.create_j1_String (!data))))))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            let commonStrings : CommonStrings.commonStrings ref = ref (((CommonStrings.getInstance ()) :> CommonStrings.commonStrings)) in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEWERROR)) then begin
                ignore ((Obj.magic logUtil)#put ("Could Not Load Object Config", (Obj.magic self), (!commonStrings)#gET_INSTANCE, e))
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
    method jvmBinaryClassName () = "org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigNoManipulationFactory"
  end [@@warning "-20"]
let () = java_register_constructor "TransformInfoObjectConfigNoManipulationFactory" (fun arguments -> Obj.repr (new transformInfoObjectConfigNoManipulationFactory (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "TransformInfoObjectConfigNoManipulationFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new transformInfoObjectConfigNoManipulationFactory ())))


