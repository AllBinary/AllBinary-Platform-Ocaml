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
(* package org.allbinary.logic.system.hardware *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.logic.system.os.GenericOperatingSystem *)
(* import org.allbinary.logic.system.os.OperatingSystems *)
(* import org.allbinary.logic.system.hardware.linux.LinuxHardware *)
(* import org.allbinary.logic.system.hardware.windows.WindowsHardware *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "HardwareFactory.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "HardwareFactory.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class hardwareFactory () =
  object
    

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.system.hardware.HardwareFactory"
  end
let () = java_register_constructor "HardwareFactory" (fun arguments -> Obj.repr (new hardwareFactory (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
and getInstance_j0 : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end

and getInstance_j1 : 'any1 'return. 'any1 -> 'return = fun (os) ->
        let os = Obj.repr os in
        try
        begin
        (try
            let operatingSystems : OperatingSystems.operatingSystems ref = ref (((OperatingSystems.getInstance ()) :> OperatingSystems.operatingSystems)) in ();
            if ((String.compare ((Obj.magic os)#getName ()) ((!operatingSystems)#lINUX)) == 0) then begin
                raise (Java_return (Obj.repr ((Obj.magic (Obj.obj (java_new "LinuxHardware" (Obj.repr ())))))))
            end else if ((java_string_index_of ((Obj.magic os)#getName ()) (Obj.repr ((!operatingSystems)#wINDOWS))) >= 0) then begin
                raise (Java_return (Obj.repr ((Obj.magic (Obj.obj (java_new "WindowsHardware" (Obj.repr ())))))))
            end;
            raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr (("No Hardware Imp for: " ^ ((Obj.magic os)#getName ())))))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            raise e
        end)
        end
        with Java_return value -> Obj.obj value [@@warning "-20"]
let () = java_register_static "HardwareFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))
let () = java_register_static "HardwareFactory.getInstance_j0" (fun arguments -> Obj.repr (getInstance_j0 (Obj.obj arguments)))
let () = java_register_static "HardwareFactory.getInstance_j1" (fun arguments -> Obj.repr (getInstance_j1 (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new hardwareFactory ())))


