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
(* package org.allbinary.logic.system.security.licensing.registration *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.logic.string.StringMaker *)

let sINGLETON_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_sINGLETON : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !sINGLETON_cell with Lazy.Undefined -> java_null)
let set_sINGLETON value' = sINGLETON_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "RegistrationConfiguration.get_sINGLETON" (fun _ -> Obj.repr (get_sINGLETON ()))
let () = java_register_static "RegistrationConfiguration.set_sINGLETON" (fun value' -> set_sINGLETON value'; Obj.repr ())
class registrationConfiguration () =
  object (self)
    val mutable registrationCode : string = ""
    method registrationCode = registrationCode
    method set_registrationCode value' = registrationCode <- value'
    val mutable nAME : string = ""
    method nAME = nAME
    method set_nAME value' = nAME <- value'
    
    

    method read () : unit =
        begin
        ()
        end
    

    method write () : unit =
        begin
        ()
        end
    

    method toString () : string =
        begin
        (java_string_of (Obj.repr (((new StringMaker.stringMaker ())#append ("Registration Code: "))#append ((self#getRegistrationCode ())))))
        end
    

    method setRegistrationCode ((registrationCode_arg : string)) : unit =
        begin
        registrationCode <- registrationCode_arg
        end
    

    method getRegistrationCode () : string =
        begin
        registrationCode
        end

    initializer
      begin
        registrationCode <- "No Registration Code";
        nAME <- "registrationid";
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.system.security.licensing.registration.RegistrationConfiguration"
  end
let () = java_register_constructor "RegistrationConfiguration" (fun arguments -> Obj.repr (new registrationConfiguration (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_sINGLETON ()))))
        end
let () = java_register_static "RegistrationConfiguration.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = sINGLETON_cell := lazy (Obj.repr ((new registrationConfiguration ())))


