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
(* package org.allbinary.logic.system.security.licensing *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import javax.microedition.lcdui.CommandListener *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "LicenseUtil.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "LicenseUtil.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class licenseUtil () =
  object (self)
    

    method init () : unit =
        begin
        ()
        end
    

    method isRunning () : bool =
        begin
        false
        end
    

    method setRunning ((_running : bool)) : unit =
        begin
        ()
        end
    

    method shouldWait : 'any1. 'any1 -> bool = fun (_commandListener) ->
        begin
        (self#isRunning ())
        end [@@warning "-20"]

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.system.security.licensing.LicenseUtil"
  end
let () = java_register_constructor "LicenseUtil" (fun arguments -> Obj.repr (new licenseUtil (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "LicenseUtil.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new licenseUtil ())))


