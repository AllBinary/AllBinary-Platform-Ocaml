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
(* package org.allbinary.osgi *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.logic.StdUtil *)
(* import org.allbinary.util.ABHashtable *)
(* import org.osgi.framework.BundleContext *)
(* import org.osgi.framework.NullServiceReferenceFactory *)
(* import org.osgi.framework.ServiceReference *)
(* import org.osgi.framework.ServiceRegistration *)


let registerAsService_j4 : 'any1 'any2 'any4. 'any1 * 'any2 * string * 'any4 -> unit = fun (bundleContext, anyType, (serviceName : string), properties) ->
        let bundleContext = Obj.repr bundleContext in
        let anyType = Obj.repr anyType in
        let properties = Obj.repr properties in
        begin
        let serviceRegistration : Obj.t ref = ref ((Obj.repr ((Obj.magic bundleContext)#registerService (serviceName, anyType, (Obj.magic properties))))) in ();
        let serviceReference : Obj.t ref = ref ((Obj.repr ((Obj.magic (!serviceRegistration))#getReference ()))) in ();
        serviceReference := Obj.repr (((Obj.magic bundleContext)#getServiceReference (serviceName)));
        if ((Obj.repr (Obj.magic !serviceReference)) == (Obj.repr (NullServiceReferenceFactory.getInstance ())#nULL_SERVICE_REFERENCE)) then begin
            raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr ("No Such Service Reference")))
        end
        end [@@warning "-20"]

let () = java_register_static "OSGIActivatorUtil.registerAsService_j4" (fun arguments -> Obj.repr (registerAsService_j4 (Obj.obj arguments)))
class oSGIActivatorUtil () =
  object
    

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.osgi.OSGIActivatorUtil"
  end
let () = java_register_constructor "OSGIActivatorUtil" (fun arguments -> Obj.repr (new oSGIActivatorUtil (Obj.obj arguments)))

let rec registerAsService : 'any1 'any2. 'any1 * 'any2 * string -> unit = fun (bundleContext, anyType, (serviceName : string)) ->
        let bundleContext = Obj.repr bundleContext in
        let anyType = Obj.repr anyType in
        begin
        ignore (registerAsService_j4 ((Obj.magic bundleContext), anyType, serviceName, ((Obj.magic (Allbinary_java_null.java_non_null "StdUtil.getInstance" (java_call_static "StdUtil.getInstance" (Obj.repr ()))))#createHashtable ())))
        end [@@warning "-20"]
and registerAsService_j3 : 'any1 'any2. 'any1 * 'any2 * string -> unit = fun (bundleContext, anyType, (serviceName : string)) ->
        let bundleContext = Obj.repr bundleContext in
        let anyType = Obj.repr anyType in
        begin
        ignore (registerAsService_j4 ((Obj.magic bundleContext), anyType, serviceName, ((Obj.magic (Allbinary_java_null.java_non_null "StdUtil.getInstance" (java_call_static "StdUtil.getInstance" (Obj.repr ()))))#createHashtable ())))
        end [@@warning "-20"]
let () = java_register_static "OSGIActivatorUtil.registerAsService" (fun arguments -> Obj.repr (registerAsService (Obj.obj arguments)))
let () = java_register_static "OSGIActivatorUtil.registerAsService_j3" (fun arguments -> Obj.repr (registerAsService_j3 (Obj.obj arguments)))


