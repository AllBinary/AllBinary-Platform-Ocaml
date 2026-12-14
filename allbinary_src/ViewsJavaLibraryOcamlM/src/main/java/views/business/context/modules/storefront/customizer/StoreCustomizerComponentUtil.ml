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
(* package views.business.context.modules.storefront.customizer *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.util.BasicArrayList *)
(* import org.allbinary.util.BasicArrayListD *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.string.StringUtil *)
(* import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface *)
(* import org.allbinary.logic.visual.transform.generator.TransformGeneratorUtil *)
(* import org.allbinary.logic.visual.transform.info.TransformInfo *)
(* import org.allbinary.logic.visual.transform.info.TransformInfoInterface *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "StoreCustomizerComponentUtil.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "StoreCustomizerComponentUtil.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class storeCustomizerComponentUtil () =
  object (self)
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    
    

    method generate_j2 : 'any1 'any2. 'any1 * 'any2 -> string = fun (abeClientInformation, transformInfoInterface) ->
        let abeClientInformation = Obj.repr abeClientInformation in
        let transformInfoInterface = Obj.repr transformInfoInterface in
        begin
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
            ignore ((Obj.magic logUtil)#putF (("Generating Modified Views For: " ^ ((Obj.magic transformInfoInterface)#getName ())), (Obj.magic self), "generateModifiedViews()"))
        end;
        let customizerUtil : CustomizerUtil.customizerUtil ref = ref (((CustomizerUtil.getInstance ()) :> CustomizerUtil.customizerUtil)) in ();
        let allCustomizedViews : BasicArrayList.basicArrayList ref = ref ((((!customizerUtil)#getTransformInfoObjectConfigGroupComponentNodes ((Obj.magic transformInfoInterface))) :> BasicArrayList.basicArrayList)) in ();
        let size : int ref = ref (((!allCustomizedViews)#size ())) in ();
        for index = 0 to !size - 1 do
            let nextTransformInfoInterface : TransformInfo.transformInfo ref = ref (((Obj.magic ((!allCustomizedViews)#get (index))) :> TransformInfo.transformInfo)) in ();
            let allViewsToBeModified : BasicArrayList.basicArrayList ref = ref ((((!customizerUtil)#getTransformInfoObjectConfigComponentNodesToCustomize ((Obj.magic transformInfoInterface), !nextTransformInfoInterface)) :> BasicArrayList.basicArrayList)) in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
                ignore ((Obj.magic logUtil)#putF (("View or component that was modified by a Customizer: " ^ ((!nextTransformInfoInterface)#getName ())), (Obj.magic self), "generateModifiedViews()"))
            end;
            ignore (self#generate_j3 ((Obj.magic abeClientInformation), (Obj.magic transformInfoInterface), !allViewsToBeModified))
        done;
        (StringUtil.getInstance ())#eMPTY_STRING
        end [@@warning "-20"]
    

    method generate : 'any1 'any2 'any3. 'any1 * 'any2 * 'any3 -> unit = fun (abeClientInformation, transformInfoInterface, allViewsToBeModifiedVector) ->
        let abeClientInformation = Obj.repr abeClientInformation in
        let transformInfoInterface = Obj.repr transformInfoInterface in
        let allViewsToBeModifiedVector = Obj.repr allViewsToBeModifiedVector in
        begin
        let customizerUtil : CustomizerUtil.customizerUtil ref = ref (((CustomizerUtil.getInstance ()) :> CustomizerUtil.customizerUtil)) in ();
        let size : int ref = ref (((Obj.magic allViewsToBeModifiedVector)#size ())) in ();
        for index = 0 to !size - 1 do
            let nextTransformInfoInterface : TransformInfo.transformInfo ref = ref (((Obj.magic ((Obj.magic allViewsToBeModifiedVector)#get (index))) :> TransformInfo.transformInfo)) in ();
            let specifiedTransformInfoInterface : TransformInfoInterface.transformInfoInterface ref = ref ((((!customizerUtil)#getTransformInfoInterfaceToCustomize ((Obj.magic transformInfoInterface), !nextTransformInfoInterface)) :> TransformInfoInterface.transformInfoInterface)) in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
                ignore ((Obj.magic logUtil)#putF (("Retrieved: " ^ ((!specifiedTransformInfoInterface)#getName ())), (Obj.magic self), "generateModifiedViews()"))
            end;
            ignore ((TransformGeneratorUtil.getInstance ())#generate ((Obj.magic abeClientInformation), !nextTransformInfoInterface, !specifiedTransformInfoInterface))
        done
        end [@@warning "-20"]

    method generate_j3 : 'any1 'any2 'any3. 'any1 * 'any2 * 'any3 -> unit = fun (abeClientInformation, transformInfoInterface, allViewsToBeModifiedVector) ->
        let abeClientInformation = Obj.repr abeClientInformation in
        let transformInfoInterface = Obj.repr transformInfoInterface in
        let allViewsToBeModifiedVector = Obj.repr allViewsToBeModifiedVector in
        begin
        let customizerUtil : CustomizerUtil.customizerUtil ref = ref (((CustomizerUtil.getInstance ()) :> CustomizerUtil.customizerUtil)) in ();
        let size : int ref = ref (((Obj.magic allViewsToBeModifiedVector)#size ())) in ();
        for index = 0 to !size - 1 do
            let nextTransformInfoInterface : TransformInfo.transformInfo ref = ref (((Obj.magic ((Obj.magic allViewsToBeModifiedVector)#get (index))) :> TransformInfo.transformInfo)) in ();
            let specifiedTransformInfoInterface : TransformInfoInterface.transformInfoInterface ref = ref ((((!customizerUtil)#getTransformInfoInterfaceToCustomize ((Obj.magic transformInfoInterface), !nextTransformInfoInterface)) :> TransformInfoInterface.transformInfoInterface)) in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
                ignore ((Obj.magic logUtil)#putF (("Retrieved: " ^ ((!specifiedTransformInfoInterface)#getName ())), (Obj.magic self), "generateModifiedViews()"))
            end;
            ignore ((TransformGeneratorUtil.getInstance ())#generate ((Obj.magic abeClientInformation), !nextTransformInfoInterface, !specifiedTransformInfoInterface))
        done
        end [@@warning "-20"]

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        ();
        ()
      end
    method jvmBinaryClassName () = "views.business.context.modules.storefront.customizer.StoreCustomizerComponentUtil"
  end [@@warning "-20"]
let () = java_register_constructor "StoreCustomizerComponentUtil" (fun arguments -> Obj.repr (new storeCustomizerComponentUtil (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "StoreCustomizerComponentUtil.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new storeCustomizerComponentUtil ())))


