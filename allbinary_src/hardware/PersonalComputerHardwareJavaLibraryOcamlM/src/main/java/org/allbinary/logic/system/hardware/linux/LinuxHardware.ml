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
(* import java.io.FileReader *)
(* import java.io.LineNumberReader *)
(* import org.allbinary.util.BasicArrayListD *)
(* import org.allbinary.logic.StdUtil *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)
(* import org.allbinary.logic.io.file.AbFile *)
(* import org.allbinary.logic.io.file.FilePathData *)
(* import org.allbinary.logic.io.file.directory.SubDirectory *)
(* import org.allbinary.logic.string.StringMaker *)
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
(* import org.allbinary.logic.system.hardware.components.linux.Cpu *)
(* import org.allbinary.string.CommonSeps *)
(* import org.allbinary.string.CommonStrings *)
(* import org.allbinary.util.ABHashtable *)
(* import org.allbinary.util.BasicArrayList *)

let pCIFILE : string = "/proc/pci"
let get_pCIFILE () = pCIFILE
let () = java_register_static "LinuxHardware.get_pCIFILE" (fun _ -> Obj.repr (get_pCIFILE ()))
class linuxHardware () =
  object (self)
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable commonStrings : CommonStrings.commonStrings = (Obj.magic 0)
    method commonStrings = commonStrings
    method set_commonStrings value' = commonStrings <- value'
    val mutable componentInterfaceVector : BasicArrayList.basicArrayList = (Obj.magic 0)
    method componentInterfaceVector = componentInterfaceVector
    method set_componentInterfaceVector value' = componentInterfaceVector <- value'
    val mutable videoInterfaceVector : BasicArrayList.basicArrayList = (Obj.magic 0)
    method videoInterfaceVector = videoInterfaceVector
    method set_videoInterfaceVector value' = videoInterfaceVector <- value'
    val mutable hardDriveControllerInterfaceVector : BasicArrayList.basicArrayList = (Obj.magic 0)
    method hardDriveControllerInterfaceVector = hardDriveControllerInterfaceVector
    method set_hardDriveControllerInterfaceVector value' = hardDriveControllerInterfaceVector <- value'
    val mutable cpuInterfaceVector : BasicArrayList.basicArrayList = (Obj.magic 0)
    method cpuInterfaceVector = cpuInterfaceVector
    method set_cpuInterfaceVector value' = cpuInterfaceVector <- value'
    val mutable usbInterfaceVector : BasicArrayList.basicArrayList = (Obj.magic 0)
    method usbInterfaceVector = usbInterfaceVector
    method set_usbInterfaceVector value' = usbInterfaceVector <- value'
    val mutable ethernetInterfaceVector : BasicArrayList.basicArrayList = (Obj.magic 0)
    method ethernetInterfaceVector = ethernetInterfaceVector
    method set_ethernetInterfaceVector value' = ethernetInterfaceVector <- value'
    val mutable multimediaInterfaceVector : BasicArrayList.basicArrayList = (Obj.magic 0)
    method multimediaInterfaceVector = multimediaInterfaceVector
    method set_multimediaInterfaceVector value' = multimediaInterfaceVector <- value'
    val mutable fireWireInterfaceVector : BasicArrayList.basicArrayList = (Obj.magic 0)
    method fireWireInterfaceVector = fireWireInterfaceVector
    method set_fireWireInterfaceVector value' = fireWireInterfaceVector <- value'
    val mutable bridgeInterfaceVector : BasicArrayList.basicArrayList = (Obj.magic 0)
    method bridgeInterfaceVector = bridgeInterfaceVector
    method set_bridgeInterfaceVector value' = bridgeInterfaceVector <- value'
    val mutable hardDriveInterfaceVector : BasicArrayList.basicArrayList = (Obj.magic 0)
    method hardDriveInterfaceVector = hardDriveInterfaceVector
    method set_hardDriveInterfaceVector value' = hardDriveInterfaceVector <- value'
    val mutable macInterfaceVector : BasicArrayList.basicArrayList = (Obj.magic 0)
    method macInterfaceVector = macInterfaceVector
    method set_macInterfaceVector value' = macInterfaceVector <- value'
    val mutable monitorInterfaceVector : BasicArrayList.basicArrayList = (Obj.magic 0)
    method monitorInterfaceVector = monitorInterfaceVector
    method set_monitorInterfaceVector value' = monitorInterfaceVector <- value'
    val mutable nAME : string = ""
    method nAME = nAME
    method set_nAME value' = nAME <- value'
    val mutable mINHARDWARE : int = 0
    method mINHARDWARE = mINHARDWARE
    method set_mINHARDWARE value' = mINHARDWARE <- value'
    
    
    

    method init_j1 ((filePath : string)) : unit =
        begin
        let lineNumberReader : Obj.t ref = ref ((Obj.repr (Obj.magic 0))) in ();
        (try
            (self#init_j2 ((Obj.magic !lineNumberReader), filePath))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ())))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#oS)) then begin
                ignore ((Obj.magic logUtil)#put (("Hardware Data: " ^ (java_string_of (Obj.repr self))), (Obj.magic self), commonStrings#cONSTRUCTOR, e))
            end;
            raise e
        end)
        end
    

    method init : 'any1. 'any1 * string -> unit = fun (lineNumberReader, (filePath : string)) ->
        let lineNumberReader = Obj.repr lineNumberReader in
        let lineNumberReader = ref lineNumberReader in
        begin
        Fun.protect ~finally:(fun () -> 
            if ((Obj.repr ((Obj.magic !lineNumberReader))) != (Obj.repr ((Obj.magic 0)))) then begin
                ignore ((Obj.magic (!lineNumberReader))#close ())
            end
        ) (fun () -> (try
            componentInterfaceVector <- ((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList);
            videoInterfaceVector <- ((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList);
            hardDriveControllerInterfaceVector <- ((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList);
            cpuInterfaceVector <- ((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList);
            usbInterfaceVector <- ((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList);
            ethernetInterfaceVector <- ((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList);
            multimediaInterfaceVector <- ((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList);
            fireWireInterfaceVector <- ((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList);
            bridgeInterfaceVector <- ((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList);
            hardDriveInterfaceVector <- ((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList);
            macInterfaceVector <- ((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList);
            monitorInterfaceVector <- ((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList);
            let pciFile : java_file_reader ref = ref (((new java_file_reader (Obj.repr (filePath))) :> java_file_reader)) in ();
            lineNumberReader := Obj.repr ((new LineNumberReader.lineNumberReader (!pciFile)));
            if ((Obj.repr ((Obj.magic !lineNumberReader))) == (Obj.repr ((Obj.magic 0)))) then begin
                let fileVector : BasicArrayList.basicArrayList ref = ref ((((SubDirectory.getInstance ())#search (filePath, (Obj.magic (java_call_static "AbFile.createAbFile" (Obj.repr ((Obj.magic (java_call_static "FilePathData.getInstance" (Obj.repr ())))#pATH_START)))))) :> BasicArrayList.basicArrayList)) in ();
                if (not ((!fileVector)#isEmpty ())) then begin
                    let file : Obj.t ref = ref ((Obj.repr (Obj.magic ((!fileVector)#get (0))))) in ();
                    lineNumberReader := Obj.repr ((new LineNumberReader.lineNumberReader ((new java_file_reader (Obj.repr (((Obj.magic (!file))#getPath ())))))))
                end;
                if ((Obj.repr ((Obj.magic !lineNumberReader))) == (Obj.repr ((Obj.magic 0)))) then begin
                    raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr ("No Linux File Data")))
                end
            end;
            if ((Obj.repr ((Obj.magic !lineNumberReader))) != (Obj.repr ((Obj.magic 0)))) then begin
                if ((Obj.magic (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ())))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#oS)) then begin
                    ignore ((Obj.magic logUtil)#putF ("PCI File Found", (Obj.magic self), commonStrings#cONSTRUCTOR))
                end;
                let nextLine : string ref = ref (((Obj.magic (!lineNumberReader))#readLine ())) in ();
                (try while ((Obj.repr (!nextLine)) != (Obj.repr ((Obj.magic 0)))) do
                    if (self#isNextHardware (!nextLine)) then begin
                        raise Java_break
                    end;
                    nextLine := ((Obj.magic (!lineNumberReader))#readLine ())
                done with Java_break -> ());
                while (self#isNextHardware (!nextLine)) do
                    let componentData : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
                    if ((Obj.magic (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ())))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#oS)) then begin
                        ignore ((Obj.magic logUtil)#putF (("Found Hardware Device: " ^ java_string_of (Obj.repr ((componentInterfaceVector#size ())))), (Obj.magic self), commonStrings#cONSTRUCTOR))
                    end;
                    ignore ((!componentData)#append (!nextLine));
                    ignore ((!componentData)#append ((CommonSeps.getInstance ())#nEW_LINE));
                    nextLine := ((Obj.magic (!lineNumberReader))#readLine ());
                    let componentType : string ref = ref (((PCComponentFactory.getInstance ())#getComponentType (!nextLine))) in ();
                    (try while true do
                        ignore ((!componentData)#append (!nextLine));
                        ignore ((!componentData)#append ((CommonSeps.getInstance ())#nEW_LINE));
                        nextLine := ((Obj.magic (!lineNumberReader))#readLine ());
                        if (((Obj.repr (!nextLine)) == (Obj.repr ((Obj.magic 0)))) || (self#isNextHardware (!nextLine))) then begin
                            raise Java_break
                        end
                    done with Java_break -> ());
                    let componentInterface : HardwareComponentInterface.hardwareComponentInterface ref = ref ((((PCComponentFactory.getInstance ())#getInstance (!componentType, (java_string_of (Obj.repr (!componentData))))) :> HardwareComponentInterface.hardwareComponentInterface)) in ();
                    if ((Obj.repr (!componentInterface)) != (Obj.repr ((Obj.magic 0)))) then begin
                        ignore (componentInterfaceVector#add (!componentInterface))
                    end
                done
            end else begin
                if ((Obj.magic (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ())))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#oS)) then begin
                    ignore ((Obj.magic logUtil)#putF ("Could not load PCI File", (Obj.magic self), commonStrings#cONSTRUCTOR))
                end
            end;
            ignore ((Obj.magic (!lineNumberReader))#close ())
        with exception_value -> raise exception_value))
        end [@@warning "-20"]

    method init_j2 : 'any1. 'any1 * string -> unit = fun (lineNumberReader, (filePath : string)) ->
        let lineNumberReader = Obj.repr lineNumberReader in
        let lineNumberReader = ref lineNumberReader in
        begin
        Fun.protect ~finally:(fun () -> 
            if ((Obj.repr ((Obj.magic !lineNumberReader))) != (Obj.repr ((Obj.magic 0)))) then begin
                ignore ((Obj.magic (!lineNumberReader))#close ())
            end
        ) (fun () -> (try
            componentInterfaceVector <- ((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList);
            videoInterfaceVector <- ((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList);
            hardDriveControllerInterfaceVector <- ((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList);
            cpuInterfaceVector <- ((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList);
            usbInterfaceVector <- ((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList);
            ethernetInterfaceVector <- ((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList);
            multimediaInterfaceVector <- ((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList);
            fireWireInterfaceVector <- ((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList);
            bridgeInterfaceVector <- ((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList);
            hardDriveInterfaceVector <- ((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList);
            macInterfaceVector <- ((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList);
            monitorInterfaceVector <- ((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList);
            let pciFile : java_file_reader ref = ref (((new java_file_reader (Obj.repr (filePath))) :> java_file_reader)) in ();
            lineNumberReader := Obj.repr ((new LineNumberReader.lineNumberReader (!pciFile)));
            if ((Obj.repr ((Obj.magic !lineNumberReader))) == (Obj.repr ((Obj.magic 0)))) then begin
                let fileVector : BasicArrayList.basicArrayList ref = ref ((((SubDirectory.getInstance ())#search (filePath, (Obj.magic (java_call_static "AbFile.createAbFile" (Obj.repr ((Obj.magic (java_call_static "FilePathData.getInstance" (Obj.repr ())))#pATH_START)))))) :> BasicArrayList.basicArrayList)) in ();
                if (not ((!fileVector)#isEmpty ())) then begin
                    let file : Obj.t ref = ref ((Obj.repr (Obj.magic ((!fileVector)#get (0))))) in ();
                    lineNumberReader := Obj.repr ((new LineNumberReader.lineNumberReader ((new java_file_reader (Obj.repr (((Obj.magic (!file))#getPath ())))))))
                end;
                if ((Obj.repr ((Obj.magic !lineNumberReader))) == (Obj.repr ((Obj.magic 0)))) then begin
                    raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr ("No Linux File Data")))
                end
            end;
            if ((Obj.repr ((Obj.magic !lineNumberReader))) != (Obj.repr ((Obj.magic 0)))) then begin
                if ((Obj.magic (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ())))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#oS)) then begin
                    ignore ((Obj.magic logUtil)#putF ("PCI File Found", (Obj.magic self), commonStrings#cONSTRUCTOR))
                end;
                let nextLine : string ref = ref (((Obj.magic (!lineNumberReader))#readLine ())) in ();
                (try while ((Obj.repr (!nextLine)) != (Obj.repr ((Obj.magic 0)))) do
                    if (self#isNextHardware (!nextLine)) then begin
                        raise Java_break
                    end;
                    nextLine := ((Obj.magic (!lineNumberReader))#readLine ())
                done with Java_break -> ());
                while (self#isNextHardware (!nextLine)) do
                    let componentData : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
                    if ((Obj.magic (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ())))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#oS)) then begin
                        ignore ((Obj.magic logUtil)#putF (("Found Hardware Device: " ^ java_string_of (Obj.repr ((componentInterfaceVector#size ())))), (Obj.magic self), commonStrings#cONSTRUCTOR))
                    end;
                    ignore ((!componentData)#append (!nextLine));
                    ignore ((!componentData)#append ((CommonSeps.getInstance ())#nEW_LINE));
                    nextLine := ((Obj.magic (!lineNumberReader))#readLine ());
                    let componentType : string ref = ref (((PCComponentFactory.getInstance ())#getComponentType (!nextLine))) in ();
                    (try while true do
                        ignore ((!componentData)#append (!nextLine));
                        ignore ((!componentData)#append ((CommonSeps.getInstance ())#nEW_LINE));
                        nextLine := ((Obj.magic (!lineNumberReader))#readLine ());
                        if (((Obj.repr (!nextLine)) == (Obj.repr ((Obj.magic 0)))) || (self#isNextHardware (!nextLine))) then begin
                            raise Java_break
                        end
                    done with Java_break -> ());
                    let componentInterface : HardwareComponentInterface.hardwareComponentInterface ref = ref ((((PCComponentFactory.getInstance ())#getInstance (!componentType, (java_string_of (Obj.repr (!componentData))))) :> HardwareComponentInterface.hardwareComponentInterface)) in ();
                    if ((Obj.repr (!componentInterface)) != (Obj.repr ((Obj.magic 0)))) then begin
                        ignore (componentInterfaceVector#add (!componentInterface))
                    end
                done
            end else begin
                if ((Obj.magic (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ())))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#oS)) then begin
                    ignore ((Obj.magic logUtil)#putF ("Could not load PCI File", (Obj.magic self), commonStrings#cONSTRUCTOR))
                end
            end;
            ignore ((Obj.magic (!lineNumberReader))#close ())
        with exception_value -> raise exception_value))
        end [@@warning "-20"]
    

    method getMultimedia : 'return. int -> 'return = fun ((index : int)) ->
        begin
        (Obj.magic ((Obj.magic (multimediaInterfaceVector#get (index)))))
        end
    

    method getBridge : 'return. int -> 'return = fun ((index : int)) ->
        begin
        (Obj.magic ((Obj.magic (bridgeInterfaceVector#get (index)))))
        end
    

    method getCpu : 'return. int -> 'return = fun ((index : int)) ->
        begin
        (Obj.magic ((Obj.magic (cpuInterfaceVector#get (index)))))
        end
    

    method getEthernet : 'return. int -> 'return = fun ((index : int)) ->
        begin
        (Obj.magic ((Obj.magic (ethernetInterfaceVector#get (index)))))
        end
    

    method getFireWire : 'return. int -> 'return = fun ((index : int)) ->
        begin
        (Obj.magic ((Obj.magic (fireWireInterfaceVector#get (index)))))
        end
    

    method getHardDriveController : 'return. int -> 'return = fun ((index : int)) ->
        begin
        (Obj.magic ((Obj.magic (hardDriveControllerInterfaceVector#get (index)))))
        end
    

    method getHardDrive : 'return. int -> 'return = fun ((index : int)) ->
        begin
        (Obj.magic ((Obj.magic (hardDriveInterfaceVector#get (index)))))
        end
    

    method getMachineAccessControlAddress : 'return. int -> 'return = fun ((index : int)) ->
        begin
        (Obj.magic ((Obj.magic (macInterfaceVector#get (index)))))
        end
    

    method getMonitor : 'return. int -> 'return = fun ((index : int)) ->
        begin
        (Obj.magic ((Obj.magic (monitorInterfaceVector#get (index)))))
        end
    

    method getUsb : 'return. int -> 'return = fun ((index : int)) ->
        begin
        (Obj.magic ((Obj.magic (usbInterfaceVector#get (index)))))
        end
    

    method getVideo : 'return. int -> 'return = fun ((index : int)) ->
        begin
        (Obj.magic ((Obj.magic (videoInterfaceVector#get (index)))))
        end
    

    method getComponent : 'return. int -> 'return = fun ((index : int)) ->
        begin
        (Obj.magic ((Obj.magic (componentInterfaceVector#get (index)))))
        end
    

    method toString () : string =
        begin
        let hardwareBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
        let size : int ref = ref ((componentInterfaceVector#size ())) in ();
        for index = 0 to !size - 1 do
            let componentInterface : HardwareComponentInterface.hardwareComponentInterface ref = ref (((Obj.magic (componentInterfaceVector#get (index))) :> HardwareComponentInterface.hardwareComponentInterface)) in ();
            ignore ((!hardwareBuffer)#append ("Component "));
            ignore ((!hardwareBuffer)#appendint (index));
            ignore ((!hardwareBuffer)#append (": \n"));
            ignore ((!hardwareBuffer)#append ((java_string_of (Obj.repr (!componentInterface)))));
            ignore ((!hardwareBuffer)#append ((CommonSeps.getInstance ())#nEW_LINE))
        done;
        (java_string_of (Obj.repr (!hardwareBuffer)))
        end
    

    method compareTo : 'any1. 'any1 -> bool = fun (_hardwareInterface) ->
        begin
        true
        end [@@warning "-20"]
    

    method difference : 'any1 'return. 'any1 -> 'return = fun (_hardwareInterface) ->
        begin
        (Obj.magic ((Obj.magic (java_call_static "StdUtil.getInstance" (Obj.repr ())))#nULL_TABLE))
        end [@@warning "-20"]
    

    method isNextHardware ((nextLine : string)) : bool =
        try
        begin
        if ((Obj.repr (nextLine)) != (Obj.repr ((Obj.magic 0)))) then begin
            let index : int ref = ref ((java_string_index_of nextLine (Obj.repr ("Bus")))) in ();
            if ((!index >= 0) && (!index < 4)) then begin
                raise (Java_return (Obj.repr (true)))
            end
        end;
        false
        end
        with Java_return value -> Obj.obj value

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        commonStrings <- ((CommonStrings.getInstance ()) :> CommonStrings.commonStrings);
        componentInterfaceVector <- ((Obj.magic 0) :> BasicArrayList.basicArrayList);
        videoInterfaceVector <- ((Obj.magic 0) :> BasicArrayList.basicArrayList);
        hardDriveControllerInterfaceVector <- ((Obj.magic 0) :> BasicArrayList.basicArrayList);
        cpuInterfaceVector <- ((Obj.magic 0) :> BasicArrayList.basicArrayList);
        usbInterfaceVector <- ((Obj.magic 0) :> BasicArrayList.basicArrayList);
        ethernetInterfaceVector <- ((Obj.magic 0) :> BasicArrayList.basicArrayList);
        multimediaInterfaceVector <- ((Obj.magic 0) :> BasicArrayList.basicArrayList);
        fireWireInterfaceVector <- ((Obj.magic 0) :> BasicArrayList.basicArrayList);
        bridgeInterfaceVector <- ((Obj.magic 0) :> BasicArrayList.basicArrayList);
        hardDriveInterfaceVector <- ((Obj.magic 0) :> BasicArrayList.basicArrayList);
        macInterfaceVector <- ((Obj.magic 0) :> BasicArrayList.basicArrayList);
        monitorInterfaceVector <- ((Obj.magic 0) :> BasicArrayList.basicArrayList);
        nAME <- "Linux Hardware Profile";
        mINHARDWARE <- 5;
        ();
        (self#init_j1 (pCIFILE));
        if ((componentInterfaceVector#size ()) < mINHARDWARE) then begin
            raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr ("Not Enough Data For A Valid License On Linux")))
        end;
        let cpu : Cpu.cpu ref = ref (((new Cpu.cpu ()) :> Cpu.cpu)) in ();
        if ((Obj.repr (!cpu)) != (Obj.repr ((Obj.magic 0)))) then begin
            ignore (cpuInterfaceVector#add (!cpu));
            ignore (componentInterfaceVector#add (!cpu))
        end;
        if ((Obj.magic (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ())))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#oS)) then begin
            ignore ((Obj.magic logUtil)#putF (("Hardware Data: " ^ (java_string_of (Obj.repr self))), (Obj.magic self), commonStrings#cONSTRUCTOR))
        end
      end
  end [@@warning "-20"]
(* Java overloaded constructors: an OCaml class has one constructor *)
let jinit_linuxHardware_1 (jself : Obj.t) ((path : string)) : unit =
  let self : linuxHardware = Obj.magic jself in
        (self#init_j1 (path));
  ignore self [@@warning "-26-27"]
let () = java_register_constructor "LinuxHardware" (fun arguments -> Obj.repr (new linuxHardware (Obj.obj arguments)))
let rec new_linuxHardware_1 ((path : string)) =
  let self = new linuxHardware () in
        (self#init_j1 (path));
  self
let () = java_register_constructor "LinuxHardware:1" (fun arguments -> Obj.repr (new_linuxHardware_1 (Obj.obj arguments)))


