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
(* package org.allbinary.logic.visual.transform.generator *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.util.BasicArrayList *)
(* import org.allbinary.util.BasicArrayListD *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.string.StringMaker *)
(* import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface *)
(* import org.allbinary.logic.visual.transform.info.TransformInfoDomNode *)
(* import org.allbinary.logic.visual.transform.info.TransformInfoInterface *)
(* import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigInterface *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "TransformsGeneratorUtil.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "TransformsGeneratorUtil.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class transformsGeneratorUtil () =
  object (self)
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    
    

    method generateComponentsFromObjectConfig_j3 : 'any1 'any2. 'any1 * 'any2 * string -> string = fun (abeClientInformation, transformInfoInterface, (group : string)) ->
        let abeClientInformation = Obj.repr abeClientInformation in
        let transformInfoInterface = Obj.repr transformInfoInterface in
        begin
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
            ignore ((Obj.magic logUtil)#putF (("Started Group: " ^ group), (Obj.magic self), "generateComponentsFromObjectConfig(2)"))
        end;
        let transformInfoObjectConfigInterface : TransformInfoObjectConfigInterface.transformInfoObjectConfigInterface ref = ref ((((Obj.magic transformInfoInterface)#getObjectConfigInterface ()) :> TransformInfoObjectConfigInterface.transformInfoObjectConfigInterface)) in ();
        let result : string ref = ref ((self#generateComponentsFromObjectConfig_j4 ((Obj.magic abeClientInformation), !transformInfoObjectConfigInterface, (Obj.magic transformInfoInterface), group))) in ();
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
            ignore ((Obj.magic logUtil)#putF (("End Group: " ^ group), (Obj.magic self), "generateComponentsFromObjectConfig(2)"))
        end;
        !result
        end [@@warning "-20"]
    

    method generateComponentsFromObjectConfig : 'any1 'any2 'any3. 'any1 * 'any2 * 'any3 * string -> string = fun (abeClientInformation, transformInfoObjectConfigInterface, transformInfoInterface, (group : string)) ->
        let abeClientInformation = Obj.repr abeClientInformation in
        let transformInfoObjectConfigInterface = Obj.repr transformInfoObjectConfigInterface in
        let transformInfoInterface = Obj.repr transformInfoInterface in
        begin
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
            ignore ((Obj.magic logUtil)#putF (("Started Group: " ^ group), (Obj.magic self), "generateComponentsFromObjectConfig()"))
        end;
        let transformInfoObjectConfigComponentVector : BasicArrayList.basicArrayList ref = ref ((((Obj.magic transformInfoObjectConfigInterface)#getTransformsGroup (group)) :> BasicArrayList.basicArrayList)) in ();
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
            let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
            ignore ((!stringBuffer)#append ("Processing "));
            ignore ((!stringBuffer)#appendint (((!transformInfoObjectConfigComponentVector)#size ())));
            ignore ((!stringBuffer)#append (" Components Group: "));
            ignore ((!stringBuffer)#append (group));
            ignore ((Obj.magic logUtil)#putF ((java_string_of (Obj.repr (!stringBuffer))), (Obj.magic self), "generateComponentsFromObjectConfig()"))
        end;
        if (((!transformInfoObjectConfigComponentVector)#size ()) < 1) then begin
            raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr ("No Pages Generated For Template.")))
        end;
        let size : int ref = ref (((!transformInfoObjectConfigComponentVector)#size ())) in ();
        for index = 0 to !size - 1 do
            let transformInfoObjectConfigComponent : TransformInfoDomNode.transformInfoDomNode ref = ref (((Obj.magic ((!transformInfoObjectConfigComponentVector)#get (index))) :> TransformInfoDomNode.transformInfoDomNode)) in ();
            ignore ((TransformGeneratorUtil.getInstance ())#generate_j3_AbeClientInformationInterface_TransformInfoDomNode_TransformInfoInterface ((Obj.magic abeClientInformation), !transformInfoObjectConfigComponent, (Obj.magic transformInfoInterface)))
        done;
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
            ignore ((Obj.magic logUtil)#putF (("Done Group: " ^ group), (Obj.magic self), "generateComponentsFromObjectConfig()"))
        end;
        let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
        ignore ((!stringBuffer)#append ("<!-- Generated all template views successfully for View: "));
        ignore ((!stringBuffer)#append (((Obj.magic transformInfoInterface)#getName ())));
        ignore ((!stringBuffer)#append ("-->"));
        (java_string_of (Obj.repr (!stringBuffer)))
        end [@@warning "-20"]

    method generateComponentsFromObjectConfig_j4 : 'any1 'any2 'any3. 'any1 * 'any2 * 'any3 * string -> string = fun (abeClientInformation, transformInfoObjectConfigInterface, transformInfoInterface, (group : string)) ->
        let abeClientInformation = Obj.repr abeClientInformation in
        let transformInfoObjectConfigInterface = Obj.repr transformInfoObjectConfigInterface in
        let transformInfoInterface = Obj.repr transformInfoInterface in
        begin
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
            ignore ((Obj.magic logUtil)#putF (("Started Group: " ^ group), (Obj.magic self), "generateComponentsFromObjectConfig()"))
        end;
        let transformInfoObjectConfigComponentVector : BasicArrayList.basicArrayList ref = ref ((((Obj.magic transformInfoObjectConfigInterface)#getTransformsGroup (group)) :> BasicArrayList.basicArrayList)) in ();
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
            let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
            ignore ((!stringBuffer)#append ("Processing "));
            ignore ((!stringBuffer)#appendint (((!transformInfoObjectConfigComponentVector)#size ())));
            ignore ((!stringBuffer)#append (" Components Group: "));
            ignore ((!stringBuffer)#append (group));
            ignore ((Obj.magic logUtil)#putF ((java_string_of (Obj.repr (!stringBuffer))), (Obj.magic self), "generateComponentsFromObjectConfig()"))
        end;
        if (((!transformInfoObjectConfigComponentVector)#size ()) < 1) then begin
            raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr ("No Pages Generated For Template.")))
        end;
        let size : int ref = ref (((!transformInfoObjectConfigComponentVector)#size ())) in ();
        for index = 0 to !size - 1 do
            let transformInfoObjectConfigComponent : TransformInfoDomNode.transformInfoDomNode ref = ref (((Obj.magic ((!transformInfoObjectConfigComponentVector)#get (index))) :> TransformInfoDomNode.transformInfoDomNode)) in ();
            ignore ((TransformGeneratorUtil.getInstance ())#generate_j3_AbeClientInformationInterface_TransformInfoDomNode_TransformInfoInterface ((Obj.magic abeClientInformation), !transformInfoObjectConfigComponent, (Obj.magic transformInfoInterface)))
        done;
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
            ignore ((Obj.magic logUtil)#putF (("Done Group: " ^ group), (Obj.magic self), "generateComponentsFromObjectConfig()"))
        end;
        let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
        ignore ((!stringBuffer)#append ("<!-- Generated all template views successfully for View: "));
        ignore ((!stringBuffer)#append (((Obj.magic transformInfoInterface)#getName ())));
        ignore ((!stringBuffer)#append ("-->"));
        (java_string_of (Obj.repr (!stringBuffer)))
        end [@@warning "-20"]

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.visual.transform.generator.TransformsGeneratorUtil"
  end [@@warning "-20"]
let () = java_register_constructor "TransformsGeneratorUtil" (fun arguments -> Obj.repr (new transformsGeneratorUtil (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "TransformsGeneratorUtil.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new transformsGeneratorUtil ())))


