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
(* package org.allbinary.business.user *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.util.HashMap *)
(* import javax.servlet.http.HttpServletRequest *)
(* import org.allbinary.business.user.modules.User *)
(* import org.allbinary.business.user.role.UserRoleData *)
(* import org.allbinary.logic.communication.http.request.RequestParams *)
(* import org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface *)
(* import org.allbinary.logic.visual.transform.info.TransformInfoInterface *)


let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((new User.user ())))
        end
and getInstance_j0 : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((new User.user ())))
        end

and getInstance_j1 : 'any1 'return. 'any1 -> 'return = fun (transformInfoInterface) ->
        let transformInfoInterface = Obj.repr transformInfoInterface in
        begin
        let httpTransformInfoInterface : TransformInfoHttpInterface.transformInfoHttpInterface ref = ref (((Obj.magic (Obj.magic transformInfoInterface)) :> TransformInfoHttpInterface.transformInfoHttpInterface)) in ();
        let httpServletRequest : Obj.t ref = ref ((Obj.repr (Obj.magic (((!httpTransformInfoInterface)#getPageContext ())#getRequest ())))) in ();
        let hashMap : java_hash_map ref = ref ((((RequestParams.new_requestParams_1_HttpServletRequest ((Obj.magic !httpServletRequest)))#toHashMap ()) :> java_hash_map)) in ();
        let role : string ref = ref ((Obj.magic (((!httpTransformInfoInterface)#getPropertiesHashMap ())#get ((UserRoleData.get_nAME ()))))) in ();
        ignore ((!hashMap)#put ((UserRoleData.get_nAME ()), !role));
        (Obj.magic ((CreateUserFactory.getInstance (!hashMap))))
        end [@@warning "-20"]

and getInstance_j2 : 'any1 'return. 'any1 * java_hash_map -> 'return = fun (httpServletRequest, (propertiesHashMap : java_hash_map)) ->
        let httpServletRequest = Obj.repr httpServletRequest in
        try
        begin
        if ((Obj.repr (propertiesHashMap)) != (Obj.repr ((Obj.magic 0)))) then begin
            let requestHashMap : java_hash_map ref = ref ((((RequestParams.new_requestParams_1_HttpServletRequest ((Obj.magic httpServletRequest)))#toHashMap ()) :> java_hash_map)) in ();
            let roleString : string ref = ref ((Obj.magic (propertiesHashMap#get ((UserRoleData.get_nAME ()))))) in ();
            ignore ((!requestHashMap)#put ((UserRoleData.get_nAME ()), !roleString));
            raise (Java_return (Obj.repr ((CreateUserFactory.getInstance (!requestHashMap)))))
        end else begin
            raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr ("Null HashMap")))
        end
        end
        with Java_return value -> Obj.obj value [@@warning "-20"]

let () = java_register_static "NewUserFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))
let () = java_register_static "NewUserFactory.getInstance_j0" (fun arguments -> Obj.repr (getInstance_j0 (Obj.obj arguments)))
let () = java_register_static "NewUserFactory.getInstance_j1" (fun arguments -> Obj.repr (getInstance_j1 (Obj.obj arguments)))
let () = java_register_static "NewUserFactory.getInstance_j2" (fun arguments -> Obj.repr (getInstance_j2 (Obj.obj arguments)))
class newUserFactory () =
  object
    

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.business.user.NewUserFactory"
  end
let () = java_register_constructor "NewUserFactory" (fun arguments -> Obj.repr (new newUserFactory (Obj.obj arguments)))


