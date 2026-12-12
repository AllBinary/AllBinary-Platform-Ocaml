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
(* package org.allbinary.input.automation.module.configuration *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.io.File *)
(* import java.io.FileInputStream *)
(* import java.util.HashMap *)
(* import java.util.List *)
(* import org.allbinary.data.tree.dom.document.DomDocumentHelper *)
(* import org.allbinary.input.automation.module.InputAutomationModuleData *)
(* import org.allbinary.input.automation.module.NewInputAutomationModulesData *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface *)
(* import org.w3c.dom.Document *)
(* import org.w3c.dom.Node *)
(* import org.w3c.dom.NodeList *)

let jskip_inputAutomationModuleConfigurations : bool ref = ref false
class inputAutomationModuleConfigurations () =
  object (self)
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable hashMap : java_hash_map = (Obj.magic 0)
    method hashMap = hashMap
    method set_hashMap value' = hashMap <- value'
    
    
    
    
    

    method add : 'any1. 'any1 -> unit = fun (inputAutomationModuleConfiguration) ->
        let inputAutomationModuleConfiguration = Obj.repr inputAutomationModuleConfiguration in
        begin
        ignore ((self#getHashMap ())#put (((Obj.magic inputAutomationModuleConfiguration)#getClassName ()), (Obj.magic inputAutomationModuleConfiguration)))
        end [@@warning "-20"]
    

    method remove : 'any1. 'any1 -> unit = fun (inputAutomationModuleConfiguration) ->
        let inputAutomationModuleConfiguration = Obj.repr inputAutomationModuleConfiguration in
        begin
        ignore ((self#getHashMap ())#remove (((Obj.magic inputAutomationModuleConfiguration)#getClassName ())))
        end [@@warning "-20"]
    

    method getHashMap () : java_hash_map =
        begin
        (hashMap :> java_hash_map)
        end
    

    method setHashMap ((hashMap_arg : java_hash_map)) : unit =
        begin
        hashMap <- hashMap_arg
        end

    initializer
      begin
        let jskip = !jskip_inputAutomationModuleConfigurations in jskip_inputAutomationModuleConfigurations := false;
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        ();
        if not jskip then begin ();
        (self#setHashMap ((new java_hash_map ())))
        end
      end
    method jvmBinaryClassName () = "org.allbinary.input.automation.module.configuration.InputAutomationModuleConfigurations"
  end [@@warning "-20"]
(* Java overloaded constructors: an OCaml class has one constructor *)
let jinit_inputAutomationModuleConfigurations_1 (jself : Obj.t) (inputAutomationModuleConfigurationList) : unit =
  let self : inputAutomationModuleConfigurations = Obj.magic jself in
        (self#setHashMap ((new java_hash_map ())));
        let size : int ref = ref (((Obj.magic inputAutomationModuleConfigurationList)#size ())) in ();
        let inputAutomationModuleConfiguration : InputAutomationModuleConfiguration.inputAutomationModuleConfiguration ref = ref (((Obj.magic 0) :> InputAutomationModuleConfiguration.inputAutomationModuleConfiguration)) in ();
        for index = 0 to !size - 1 do
            inputAutomationModuleConfiguration := ((Obj.magic inputAutomationModuleConfigurationList)#get (index));
            (self#add (!inputAutomationModuleConfiguration))
        done;
  ignore self [@@warning "-26-27"]
let jinit_inputAutomationModuleConfigurations_2_AbeClientInformationInterface_File (jself : Obj.t) ((abeClientInformation : AbeClientInformationInterface.abeClientInformationInterface), (file : java_file)) : unit =
  let self : inputAutomationModuleConfigurations = Obj.magic jself in
        (self#setHashMap ((new java_hash_map ())));
        let bytes : int array ref = ref ((Array.make (100000) 0)) in ();
        let idFile : java_file_input_stream ref = ref (((new java_file_input_stream (Obj.repr (file))) :> java_file_input_stream)) in ();
        let length : int ref = ref (((!idFile)#read (!bytes))) in ();
        let data : string ref = ref ((Obj.obj (java_new "String" (Obj.repr (!bytes))))) in ();
        let endIndex : int ref = ref ((java_string_last_index_of (!data) (Obj.repr ('>')))) in ();
        let document : Obj.t ref = ref ((Obj.repr (DomDocumentHelper.create_j1_String ((String.sub (!data) (0) (((!endIndex + 1)) - (0))))))) in ();
        let nodeList : Obj.t ref = ref ((Obj.repr ((Obj.magic (!document))#getElementsByTagName ((NewInputAutomationModulesData.get_nAME ()))))) in ();
        if (((Obj.magic (!nodeList))#getLength ()) > 0) then begin
            let nameNodeList : Obj.t ref = ref ((Obj.repr ((Obj.magic (!document))#getElementsByTagName ((InputAutomationModuleData.get_nAME ()))))) in ();
            ignore ((Obj.magic self#logUtil)#putF (("Number Of Module(s) Specified: " ^ java_string_of (Obj.repr (((Obj.magic (!nameNodeList))#getLength ())))), (Obj.magic self), "Contructor"));
            for index = 0 to ((Obj.magic (!nameNodeList))#getLength ()) - 1 do
                let node : Obj.t ref = ref ((Obj.repr ((Obj.magic (!nameNodeList))#item (index)))) in ();
                (self#add ((InputAutomationModuleConfiguration.new_inputAutomationModuleConfiguration_2 (abeClientInformation, (Obj.magic !node)))))
            done
        end;
  ignore self [@@warning "-26-27-32"]
let jinit_inputAutomationModuleConfigurations_2_AbeClientInformationInterface_Document (jself : Obj.t) ((abeClientInformation : AbeClientInformationInterface.abeClientInformationInterface), document) : unit =
  let self : inputAutomationModuleConfigurations = Obj.magic jself in
        (self#setHashMap ((new java_hash_map ())));
        let nameNodeList : Obj.t ref = ref ((Obj.repr ((Obj.magic document)#getElementsByTagName ((InputAutomationModuleData.get_nAME ()))))) in ();
        ignore ((Obj.magic self#logUtil)#putF (("Number Of Module(s) Specified: " ^ java_string_of (Obj.repr (((Obj.magic (!nameNodeList))#getLength ())))), (Obj.magic self), "Contructor"));
        for index = 0 to ((Obj.magic (!nameNodeList))#getLength ()) - 1 do
            let node : Obj.t ref = ref ((Obj.repr ((Obj.magic (!nameNodeList))#item (index)))) in ();
            (self#add ((InputAutomationModuleConfiguration.new_inputAutomationModuleConfiguration_2 (abeClientInformation, (Obj.magic !node)))))
        done;
  ignore self [@@warning "-26-27-32"]
let () = java_register_constructor "InputAutomationModuleConfigurations" (fun arguments -> Obj.repr (new inputAutomationModuleConfigurations (Obj.obj arguments)))
let rec new_inputAutomationModuleConfigurations_1 (inputAutomationModuleConfigurationList) =
  let self = new inputAutomationModuleConfigurations () in
        (self#setHashMap ((new java_hash_map ())));
        let size : int ref = ref (((Obj.magic inputAutomationModuleConfigurationList)#size ())) in ();
        let inputAutomationModuleConfiguration : InputAutomationModuleConfiguration.inputAutomationModuleConfiguration ref = ref (((Obj.magic 0) :> InputAutomationModuleConfiguration.inputAutomationModuleConfiguration)) in ();
        for index = 0 to !size - 1 do
            inputAutomationModuleConfiguration := ((Obj.magic inputAutomationModuleConfigurationList)#get (index));
            (self#add (!inputAutomationModuleConfiguration))
        done;
  self
let () = java_register_constructor "InputAutomationModuleConfigurations:1" (fun arguments -> Obj.repr (new_inputAutomationModuleConfigurations_1 (Obj.obj arguments)))
let new_inputAutomationModuleConfigurations_2_AbeClientInformationInterface_File ((abeClientInformation : AbeClientInformationInterface.abeClientInformationInterface), (file : java_file)) =
  let self = new inputAutomationModuleConfigurations () in
        (self#setHashMap ((new java_hash_map ())));
        let bytes : int array ref = ref ((Array.make (100000) 0)) in ();
        let idFile : java_file_input_stream ref = ref (((new java_file_input_stream (Obj.repr (file))) :> java_file_input_stream)) in ();
        let length : int ref = ref (((!idFile)#read (!bytes))) in ();
        let data : string ref = ref ((Obj.obj (java_new "String" (Obj.repr (!bytes))))) in ();
        let endIndex : int ref = ref ((java_string_last_index_of (!data) (Obj.repr ('>')))) in ();
        let document : Obj.t ref = ref ((Obj.repr (DomDocumentHelper.create_j1_String ((String.sub (!data) (0) (((!endIndex + 1)) - (0))))))) in ();
        let nodeList : Obj.t ref = ref ((Obj.repr ((Obj.magic (!document))#getElementsByTagName ((NewInputAutomationModulesData.get_nAME ()))))) in ();
        if (((Obj.magic (!nodeList))#getLength ()) > 0) then begin
            let nameNodeList : Obj.t ref = ref ((Obj.repr ((Obj.magic (!document))#getElementsByTagName ((InputAutomationModuleData.get_nAME ()))))) in ();
            ignore ((Obj.magic self#logUtil)#putF (("Number Of Module(s) Specified: " ^ java_string_of (Obj.repr (((Obj.magic (!nameNodeList))#getLength ())))), (Obj.magic self), "Contructor"));
            for index = 0 to ((Obj.magic (!nameNodeList))#getLength ()) - 1 do
                let node : Obj.t ref = ref ((Obj.repr ((Obj.magic (!nameNodeList))#item (index)))) in ();
                (self#add ((InputAutomationModuleConfiguration.new_inputAutomationModuleConfiguration_2 (abeClientInformation, (Obj.magic !node)))))
            done
        end;
  self [@@warning "-26-27"]
let new_inputAutomationModuleConfigurations_2_AbeClientInformationInterface_Document ((abeClientInformation : AbeClientInformationInterface.abeClientInformationInterface), document) =
  let self = new inputAutomationModuleConfigurations () in
        (self#setHashMap ((new java_hash_map ())));
        let nameNodeList : Obj.t ref = ref ((Obj.repr ((Obj.magic document)#getElementsByTagName ((InputAutomationModuleData.get_nAME ()))))) in ();
        ignore ((Obj.magic self#logUtil)#putF (("Number Of Module(s) Specified: " ^ java_string_of (Obj.repr (((Obj.magic (!nameNodeList))#getLength ())))), (Obj.magic self), "Contructor"));
        for index = 0 to ((Obj.magic (!nameNodeList))#getLength ()) - 1 do
            let node : Obj.t ref = ref ((Obj.repr ((Obj.magic (!nameNodeList))#item (index)))) in ();
            (self#add ((InputAutomationModuleConfiguration.new_inputAutomationModuleConfiguration_2 (abeClientInformation, (Obj.magic !node)))))
        done;
  self [@@warning "-26-27"]


