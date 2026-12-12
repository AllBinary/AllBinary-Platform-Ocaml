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
(* package org.allbinary.logic.system.os *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.logic.system.os.android.AndroidOperatingSystemFactory *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.string.StringMaker *)
(* import org.allbinary.string.CommonStrings *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "OperatingSystemFactory.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "OperatingSystemFactory.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class operatingSystemFactory () =
  object (self)
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable genericOperatingSystem : GenericOperatingSystem.genericOperatingSystem = (Obj.magic 0)
    method genericOperatingSystem = genericOperatingSystem
    method set_genericOperatingSystem value' = genericOperatingSystem <- value'
    val mutable hasDetected : bool = false
    method hasDetected = hasDetected
    method set_hasDetected value' = hasDetected <- value'
    
    

    method getOperatingSystemInstance : 'return. unit -> 'return = fun () ->
        begin
        let commonStrings : CommonStrings.commonStrings ref = ref (((CommonStrings.getInstance ()) :> CommonStrings.commonStrings)) in ();
        (try
            let systemProperties : Obj.t ref = ref ((Obj.repr (Obj.magic (java_call_static "SystemProperties.getInstance" (Obj.repr ()))))) in ();
            let osName : string ref = ref (((Obj.magic (!systemProperties))#getName ())) in ();
            if (not hasDetected) then begin
                hasDetected <- true;
                if ((java_string_index_of (!osName) (Obj.repr ((OperatingSystems.getInstance ())#aNDROID))) >= 0) then begin
                    ignore ((Obj.magic logUtil)#putF ("Found a Android OS", (Obj.magic self), (!commonStrings)#gET_INSTANCE));
                    genericOperatingSystem <- ((AndroidOperatingSystemFactory.getInstance ())#getOperatingSystemInstance ());
                    ignore ((Obj.magic logUtil)#putF ((java_string_of (Obj.repr (((new StringMaker.stringMaker ())#append ("Operating System Info: "))#append ((java_string_of (Obj.repr genericOperatingSystem)))))), (Obj.magic self), (!commonStrings)#gET_INSTANCE))
                end else if ((java_string_index_of (!osName) (Obj.repr ((OperatingSystems.getInstance ())#hARMONY))) >= 0) then begin
                    ignore ((Obj.magic logUtil)#putF ("Found a Harmony OS", (Obj.magic self), (!commonStrings)#gET_INSTANCE));
                    genericOperatingSystem <- ((AndroidOperatingSystemFactory.getInstance ())#getOperatingSystemInstance ());
                    ignore ((Obj.magic logUtil)#putF ((java_string_of (Obj.repr (((new StringMaker.stringMaker ())#append ("Operating System Info: "))#append ((java_string_of (Obj.repr genericOperatingSystem)))))), (Obj.magic self), (!commonStrings)#gET_INSTANCE))
                end else begin
                    raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr ((java_string_of (Obj.repr (((new StringMaker.stringMaker ())#append ("OS Not Supported: "))#append (!osName)))))))
                end
            end
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            genericOperatingSystem <- (NoOperatingSystem.get_nO_OPERATING_SYSTEM ());
            ignore ((Obj.magic logUtil)#put ((!commonStrings)#eXCEPTION, (Obj.magic self), (!commonStrings)#gET_INSTANCE, e))
        end);
        (Obj.magic (genericOperatingSystem))
        end

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        genericOperatingSystem <- ((NoOperatingSystem.get_nO_OPERATING_SYSTEM ()) :> GenericOperatingSystem.genericOperatingSystem);
        hasDetected <- false;
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.system.os.OperatingSystemFactory"
  end [@@warning "-20"]
let () = java_register_constructor "OperatingSystemFactory" (fun arguments -> Obj.repr (new operatingSystemFactory (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "OperatingSystemFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new operatingSystemFactory ())))


