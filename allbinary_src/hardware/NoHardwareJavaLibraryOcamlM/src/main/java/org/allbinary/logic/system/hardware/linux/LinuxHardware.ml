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
(* package org.allbinary.logic.system.hardware.linux *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.logic.StdUtil *)
(* import org.allbinary.logic.string.StringUtil *)
(* import org.allbinary.logic.system.hardware.HardwareInterface *)
(* import org.allbinary.logic.system.hardware.components.interfaces.BridgeInterface *)
(* import org.allbinary.logic.system.hardware.components.interfaces.CpuInterface *)
(* import org.allbinary.logic.system.hardware.components.interfaces.EthernetInterface *)
(* import org.allbinary.logic.system.hardware.components.interfaces.FireWireInterface *)
(* import org.allbinary.logic.system.hardware.components.interfaces.HardDriveControllerInterface *)
(* import org.allbinary.logic.system.hardware.components.interfaces.HardDriveInterface *)
(* import org.allbinary.logic.system.hardware.components.interfaces.HardwareComponentInterface *)
(* import org.allbinary.logic.system.hardware.components.interfaces.MachineAccessControlAddressInterface *)
(* import org.allbinary.logic.system.hardware.components.interfaces.MediaInterface *)
(* import org.allbinary.logic.system.hardware.components.interfaces.MonitorInterface *)
(* import org.allbinary.logic.system.hardware.components.interfaces.UsbInterface *)
(* import org.allbinary.logic.system.hardware.components.interfaces.VideoInterface *)
(* import org.allbinary.util.ABHashtable *)

class linuxHardware () =
  object
    
    

    method getMultimedia : 'return. int -> 'return = fun ((_index : int)) ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method getBridge : 'return. int -> 'return = fun ((_index : int)) ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method getCpu : 'return. int -> 'return = fun ((_index : int)) ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method getEthernet : 'return. int -> 'return = fun ((_index : int)) ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method getFireWire : 'return. int -> 'return = fun ((_index : int)) ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method getHardDriveController : 'return. int -> 'return = fun ((_index : int)) ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method getHardDrive : 'return. int -> 'return = fun ((_index : int)) ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method getMachineAccessControlAddress : 'return. int -> 'return = fun ((_index : int)) ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method getMonitor : 'return. int -> 'return = fun ((_index : int)) ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method getUsb : 'return. int -> 'return = fun ((_index : int)) ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method getVideo : 'return. int -> 'return = fun ((_index : int)) ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method getComponent : 'return. int -> 'return = fun ((_index : int)) ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method toString () : string =
        begin
        (StringUtil.getInstance ())#eMPTY_STRING
        end
    

    method compareTo : 'any1. 'any1 -> bool = fun (_hardwareInterface) ->
        begin
        true
        end [@@warning "-20"]
    

    method difference : 'any1 'return. 'any1 -> 'return = fun (_hardwareInterface) ->
        begin
        (Obj.magic ((Obj.magic (java_call_static "StdUtil.getInstance" (Obj.repr ())))#nULL_TABLE))
        end [@@warning "-20"]
    

    method isNextHardware ((_nextLine : string)) : bool =
        begin
        false
        end

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.system.hardware.linux.LinuxHardware"
  end
let () = java_register_constructor "LinuxHardware" (fun arguments -> Obj.repr (new linuxHardware (Obj.obj arguments)))


