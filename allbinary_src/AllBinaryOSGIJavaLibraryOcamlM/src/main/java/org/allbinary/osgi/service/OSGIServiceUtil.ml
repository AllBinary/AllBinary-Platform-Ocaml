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
(* package org.allbinary.osgi.service *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.util.BasicArrayList *)
(* import org.allbinary.util.BasicArrayListD *)
(* import org.allbinary.logic.StdUtil *)
(* import org.osgi.framework.BundleContext *)
(* import org.osgi.framework.ServiceReference *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.osgi.OSGIServiceInterface *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "OSGIServiceUtil.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "OSGIServiceUtil.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class oSGIServiceUtil () =
  object (self)
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    
    

    method getServicesObjectVector : 'any1 'any2 'return. 'any1 * 'any2 -> 'return = fun (bundleContext, serviceReferences) ->
        let bundleContext = Obj.repr bundleContext in
        let serviceReferences = Obj.repr serviceReferences in
        begin
        let vector : BasicArrayList.basicArrayList ref = ref (((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList)) in ();
        if ((Obj.repr ((Obj.magic serviceReferences))) != (Obj.repr ((Obj.magic 0)))) then begin
            let size : int ref = ref ((Array.length (Obj.magic serviceReferences))) in ();
            ignore ((Obj.magic logUtil)#putF (("Service References: " ^ java_string_of (Obj.repr (!size))), (Obj.magic self), "getServicesObjectVector"));
            for index = 0 to !size - 1 do
                let serviceReference : Obj.t ref = ref ((Obj.repr (Obj.magic serviceReferences).(index))) in ();
                if ((Obj.repr ((Obj.magic !serviceReference))) != (Obj.repr ((Obj.magic 0)))) then begin
                    let osgiServiceInterface : OSGIServiceInterface.oSGIServiceInterface ref = ref (((Obj.magic ((Obj.magic bundleContext)#getService ((Obj.magic !serviceReference)))) :> OSGIServiceInterface.oSGIServiceInterface)) in ();
                    if ((Obj.repr (!osgiServiceInterface)) == (Obj.repr ((Obj.magic 0)))) then begin
                        raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr ("No Service For Reference")))
                    end;
                    ignore ((!vector)#add (!osgiServiceInterface))
                end
            done
        end;
        (Obj.magic (!vector))
        end [@@warning "-20"]

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.osgi.service.OSGIServiceUtil"
  end [@@warning "-20"]
let () = java_register_constructor "OSGIServiceUtil" (fun arguments -> Obj.repr (new oSGIServiceUtil (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "OSGIServiceUtil.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new oSGIServiceUtil ())))


