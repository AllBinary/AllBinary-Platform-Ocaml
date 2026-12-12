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
(* package org.allbinary.business.user.modules.admin.store.web.workflow.editor *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.util.HashMap *)
(* import org.allbinary.business.user.modules.User *)
(* import org.allbinary.logic.communication.http.request.session.WeblisketSessionInterface *)

let jskip_workflowEditorWebStoreAdminUser : bool ref = ref false
class workflowEditorWebStoreAdminUser () =
  object (self)
    inherit User.user () as super
    
    
    

    method validateSession : 'any1. 'any1 -> unit = fun (weblisketSession) ->
        let weblisketSession = Obj.repr weblisketSession in
        begin
        ignore (super#validateSession ((Obj.magic weblisketSession)));
        (self#updateSession ((Obj.magic weblisketSession)))
        end [@@warning "-7-20"]
    

    method updateSession : 'any1. 'any1 -> unit = fun (weblisketSession) ->
        let weblisketSession = Obj.repr weblisketSession in
        begin
        ignore ((Obj.magic weblisketSession)#setStoreName ((self#getPermissions ())))
        end [@@warning "-7-20"]

    initializer
      begin
        let jskip = !jskip_workflowEditorWebStoreAdminUser in jskip_workflowEditorWebStoreAdminUser := false;
        ();
        if not jskip then begin ();
        (* super(...) is the inherit clause *) ()
        end
      end
    method jvmBinaryClassName () = "org.allbinary.business.user.modules.admin.store.web.workflow.editor.WorkflowEditorWebStoreAdminUser"
  end
(* Java overloaded constructors: an OCaml class has one constructor *)
let jinit_workflowEditorWebStoreAdminUser_1 (jself : Obj.t) ((userHashMap : java_hash_map)) : unit =
  let self : workflowEditorWebStoreAdminUser = Obj.magic jself in
  ignore self [@@warning "-26-27-32"]
let () = java_register_constructor "WorkflowEditorWebStoreAdminUser" (fun arguments -> Obj.repr (new workflowEditorWebStoreAdminUser (Obj.obj arguments)))
let new_workflowEditorWebStoreAdminUser_1 jarguments =
  let self = new workflowEditorWebStoreAdminUser () in
  jinit_workflowEditorWebStoreAdminUser_1 (Obj.repr self) jarguments;
  self
let () = java_register_constructor "WorkflowEditorWebStoreAdminUser:1" (fun arguments -> Obj.repr (new_workflowEditorWebStoreAdminUser_1 (Obj.obj arguments)))


