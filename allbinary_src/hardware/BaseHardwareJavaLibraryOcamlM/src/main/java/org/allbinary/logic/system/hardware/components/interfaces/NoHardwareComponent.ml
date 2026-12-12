(*
 
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
*)
(* Generated Code Do Not Modify *)
(* package org.allbinary.logic.system.hardware.components.interfaces *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.logic.string.StringUtil *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "NoHardwareComponent.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "NoHardwareComponent.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class noHardwareComponent () =
  object (self)
    

    method compareTo : 'any1. 'any1 -> bool = fun (componentInterface) ->
        let componentInterface = Obj.repr componentInterface in
        try
        begin
        if ((Obj.repr (Obj.magic self)) == (Obj.repr (Obj.magic componentInterface))) then begin
            raise (Java_return (Obj.repr (true)))
        end;
        false
        end
        with Java_return value -> Obj.obj value [@@warning "-20"]
    

    method toString () : string =
        begin
        (StringUtil.getInstance ())#nULL_STRING
        end

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.system.hardware.components.interfaces.NoHardwareComponent"
  end
let () = java_register_constructor "NoHardwareComponent" (fun arguments -> Obj.repr (new noHardwareComponent (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "NoHardwareComponent.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new noHardwareComponent ())))


