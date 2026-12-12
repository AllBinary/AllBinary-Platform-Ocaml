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
(* package org.allbinary.business.user.role *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.business.user.modules.UserFactory *)
(* import org.allbinary.business.user.modules.admin.AdminUserFactory *)
(* import org.allbinary.business.user.modules.admin.store.StoreAdminUserFactory *)
(* import org.allbinary.business.user.modules.admin.store.customer.CustomerStoreAdminUserFactory *)
(* import org.allbinary.business.user.modules.admin.store.order.OrderStoreAdminUserFactory *)
(* import org.allbinary.business.user.modules.admin.store.order.adjust.AdjustOrderStoreAdminUserFactory *)
(* import org.allbinary.business.user.modules.admin.store.order.review.ReviewOrderStoreAdminUserFactory *)
(* import org.allbinary.business.user.modules.admin.store.order.ship.ShipOrderStoreAdminUserFactory *)
(* import org.allbinary.business.user.modules.admin.store.payment.PaymentStoreAdminUserFactory *)
(* import org.allbinary.business.user.modules.admin.store.product.ProductStoreAdminUserFactory *)
(* import org.allbinary.business.user.modules.admin.store.web.WebStoreAdminUserFactory *)
(* import org.allbinary.business.user.modules.admin.store.web.view.editor.ViewEditorWebStoreAdminUserFactory *)
(* import org.allbinary.business.user.modules.admin.store.web.wizard.WizardWebStoreAdminUserFactory *)
(* import org.allbinary.business.user.modules.admin.store.web.workflow.editor.WorkflowEditorWebStoreAdminUserFactory *)
(* import org.allbinary.business.user.modules.customer.subscriber.SubscriberUserFactory *)
(* import org.allbinary.business.user.modules.customer.wholesale.WholesaleUserFactory *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "UserRoleFactory.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "UserRoleFactory.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class userRoleFactory () =
  object
    val mutable basicUserRoleFactory : BasicUserRoleFactory.basicUserRoleFactory = (Obj.magic 0)
    method basicUserRoleFactory = basicUserRoleFactory
    method set_basicUserRoleFactory value' = basicUserRoleFactory <- value'
    val mutable iNSTALLER : UserRole.userRole = (Obj.magic 0)
    method iNSTALLER = iNSTALLER
    method set_iNSTALLER value' = iNSTALLER <- value'
    val mutable aDMINISTRATOR : UserRole.userRole = (Obj.magic 0)
    method aDMINISTRATOR = aDMINISTRATOR
    method set_aDMINISTRATOR value' = aDMINISTRATOR <- value'
    val mutable cUSTOMER : UserRole.userRole = (Obj.magic 0)
    method cUSTOMER = cUSTOMER
    method set_cUSTOMER value' = cUSTOMER <- value'
    val mutable sUBSCRIBERCUSTOMER : UserRole.userRole = (Obj.magic 0)
    method sUBSCRIBERCUSTOMER = sUBSCRIBERCUSTOMER
    method set_sUBSCRIBERCUSTOMER value' = sUBSCRIBERCUSTOMER <- value'
    val mutable wHOLESALECUSTOMER : UserRole.userRole = (Obj.magic 0)
    method wHOLESALECUSTOMER = wHOLESALECUSTOMER
    method set_wHOLESALECUSTOMER value' = wHOLESALECUSTOMER <- value'
    val mutable sTOREMANAGER : UserRole.userRole = (Obj.magic 0)
    method sTOREMANAGER = sTOREMANAGER
    method set_sTOREMANAGER value' = sTOREMANAGER <- value'
    val mutable pRODUCTMANAGER : UserRole.userRole = (Obj.magic 0)
    method pRODUCTMANAGER = pRODUCTMANAGER
    method set_pRODUCTMANAGER value' = pRODUCTMANAGER <- value'
    val mutable cUSTOMERMANAGER : UserRole.userRole = (Obj.magic 0)
    method cUSTOMERMANAGER = cUSTOMERMANAGER
    method set_cUSTOMERMANAGER value' = cUSTOMERMANAGER <- value'
    val mutable pAYMENTMANAGER : UserRole.userRole = (Obj.magic 0)
    method pAYMENTMANAGER = pAYMENTMANAGER
    method set_pAYMENTMANAGER value' = pAYMENTMANAGER <- value'
    val mutable oRDERMANAGER : UserRole.userRole = (Obj.magic 0)
    method oRDERMANAGER = oRDERMANAGER
    method set_oRDERMANAGER value' = oRDERMANAGER <- value'
    val mutable wEBMANAGER : UserRole.userRole = (Obj.magic 0)
    method wEBMANAGER = wEBMANAGER
    method set_wEBMANAGER value' = wEBMANAGER <- value'
    val mutable rEVIEWER : UserRole.userRole = (Obj.magic 0)
    method rEVIEWER = rEVIEWER
    method set_rEVIEWER value' = rEVIEWER <- value'
    val mutable sHIPPING : UserRole.userRole = (Obj.magic 0)
    method sHIPPING = sHIPPING
    method set_sHIPPING value' = sHIPPING <- value'
    val mutable aDJUSTER : UserRole.userRole = (Obj.magic 0)
    method aDJUSTER = aDJUSTER
    method set_aDJUSTER value' = aDJUSTER <- value'
    val mutable wORKFLOWEDITOR : UserRole.userRole = (Obj.magic 0)
    method wORKFLOWEDITOR = wORKFLOWEDITOR
    method set_wORKFLOWEDITOR value' = wORKFLOWEDITOR <- value'
    val mutable wIZARD : UserRole.userRole = (Obj.magic 0)
    method wIZARD = wIZARD
    method set_wIZARD value' = wIZARD <- value'
    val mutable vIEWEDITOR : UserRole.userRole = (Obj.magic 0)
    method vIEWEDITOR = vIEWEDITOR
    method set_vIEWEDITOR value' = vIEWEDITOR <- value'

    initializer
      begin
        basicUserRoleFactory <- ((BasicUserRoleFactory.getInstance ()) :> BasicUserRoleFactory.basicUserRoleFactory);
        iNSTALLER <- ((Obj.obj (java_new "UserRoleB" (Obj.repr (basicUserRoleFactory#iNSTALLER, (Obj.magic 0))))) :> UserRole.userRole);
        aDMINISTRATOR <- ((Obj.obj (java_new "UserRoleB" (Obj.repr (basicUserRoleFactory#aDMINISTRATOR, (Obj.obj (java_new "AdminUserFactory" (Obj.repr ()))))))) :> UserRole.userRole);
        cUSTOMER <- ((Obj.obj (java_new "UserRoleB" (Obj.repr (basicUserRoleFactory#cUSTOMER, (Obj.obj (java_new "UserFactory" (Obj.repr ()))))))) :> UserRole.userRole);
        sUBSCRIBERCUSTOMER <- ((Obj.obj (java_new "UserRoleB" (Obj.repr (basicUserRoleFactory#sUBSCRIBERCUSTOMER, (Obj.obj (java_new "SubscriberUserFactory" (Obj.repr ()))))))) :> UserRole.userRole);
        wHOLESALECUSTOMER <- ((Obj.obj (java_new "UserRoleB" (Obj.repr (basicUserRoleFactory#wHOLESALECUSTOMER, (Obj.obj (java_new "WholesaleUserFactory" (Obj.repr ()))))))) :> UserRole.userRole);
        sTOREMANAGER <- ((Obj.obj (java_new "UserRoleB" (Obj.repr (basicUserRoleFactory#sTOREMANAGER, (Obj.obj (java_new "StoreAdminUserFactory" (Obj.repr ()))))))) :> UserRole.userRole);
        pRODUCTMANAGER <- ((Obj.obj (java_new "UserRoleB" (Obj.repr (basicUserRoleFactory#pRODUCTMANAGER, (Obj.obj (java_new "ProductStoreAdminUserFactory" (Obj.repr ()))))))) :> UserRole.userRole);
        cUSTOMERMANAGER <- ((Obj.obj (java_new "UserRoleB" (Obj.repr (basicUserRoleFactory#cUSTOMERMANAGER, (Obj.obj (java_new "CustomerStoreAdminUserFactory" (Obj.repr ()))))))) :> UserRole.userRole);
        pAYMENTMANAGER <- ((Obj.obj (java_new "UserRoleB" (Obj.repr (basicUserRoleFactory#pAYMENTMANAGER, (Obj.obj (java_new "PaymentStoreAdminUserFactory" (Obj.repr ()))))))) :> UserRole.userRole);
        oRDERMANAGER <- ((Obj.obj (java_new "UserRoleB" (Obj.repr (basicUserRoleFactory#oRDERMANAGER, (Obj.obj (java_new "OrderStoreAdminUserFactory" (Obj.repr ()))))))) :> UserRole.userRole);
        wEBMANAGER <- ((Obj.obj (java_new "UserRoleB" (Obj.repr (basicUserRoleFactory#wEBMANAGER, (Obj.obj (java_new "WebStoreAdminUserFactory" (Obj.repr ()))))))) :> UserRole.userRole);
        rEVIEWER <- ((Obj.obj (java_new "UserRoleB" (Obj.repr (basicUserRoleFactory#rEVIEWER, (Obj.obj (java_new "ReviewOrderStoreAdminUserFactory" (Obj.repr ()))))))) :> UserRole.userRole);
        sHIPPING <- ((Obj.obj (java_new "UserRoleB" (Obj.repr (basicUserRoleFactory#sHIPPING, (Obj.obj (java_new "ShipOrderStoreAdminUserFactory" (Obj.repr ()))))))) :> UserRole.userRole);
        aDJUSTER <- ((Obj.obj (java_new "UserRoleB" (Obj.repr (basicUserRoleFactory#aDJUSTER, (Obj.obj (java_new "AdjustOrderStoreAdminUserFactory" (Obj.repr ()))))))) :> UserRole.userRole);
        wORKFLOWEDITOR <- ((Obj.obj (java_new "UserRoleB" (Obj.repr (basicUserRoleFactory#wORKFLOWEDITOR, (Obj.obj (java_new "WorkflowEditorWebStoreAdminUserFactory" (Obj.repr ()))))))) :> UserRole.userRole);
        wIZARD <- ((Obj.obj (java_new "UserRoleB" (Obj.repr (basicUserRoleFactory#wIZARD, (Obj.obj (java_new "WizardWebStoreAdminUserFactory" (Obj.repr ()))))))) :> UserRole.userRole);
        vIEWEDITOR <- ((Obj.obj (java_new "UserRoleB" (Obj.repr (basicUserRoleFactory#vIEWEDITOR, (Obj.obj (java_new "ViewEditorWebStoreAdminUserFactory" (Obj.repr ()))))))) :> UserRole.userRole);
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.business.user.role.UserRoleFactory"
  end
let () = java_register_constructor "UserRoleFactory" (fun arguments -> Obj.repr (new userRoleFactory (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "UserRoleFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new userRoleFactory ())))


