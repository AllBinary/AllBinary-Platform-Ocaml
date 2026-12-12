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
(* import org.allbinary.string.CommonStrings *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "LicenseTypeFactory.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "LicenseTypeFactory.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class licenseTypeFactory () =
  object
    val mutable uNKNOWN : LicenseType.licenseType = (Obj.magic 0)
    method uNKNOWN = uNKNOWN
    method set_uNKNOWN value' = uNKNOWN <- value'
    val mutable dEMO : LicenseType.licenseType = (Obj.magic 0)
    method dEMO = dEMO
    method set_dEMO value' = dEMO <- value'
    val mutable nORMAL : LicenseType.licenseType = (Obj.magic 0)
    method nORMAL = nORMAL
    method set_nORMAL value' = nORMAL <- value'
    

    method getInstance : 'return. string -> 'return = fun ((name : string)) ->
        try
        begin
        if ((String.compare (dEMO#getName ()) (name)) == 0) then begin
            raise (Java_return (Obj.repr (dEMO)))
        end else if ((String.compare (nORMAL#getName ()) (name)) == 0) then begin
            raise (Java_return (Obj.repr (nORMAL)))
        end;
        (Obj.magic (uNKNOWN))
        end
        with Java_return value -> Obj.obj value

    initializer
      begin
        uNKNOWN <- ((new LicenseType.licenseType ((CommonStrings.getInstance ())#uNKNOWN)) :> LicenseType.licenseType);
        dEMO <- ((new LicenseType.licenseType ("Demo")) :> LicenseType.licenseType);
        nORMAL <- ((new LicenseType.licenseType ("Normal")) :> LicenseType.licenseType);
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.system.security.licensing.LicenseTypeFactory"
  end
let () = java_register_constructor "LicenseTypeFactory" (fun arguments -> Obj.repr (new licenseTypeFactory (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "LicenseTypeFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new licenseTypeFactory ())))


