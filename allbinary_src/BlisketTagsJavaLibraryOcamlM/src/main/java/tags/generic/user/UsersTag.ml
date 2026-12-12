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
(* package tags.generic.user *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import javax.servlet.jsp.JspTagException *)
(* import org.allbinary.business.user.role.UserRoleData *)
(* import org.allbinary.logic.communication.http.request.AbResponseHandler *)
(* import tags.StoreValidationTransformTag *)
(* import org.allbinary.globals.GLOBALS2 *)

class usersTag () =
  object (self)
    inherit StoreValidationTransformTag.storeValidationTransformTag () as super
    val mutable role : string = ""
    method role = role
    method set_role value' = role <- value'
    
    

    method setRole ((value : string)) : unit =
        begin
        role <- value
        end [@@warning "-7"]
    

    method doStartTag () : int =
        try
        begin
        (try
            ignore (self#setName ("Generic Users View"));
            ignore (self#setObjectFile ("views.generic.user.UsersValidationView"));
            if ((Obj.repr ((self#getCommand ()))) != (Obj.repr ((Obj.magic 0)))) then begin
                ignore ((self#getPropertiesHashMap ())#put ((UserRoleData.get_nAME ()), role));
                if (((self#getCommand ())#compareTo ((GLOBALS2.get_vIEW ()))) == 0) then begin
                    ()
                end else begin
                    raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr (("No Such View Command: " ^ java_string_of (Obj.repr ((self#getCommand ())))))))
                end;
                raise (Java_return (Obj.repr ((super#doStartTag ()))))
            end;
            raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr ("Command Null")))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            ignore (AbResponseHandler.sendJspTagRedirect ((self#pageContext), e));
            sKIP_BODY
        end)
        end
        with Java_return value -> Obj.obj value [@@warning "-7"]

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "tags.generic.user.UsersTag"
  end
let () = java_register_constructor "UsersTag" (fun arguments -> Obj.repr (new usersTag (Obj.obj arguments)))


