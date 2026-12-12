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
(* package tags.admin *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import javax.servlet.jsp.JspTagException *)
(* import org.allbinary.logic.communication.http.request.AbResponseHandler *)
(* import tags.StoreValidationTransformTag *)
(* import org.allbinary.globals.GLOBALS2 *)

class workFlowsTag () =
  object (self)
    inherit StoreValidationTransformTag.storeValidationTransformTag () as super
    
    

    method doStartTag () : int =
        try
        begin
        (try
            if ((Obj.repr ((self#getCommand ()))) != (Obj.repr ((Obj.magic 0)))) then begin
                if (((self#getCommand ())#compareTo ((GLOBALS2.get_nEW ()))) == 0) then begin
                    ignore (self#setName ("New WorkFlow View"));
                    ignore (self#setObjectFile ("views.admin.workflow.NewView"))
                end else if (((self#getCommand ())#compareTo ((self#commonStrings)#iNSERT)) == 0) then begin
                    ignore (self#setName ("Add Validation WorkFlow View"));
                    ignore (self#setObjectFile ("views.admin.workflow.AddValidationView"))
                end else if (((self#getCommand ())#compareTo ((GLOBALS2.get_vIEW ()))) == 0) then begin
                    ignore (self#setName ("Validation WorkFlow View"));
                    ignore (self#setObjectFile ("views.admin.workflow.WorkflowsValidationView"))
                end else if (((self#getCommand ())#compareTo ((GLOBALS2.get_eDIT ()))) == 0) then begin
                    ignore (self#setName ("Validation WorkFlow View"));
                    ignore (self#setObjectFile ("views.admin.workflow.EditValidationView"))
                end else if (((self#getCommand ())#compareTo ((self#commonStrings)#uPDATE)) == 0) then begin
                    ignore (self#setName ("Update Validation WorkFlow View"));
                    ignore (self#setObjectFile ("views.admin.workflow.UpdateValidationView"))
                end else if (((self#getCommand ())#compareTo ((self#commonStrings)#dELETE)) == 0) then begin
                    ignore (self#setName ("Delete Validation WorkFlow View"));
                    ignore (self#setObjectFile ("views.admin.workflow.DeleteValidationView"))
                end else if (((self#getCommand ())#compareTo ((GLOBALS2.get_bACKUP ()))) == 0) then begin
                    raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr ("View not implemented")))
                end else if (((self#getCommand ())#compareTo ((GLOBALS2.get_rESTORE ()))) == 0) then begin
                    raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr ("View not implemented")))
                end else if (((self#getCommand ())#compareTo ((self#commonStrings)#dROP)) == 0) then begin
                    raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr ("View not implemented")))
                end else if (((self#getCommand ())#compareTo ((self#commonStrings)#cREATE)) == 0) then begin
                    raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr ("View not implemented")))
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
    method jvmBinaryClassName () = "tags.admin.WorkFlowsTag"
  end
let () = java_register_constructor "WorkFlowsTag" (fun arguments -> Obj.repr (new workFlowsTag (Obj.obj arguments)))


