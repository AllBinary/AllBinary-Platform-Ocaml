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
(* package admin.taghelpers *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.util.HashMap *)
(* import javax.servlet.http.HttpServletRequest *)
(* import javax.servlet.jsp.PageContext *)
(* import org.allbinary.business.installer.Portion *)
(* import org.allbinary.business.user.commerce.money.payment.PaymentFactory *)
(* import org.allbinary.business.user.commerce.money.payment.PaymentInterface *)
(* import org.allbinary.data.tables.user.commerce.money.payment.PaymentEntity *)
(* import org.allbinary.data.tables.user.commerce.money.payment.PaymentEntityFactory *)
(* import org.allbinary.logic.communication.http.request.session.WeblisketSession *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.communication.sql.AbSqlTableUtil *)
(* import org.allbinary.logic.system.security.licensing.LicensingException *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

class paymentHelper ((hashMap : java_hash_map), pageContext) =
  object (self)
    inherit Table.table ()
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable weblisketSession : WeblisketSession.weblisketSession = (Obj.magic 0)
    method weblisketSession = weblisketSession
    method set_weblisketSession value' = weblisketSession <- value'
    val mutable request : Obj.t = Obj.repr 0
    method request : 'r. 'r = Obj.magic request
    method set_request : 'v. 'v -> unit = fun value' -> request <- Obj.repr value'
    val mutable value : string = ""
    method value = value
    method set_value value' = value <- value'
    val mutable portion : Portion.portion = (Obj.magic 0)
    method portion = portion
    method set_portion value' = portion <- value'
    
    

    method getFormData () : unit =
        begin
        value <- ((Obj.magic request)#getParameter ("VALUE"))
        end [@@warning "-7"]
    

    method insert () : string =
        begin
        (try
            let success : string ref = ref ("Successfully Added Payment") in ();
            let paymentEntity : PaymentEntity.paymentEntity ref = ref ((((PaymentEntityFactory.getInstance ())#getPaymentEntityInstance ()) :> PaymentEntity.paymentEntity)) in ();
            let paymentInterface : PaymentInterface.paymentInterface ref = ref (((PaymentFactory.getInstance ((Obj.magic request))) :> PaymentInterface.paymentInterface)) in ();
            ignore ((!paymentEntity)#add ((weblisketSession#getUserName ()), !paymentInterface));
            ignore ((!paymentEntity)#setDefault ((weblisketSession#getUserName ()), (Obj.obj (java_new "Integer" (Obj.repr (((!paymentEntity)#getLastId ((weblisketSession#getUserName ())))))))));
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLTAGS)) then begin
                ignore ((Obj.magic logUtil)#putF (!success, (Obj.magic self), "addPayment()"))
            end;
            !success
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            let error : string ref = ref ("Failed to add Payment") in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLTAGSERROR)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#eXCEPTION, (Obj.magic self), "addPayment()", e))
            end;
            !error
        end)
        end [@@warning "-7"]
    

    method select () : string =
        begin
        (try
            let success : string ref = ref ("Successfully Selected Payment") in ();
            let paymentEntity : PaymentEntity.paymentEntity ref = ref ((((PaymentEntityFactory.getInstance ())#getPaymentEntityInstance ()) :> PaymentEntity.paymentEntity)) in ();
            ignore ((!paymentEntity)#setDefault ((weblisketSession#getUserName ()), (Obj.obj (java_new "Integer" (Obj.repr (value))))));
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLTAGS)) then begin
                ignore ((Obj.magic logUtil)#putF (!success, (Obj.magic self), "selectPayment()"))
            end;
            !success
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            let error : string ref = ref ("Failed to select Payment") in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLTAGSERROR)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#eXCEPTION, (Obj.magic self), "selectPayment()", e))
            end;
            !error
        end)
        end [@@warning "-7"]
    

    method delete () : string =
        begin
        (try
            let success : string ref = ref ("Successfully Removed Payment") in ();
            let paymentEntity : PaymentEntity.paymentEntity ref = ref ((((PaymentEntityFactory.getInstance ())#getPaymentEntityInstance ()) :> PaymentEntity.paymentEntity)) in ();
            ignore ((!paymentEntity)#remove ((weblisketSession#getUserName ()), (Obj.obj (java_new "Integer" (Obj.repr (value))))));
            let paymentInterface : PaymentInterface.paymentInterface ref = ref ((((!paymentEntity)#getDefault ((weblisketSession#getUserName ()))) :> PaymentInterface.paymentInterface)) in ();
            if ((Obj.repr (!paymentInterface)) == (Obj.repr ((Obj.magic 0)))) then begin
                ignore ((!paymentEntity)#setDefault ((weblisketSession#getUserName ()), (Obj.obj (java_new "Integer" (Obj.repr (((!paymentEntity)#getLastId ((weblisketSession#getUserName ())))))))))
            end;
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLTAGS)) then begin
                ignore ((Obj.magic logUtil)#putF (!success, (Obj.magic self), "removePayment()"))
            end;
            !success
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            let error : string ref = ref ("Failed to remove Payment") in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLTAGSERROR)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#eXCEPTION, (Obj.magic self), "removePayment()", e))
            end;
            !error
        end)
        end [@@warning "-7"]
    

    method drop () : string =
        begin
        (try
            let paymentEntity : PaymentEntity.paymentEntity ref = ref ((((PaymentEntityFactory.getInstance ())#getPaymentEntityInstance ()) :> PaymentEntity.paymentEntity)) in ();
            let success : string ref = ref (((!paymentEntity)#dropTable ())) in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLTAGS)) then begin
                ignore ((Obj.magic logUtil)#putF (!success, (Obj.magic self), (self#commonStrings)#dROP))
            end;
            !success
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            let error : string ref = ref ("Failed to drop Admin table") in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLTAGSERROR)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#eXCEPTION, (Obj.magic self), (self#commonStrings)#dROP, e))
            end;
            !error
        end)
        end [@@warning "-7"]
    

    method create () : string =
        begin
        (try
            let paymentEntity : PaymentEntity.paymentEntity ref = ref ((((PaymentEntityFactory.getInstance ())#getPaymentEntityInstance ()) :> PaymentEntity.paymentEntity)) in ();
            let success : string ref = ref (((!paymentEntity)#createTable_j0 ())) in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLTAGS)) then begin
                ignore ((Obj.magic logUtil)#putF (!success, (Obj.magic self), "create()"))
            end;
            !success
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            let error : string ref = ref ("Failed to create user table") in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLTAGSERROR)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#eXCEPTION, (Obj.magic self), "create()", e))
            end;
            !error
        end)
        end [@@warning "-7"]
    

    method restore () : string =
        begin
        (try
            let success : string ref = ref ("Restore Successful") in ();
            let result : string ref = ref (((Obj.magic (Allbinary_java_null.java_non_null "AbSqlTableUtil.getInstance" (java_call_static "AbSqlTableUtil.getInstance" (Obj.repr ()))))#restoreTable (((PaymentEntityFactory.getInstance ())#getPaymentEntityInstance ()), portion))) in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLTAGS)) then begin
                ignore ((Obj.magic logUtil)#putF (!success, (Obj.magic self), "restore()"))
            end;
            !result
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            let error : string ref = ref ("Failed to restore backup") in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLTAGSERROR)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#eXCEPTION, (Obj.magic self), "restore()", e))
            end;
            !error
        end)
        end [@@warning "-7"]
    

    method backup () : string =
        begin
        (try
            let success : string ref = ref ("Backup Successful") in ();
            let result : string ref = ref (((Obj.magic (Allbinary_java_null.java_non_null "AbSqlTableUtil.getInstance" (java_call_static "AbSqlTableUtil.getInstance" (Obj.repr ()))))#backupTable (((PaymentEntityFactory.getInstance ())#getPaymentEntityInstance ())))) in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLTAGS)) then begin
                ignore ((Obj.magic logUtil)#putF (!success, (Obj.magic self), "backup()"))
            end;
            !result
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            let error : string ref = ref ("Failed to make backup") in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLTAGSERROR)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#eXCEPTION, (Obj.magic self), "backup()", e))
            end;
            !error
        end)
        end [@@warning "-7"]
    

    method update () : string =
        begin
        (Obj.magic commonStrings)#nOT_IMPLEMENTED
        end [@@warning "-7"]

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        ();
        request <- Obj.repr ((Obj.magic ((Obj.magic pageContext)#getRequest ())));
        weblisketSession <- (WeblisketSession.new_weblisketSession_2_HashMap_PageContext (hashMap, pageContext));
        portion <- (new Portion.portion (hashMap));
        (self#getFormData ())
      end
    method jvmBinaryClassName () = "admin.taghelpers.PaymentHelper"
  end [@@warning "-20"]
let () = java_register_constructor "PaymentHelper" (fun arguments -> Obj.repr (new paymentHelper (Obj.obj arguments)))


