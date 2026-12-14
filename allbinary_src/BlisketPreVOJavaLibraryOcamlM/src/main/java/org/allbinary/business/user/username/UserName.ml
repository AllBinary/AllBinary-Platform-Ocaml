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
(* package org.allbinary.business.user.username *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.util.HashMap *)
(* import org.allbinary.business.user.UserData *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.java.bool.BooleanFactory *)
(* import org.allbinary.logic.string.StringUtil *)
(* import org.allbinary.logic.string.StringValidationUtil *)
(* import org.allbinary.string.CommonStrings *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "UserName.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "UserName.set_instance" (fun value' -> set_instance value'; Obj.repr ())

let getValidationInfo ((aUserName : string)) : string =
        try
        begin
        if (not ((StringValidationUtil.getInstance ())#isValidRequired (aUserName, 5, (UserData.get_mAXLEN ())))) then begin
            raise (Java_return (Obj.repr ("Please enter a User Name with more than 5 characters.<br/>")))
        end;
        (StringUtil.getInstance ())#eMPTY_STRING
        end
        with Java_return value -> Obj.obj value

let () = java_register_static "UserName.getValidationInfo" (fun arguments -> Obj.repr (getValidationInfo (Obj.obj arguments)))
class userName () =
  object (self)
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable userName : string = ""
    method userName = userName
    method set_userName value' = userName <- value'
    
    
    

    method isValid_j0 () : bool =
        begin
        (try
            (self#isValid_j1 (userName))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLTAGSERROR)) then begin
                ignore ((Obj.magic logUtil)#put ("Failed to validate form", (Obj.magic self), "isUserNameValid()", e))
            end;
            false
        end)
        end
    

    method get () : string =
        begin
        userName
        end
    

    method isValid ((aUserName : string)) : bool =
        begin
        let commonStrings : CommonStrings.commonStrings ref = ref (((CommonStrings.getInstance ()) :> CommonStrings.commonStrings)) in ();
        (try
            let booleanFactory : BooleanFactory.booleanFactory ref = ref (((BooleanFactory.getInstance ()) :> BooleanFactory.booleanFactory)) in ();
            let valid : bool ref = ref ((!booleanFactory)#tRUE) in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vALIDATION)) then begin
                ignore ((Obj.magic logUtil)#putF (("UserName: " ^ aUserName), (Obj.magic self), (!commonStrings)#iS_VALID))
            end;
            if (not ((StringValidationUtil.getInstance ())#isValidRequired (aUserName, 5, (UserData.get_mAXLEN ())))) then begin
                if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vALIDATION)) then begin
                    ignore ((Obj.magic logUtil)#putF ("UserName is invalid", (Obj.magic self), (!commonStrings)#iS_VALID))
                end;
                valid := (!booleanFactory)#fALSE
            end;
            !valid
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLTAGSERROR)) then begin
                ignore ((Obj.magic logUtil)#put ("Failed to validate form", (Obj.magic self), (!commonStrings)#iS_VALID, e))
            end;
            false
        end)
        end

    method isValid_j1 ((aUserName : string)) : bool =
        begin
        let commonStrings : CommonStrings.commonStrings ref = ref (((CommonStrings.getInstance ()) :> CommonStrings.commonStrings)) in ();
        (try
            let booleanFactory : BooleanFactory.booleanFactory ref = ref (((BooleanFactory.getInstance ()) :> BooleanFactory.booleanFactory)) in ();
            let valid : bool ref = ref ((!booleanFactory)#tRUE) in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vALIDATION)) then begin
                ignore ((Obj.magic logUtil)#putF (("UserName: " ^ aUserName), (Obj.magic self), (!commonStrings)#iS_VALID))
            end;
            if (not ((StringValidationUtil.getInstance ())#isValidRequired (aUserName, 5, (UserData.get_mAXLEN ())))) then begin
                if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vALIDATION)) then begin
                    ignore ((Obj.magic logUtil)#putF ("UserName is invalid", (Obj.magic self), (!commonStrings)#iS_VALID))
                end;
                valid := (!booleanFactory)#fALSE
            end;
            !valid
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLTAGSERROR)) then begin
                ignore ((Obj.magic logUtil)#put ("Failed to validate form", (Obj.magic self), (!commonStrings)#iS_VALID, e))
            end;
            false
        end)
        end

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.business.user.username.UserName"
  end [@@warning "-20"]
(* Java overloaded constructors: an OCaml class has one constructor *)
let jinit_userName_1 (jself : Obj.t) ((hashMap : java_hash_map)) : unit =
  let self : userName = Obj.magic jself in
        self#set_userName ((Obj.magic (hashMap#get ((UserData.get_uSERNAME ())))));
  ignore self [@@warning "-26-27"]
let () = java_register_constructor "UserName" (fun arguments -> Obj.repr (new userName (Obj.obj arguments)))
let rec new_userName_1 ((hashMap : java_hash_map)) =
  let self = new userName () in
        self#set_userName ((Obj.magic (hashMap#get ((UserData.get_uSERNAME ())))));
  self
let () = java_register_constructor "UserName:1" (fun arguments -> Obj.repr (new_userName_1 (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "UserName.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new userName ())))


