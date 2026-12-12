(*
 
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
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
(* import org.allbinary.logic.io.path.AbPath *)
(* import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface *)
(* import org.allbinary.logic.visual.transform.info.TransformInfoInterface *)
(* import org.allbinary.string.CommonStrings *)
(* import org.w3c.dom.Document *)

class transformInfoObjectConfigAndManipulatorFactoryBase () =
  object
    val mutable commonStrings : CommonStrings.commonStrings = (Obj.magic 0)
    method commonStrings = commonStrings
    method set_commonStrings value' = commonStrings <- value'
    

    method getInstance : 'any1 'any2 'any3 'return. 'any1 * 'any2 * 'any3 -> 'return = fun (_abeClientInformation, _transformInfoInterface, _objectConfigFileAbPath) ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end [@@warning "-20"]

    method getInstance_j3 : 'any1 'any2 'any3 'return. 'any1 * 'any2 * 'any3 -> 'return = fun (_abeClientInformation, _transformInfoInterface, _objectConfigFileAbPath) ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end [@@warning "-20"]

    method getInstance_j3_AbeClientInformationInterface_TransformInfoInterface_AbPath : 'any1 'any2 'any3 'return. 'any1 * 'any2 * 'any3 -> 'return = fun (_abeClientInformation, _transformInfoInterface, _objectConfigFileAbPath) ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end [@@warning "-20"]
    

    method getInstance_j2 : 'any1 'any2 'return. 'any1 * 'any2 -> 'return = fun (_abeClientInformation, _transformInfoInterface) ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end [@@warning "-20"]
    

    method getInstance_j3_AbeClientInformationInterface_TransformInfoInterface_Document : 'any1 'any2 'any3 'return. 'any1 * 'any2 * 'any3 -> 'return = fun (_abeClientInformation, _transformInfoInterface, _document) ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end [@@warning "-20"]

    initializer
      begin
        commonStrings <- ((CommonStrings.getInstance ()) :> CommonStrings.commonStrings);
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigAndManipulatorFactoryBase"
  end
let () = java_register_constructor "TransformInfoObjectConfigAndManipulatorFactoryBase" (fun arguments -> Obj.repr (new transformInfoObjectConfigAndManipulatorFactoryBase (Obj.obj arguments)))


