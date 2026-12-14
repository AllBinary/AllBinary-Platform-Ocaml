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
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)
(* import org.allbinary.logic.system.hardware.components.ComponentFactory *)
(* import org.allbinary.logic.system.hardware.components.interfaces.HardwareComponentInterface *)
(* import org.allbinary.logic.system.hardware.components.linux.Bridge *)
(* import org.allbinary.logic.system.hardware.components.linux.Ethernet *)
(* import org.allbinary.logic.system.hardware.components.linux.HardDriveController *)
(* import org.allbinary.logic.system.hardware.components.linux.Media *)
(* import org.allbinary.logic.system.hardware.components.linux.PCI *)
(* import org.allbinary.logic.system.hardware.components.linux.Unknown *)
(* import org.allbinary.logic.system.hardware.components.linux.Usb *)
(* import org.allbinary.logic.system.hardware.components.linux.Video *)
(* import org.allbinary.string.CommonStrings *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "PCComponentFactory.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "PCComponentFactory.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class pCComponentFactory () =
  object (self)
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable componentFactory : ComponentFactory.componentFactory = (Obj.magic 0)
    method componentFactory = componentFactory
    method set_componentFactory value' = componentFactory <- value'
    
    

    method getInstance : 'return. string * string -> 'return = fun ((component : string), (componentData : string)) ->
        try
        begin
        (try
            if ((Obj.repr (component)) != (Obj.repr ((Obj.magic 0)))) then begin
                if ((String.compare component ((java_string_of (Obj.repr componentFactory#eTHERNET)))) == 0) then begin
                    raise (Java_return (Obj.repr ((Obj.magic (new Ethernet.ethernet (componentData))))))
                end else if ((String.compare component ((java_string_of (Obj.repr componentFactory#bRIDGE)))) == 0) then begin
                    raise (Java_return (Obj.repr ((Obj.magic (new Bridge.bridge (componentData))))))
                end else if ((String.compare component ((java_string_of (Obj.repr componentFactory#iDE)))) == 0) then begin
                    raise (Java_return (Obj.repr ((Obj.magic (new HardDriveController.hardDriveController (componentData))))))
                end else if ((String.compare component ((java_string_of (Obj.repr componentFactory#mULTIMEDIA)))) == 0) then begin
                    raise (Java_return (Obj.repr ((Obj.magic (new Media.media (componentData))))))
                end else if ((String.compare component ((java_string_of (Obj.repr componentFactory#sCSI)))) == 0) then begin
                    raise (Java_return (Obj.repr ((Obj.magic (new HardDriveController.hardDriveController (componentData))))))
                end else if ((String.compare component ((java_string_of (Obj.repr componentFactory#uSB)))) == 0) then begin
                    raise (Java_return (Obj.repr ((Obj.magic (new Usb.usb (componentData))))))
                end else if ((String.compare component ((java_string_of (Obj.repr componentFactory#vGA)))) == 0) then begin
                    raise (Java_return (Obj.repr ((Obj.magic (new Video.video (componentData))))))
                end else if ((String.compare component ((java_string_of (Obj.repr componentFactory#pCI)))) == 0) then begin
                    raise (Java_return (Obj.repr ((Obj.magic (new PCI.pCI (componentData))))))
                end
            end;
            (Obj.magic ((Obj.magic (new Unknown.unknown (componentData)))))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            let commonStrings : CommonStrings.commonStrings ref = ref (((CommonStrings.getInstance ()) :> CommonStrings.commonStrings)) in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#fACTORYERROR)) then begin
                ignore ((Obj.magic logUtil)#put ((!commonStrings)#eXCEPTION, (Obj.magic self), (!commonStrings)#gET_INSTANCE, e))
            end;
            (Obj.magic ((new Unknown.unknown ((!commonStrings)#eXCEPTION))))
        end)
        end
        with Java_return value -> Obj.obj value
    

    method getComponentType ((component : string)) : string =
        try
        begin
        if ((java_string_index_of component (Obj.repr ((java_string_of (Obj.repr componentFactory#eTHERNET))))) >= 0) then begin
            raise (Java_return (Obj.repr ((java_string_of (Obj.repr componentFactory#eTHERNET)))))
        end else if ((java_string_index_of component (Obj.repr ((java_string_of (Obj.repr componentFactory#bRIDGE))))) >= 0) then begin
            raise (Java_return (Obj.repr ((java_string_of (Obj.repr componentFactory#bRIDGE)))))
        end else if ((java_string_index_of component (Obj.repr ((java_string_of (Obj.repr componentFactory#iDE))))) >= 0) then begin
            raise (Java_return (Obj.repr ((java_string_of (Obj.repr componentFactory#iDE)))))
        end else if ((java_string_index_of component (Obj.repr ((java_string_of (Obj.repr componentFactory#mULTIMEDIA))))) >= 0) then begin
            raise (Java_return (Obj.repr ((java_string_of (Obj.repr componentFactory#mULTIMEDIA)))))
        end else if ((java_string_index_of component (Obj.repr ((java_string_of (Obj.repr componentFactory#sCSI))))) >= 0) then begin
            raise (Java_return (Obj.repr ((java_string_of (Obj.repr componentFactory#sCSI)))))
        end else if ((java_string_index_of component (Obj.repr ((java_string_of (Obj.repr componentFactory#uSB))))) >= 0) then begin
            raise (Java_return (Obj.repr ((java_string_of (Obj.repr componentFactory#uSB)))))
        end else if ((java_string_index_of component (Obj.repr ((java_string_of (Obj.repr componentFactory#vGA))))) >= 0) then begin
            raise (Java_return (Obj.repr ((java_string_of (Obj.repr componentFactory#vGA)))))
        end else if ((String.compare component ((java_string_of (Obj.repr componentFactory#pCI)))) == 0) then begin
            raise (Java_return (Obj.repr ((java_string_of (Obj.repr componentFactory#pCI)))))
        end;
        (java_string_of (Obj.repr componentFactory#uNKNOWN))
        end
        with Java_return value -> Obj.obj value

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        componentFactory <- ((ComponentFactory.getInstance ()) :> ComponentFactory.componentFactory);
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.system.hardware.linux.PCComponentFactory"
  end [@@warning "-20"]
let () = java_register_constructor "PCComponentFactory" (fun arguments -> Obj.repr (new pCComponentFactory (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "PCComponentFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new pCComponentFactory ())))


