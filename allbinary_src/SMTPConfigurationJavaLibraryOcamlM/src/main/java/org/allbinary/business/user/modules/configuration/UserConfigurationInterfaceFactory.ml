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
(* package org.allbinary.business.user.modules.configuration *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.business.user.role.UserRole *)
(* import org.allbinary.data.tree.dom.DomSearchHelper *)
(* import org.allbinary.data.tree.dom.document.DomDocumentHelper *)
(* import org.allbinary.globals.FREEBLISKET_PATH_GLOBALS *)
(* import org.allbinary.globals.URLGLOBALS *)
(* import org.allbinary.logic.control.crypt.file.CryptFileReader *)
(* import org.allbinary.logic.io.path.AbPath *)
(* import org.allbinary.logic.io.path.AbPathData *)
(* import org.w3c.dom.Document *)
(* import org.w3c.dom.Node *)

let configurationName : string = "DefaultUserConfiguration"
let get_configurationName () = configurationName
let () = java_register_static "UserConfigurationInterfaceFactory.get_configurationName" (fun _ -> Obj.repr (get_configurationName ()))

let getInstance : 'any1 'return. 'any1 -> 'return = fun (document) ->
        let document = Obj.repr document in
        begin
        let configurationNode : Obj.t ref = ref ((Obj.repr (DomSearchHelper.getNode ((UserConfigurationData.get_nAME ()), ((Obj.magic document)#getChildNodes ()))))) in ();
        (Obj.magic ((Obj.magic ((UserConfigurationView.new_userConfigurationView_1_Node ((Obj.magic !configurationNode)))#getUserConfigurationInterface ()))))
        end [@@warning "-20"]
and getInstance_j1 : 'any1 'return. 'any1 -> 'return = fun (document) ->
        let document = Obj.repr document in
        begin
        let configurationNode : Obj.t ref = ref ((Obj.repr (DomSearchHelper.getNode ((UserConfigurationData.get_nAME ()), ((Obj.magic document)#getChildNodes ()))))) in ();
        (Obj.magic ((Obj.magic ((UserConfigurationView.new_userConfigurationView_1_Node ((Obj.magic !configurationNode)))#getUserConfigurationInterface ()))))
        end [@@warning "-20"]
and getInstance_j1_Document : 'any1 'return. 'any1 -> 'return = fun (document) ->
        let document = Obj.repr document in
        begin
        let configurationNode : Obj.t ref = ref ((Obj.repr (DomSearchHelper.getNode ((UserConfigurationData.get_nAME ()), ((Obj.magic document)#getChildNodes ()))))) in ();
        (Obj.magic ((Obj.magic ((UserConfigurationView.new_userConfigurationView_1_Node ((Obj.magic !configurationNode)))#getUserConfigurationInterface ()))))
        end [@@warning "-20"]

and getInstance_j0 : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((new UserConfiguration.userConfiguration ())))
        end

let () = java_register_static "UserConfigurationInterfaceFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))
let () = java_register_static "UserConfigurationInterfaceFactory.getInstance_j1" (fun arguments -> Obj.repr (getInstance_j1 (Obj.obj arguments)))
let () = java_register_static "UserConfigurationInterfaceFactory.getInstance_j1_Document" (fun arguments -> Obj.repr (getInstance_j1_Document (Obj.obj arguments)))
let () = java_register_static "UserConfigurationInterfaceFactory.getInstance_j0" (fun arguments -> Obj.repr (getInstance_j0 (Obj.obj arguments)))
class userConfigurationInterfaceFactory () =
  object
    

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.business.user.modules.configuration.UserConfigurationInterfaceFactory"
  end
let () = java_register_constructor "UserConfigurationInterfaceFactory" (fun arguments -> Obj.repr (new userConfigurationInterfaceFactory (Obj.obj arguments)))

let rec getInstance_j1_UserRole : 'any1 'return. 'any1 -> 'return = fun (userRole) ->
        let userRole = Obj.repr userRole in
        begin
        let abPath : AbPath.abPath ref = ref (((new AbPath.abPath (((URLGLOBALS.getMainPath ()) ^ java_string_of (Obj.repr ((FREEBLISKET_PATH_GLOBALS.getInstance ())#uSERCONFIGURATIONPATH))), (((java_string_of (Obj.repr (configurationName)) ^ (java_string_of (Obj.repr (Obj.magic userRole)))) ^ (Obj.magic (java_call_static "AbPathData.getInstance" (Obj.repr ())))#eXTENSION_SEP) ^ (UserConfigurationData.get_uNCRYPTED_EXTENSION ())))) :> AbPath.abPath)) in ();
        let documentString : string ref = ref (((Obj.obj (java_new "CryptFileReader" (Obj.repr ((UserConfigurationData.get_uNCRYPTED_EXTENSION ()), (UserConfigurationData.get_eNCRYPTED_EXTENSION ())))))#get (!abPath))) in ();
        let document : Obj.t ref = ref ((Obj.repr (DomDocumentHelper.create_j1_String (!documentString)))) in ();
        (Obj.magic ((getInstance_j1_Document ((Obj.magic !document)))))
        end [@@warning "-20"]
let () = java_register_static "UserConfigurationInterfaceFactory.getInstance_j1_UserRole" (fun arguments -> Obj.repr (getInstance_j1_UserRole (Obj.obj arguments)))


