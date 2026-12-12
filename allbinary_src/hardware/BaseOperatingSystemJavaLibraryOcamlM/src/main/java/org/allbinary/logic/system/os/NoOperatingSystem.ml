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

let nO_OPERATING_SYSTEM_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_nO_OPERATING_SYSTEM : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !nO_OPERATING_SYSTEM_cell with Lazy.Undefined -> java_null)
let set_nO_OPERATING_SYSTEM value' = nO_OPERATING_SYSTEM_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "NoOperatingSystem.get_nO_OPERATING_SYSTEM" (fun _ -> Obj.repr (get_nO_OPERATING_SYSTEM ()))
let () = java_register_static "NoOperatingSystem.set_nO_OPERATING_SYSTEM" (fun value' -> set_nO_OPERATING_SYSTEM value'; Obj.repr ())
class noOperatingSystem () =
  object
    inherit GenericOperatingSystem.genericOperatingSystem ()
    

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.system.os.NoOperatingSystem"
  end
let () = java_register_constructor "NoOperatingSystem" (fun arguments -> Obj.repr (new noOperatingSystem (Obj.obj arguments)))

let () = nO_OPERATING_SYSTEM_cell := lazy (Obj.repr ((new GenericOperatingSystem.genericOperatingSystem ())))


