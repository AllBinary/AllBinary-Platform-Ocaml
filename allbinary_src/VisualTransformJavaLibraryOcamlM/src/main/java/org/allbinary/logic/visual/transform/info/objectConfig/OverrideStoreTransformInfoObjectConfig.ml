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
(* import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface *)
(* import org.allbinary.logic.visual.transform.info.TransformInfoInterface *)
(* import org.w3c.dom.Document *)

let jskip_overrideStoreTransformInfoObjectConfig : bool ref = ref false
class overrideStoreTransformInfoObjectConfig ((abeClientInformation_arg : AbeClientInformationInterface.abeClientInformationInterface), (transformInfoInterface : TransformInfoInterface.transformInfoInterface)) =
  object
    inherit GenericStoreTransformInfoObjectConfig.genericStoreTransformInfoObjectConfig (abeClientInformation_arg, transformInfoInterface) as super
    
    
    
    

    method generate_j1 : 'any1 'return. 'any1 -> 'return = fun (objectConfigDocument) ->
        let objectConfigDocument = Obj.repr objectConfigDocument in
        begin
        let newObjectConfigDocument : Obj.t ref = ref ((Obj.repr (super#generate_j1 ((Obj.magic objectConfigDocument))))) in ();
        (Obj.magic ((Obj.magic !newObjectConfigDocument)))
        end [@@warning "-7-20"]

    initializer
      begin
        let jskip = !jskip_overrideStoreTransformInfoObjectConfig in jskip_overrideStoreTransformInfoObjectConfig := false;
        ();
        if not jskip then begin ();
        (* super(...) is the inherit clause *) ()
        end
      end
    method jvmBinaryClassName () = "org.allbinary.logic.visual.transform.info.objectConfig.OverrideStoreTransformInfoObjectConfig"
  end
(* Java overloaded constructors: an OCaml class has one constructor *)
let jinit_overrideStoreTransformInfoObjectConfig_3 (jself : Obj.t) ((abeClientInformation_arg : AbeClientInformationInterface.abeClientInformationInterface), (transformInfoInterface : TransformInfoInterface.transformInfoInterface), document_arg) : unit =
  let self : overrideStoreTransformInfoObjectConfig = Obj.magic jself in
        (* super(...) is the inherit clause *) ();
        ignore (self#setDocument ((self#generate_j1 ((self#toXmlDoc ())))));
  ignore self [@@warning "-26-27-32"]
let jinit_overrideStoreTransformInfoObjectConfig_4 (jself : Obj.t) ((abeClientInformation_arg : AbeClientInformationInterface.abeClientInformationInterface), (transformInfoInterface : TransformInfoInterface.transformInfoInterface), (name : string), (type_ : string)) : unit =
  let self : overrideStoreTransformInfoObjectConfig = Obj.magic jself in
        (* super(...) is the inherit clause *) ();
        ignore (self#setDocument ((self#generate_j1 ((self#toXmlDoc ())))));
  ignore self [@@warning "-26-27-32"]
let () = java_register_constructor "OverrideStoreTransformInfoObjectConfig" (fun arguments -> Obj.repr (new overrideStoreTransformInfoObjectConfig (Obj.obj arguments)))
let new_overrideStoreTransformInfoObjectConfig_3 ((abeClientInformation_arg : AbeClientInformationInterface.abeClientInformationInterface), (transformInfoInterface : TransformInfoInterface.transformInfoInterface), document_arg) =
  jskip_overrideStoreTransformInfoObjectConfig := true;
  let self = new overrideStoreTransformInfoObjectConfig ((Obj.magic abeClientInformation_arg), (Obj.magic transformInfoInterface)) in
        (* super(...) is the inherit clause *) ();
        ignore (self#setDocument ((self#generate_j1 ((self#toXmlDoc ())))));
  self [@@warning "-26-27"]
let () = java_register_constructor "OverrideStoreTransformInfoObjectConfig:3" (fun arguments -> Obj.repr (new_overrideStoreTransformInfoObjectConfig_3 (Obj.obj arguments)))
let new_overrideStoreTransformInfoObjectConfig_4 ((abeClientInformation_arg : AbeClientInformationInterface.abeClientInformationInterface), (transformInfoInterface : TransformInfoInterface.transformInfoInterface), (name : string), (type_ : string)) =
  jskip_overrideStoreTransformInfoObjectConfig := true;
  let self = new overrideStoreTransformInfoObjectConfig ((Obj.magic abeClientInformation_arg), (Obj.magic transformInfoInterface)) in
        (* super(...) is the inherit clause *) ();
        ignore (self#setDocument ((self#generate_j1 ((self#toXmlDoc ())))));
  self [@@warning "-26-27"]
let () = java_register_constructor "OverrideStoreTransformInfoObjectConfig:4" (fun arguments -> Obj.repr (new_overrideStoreTransformInfoObjectConfig_4 (Obj.obj arguments)))


