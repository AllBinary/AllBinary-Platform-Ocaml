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
(* package org.allbinary.logic.communication.http *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "AcceptableResponseFactory.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "AcceptableResponseFactory.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class acceptableResponseFactory () =
  object
    val mutable hTML : Obj.t = Obj.repr 0
    method hTML : 'r. 'r = Obj.magic hTML
    method set_hTML : 'v. 'v -> unit = fun value' -> hTML <- Obj.repr value'
    val mutable wML : Obj.t = Obj.repr 0
    method wML : 'r. 'r = Obj.magic wML
    method set_wML : 'v. 'v -> unit = fun value' -> wML <- Obj.repr value'
    val mutable vXML : Obj.t = Obj.repr 0
    method vXML : 'r. 'r = Obj.magic vXML
    method set_vXML : 'v. 'v -> unit = fun value' -> vXML <- Obj.repr value'

    initializer
      begin
        hTML <- (Obj.repr (Obj.obj (java_new "AcceptableResponse" (Obj.repr ("text/html", "html", 0)))));
        wML <- (Obj.repr (Obj.obj (java_new "AcceptableResponse" (Obj.repr ("text/wml", "wml", 1)))));
        vXML <- (Obj.repr (Obj.obj (java_new "AcceptableResponse" (Obj.repr ("text/vxml", "vxml", 2)))));
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.communication.http.AcceptableResponseFactory"
  end [@@warning "-20"]
let () = java_register_constructor "AcceptableResponseFactory" (fun arguments -> Obj.repr (new acceptableResponseFactory (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "AcceptableResponseFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new acceptableResponseFactory ())))


