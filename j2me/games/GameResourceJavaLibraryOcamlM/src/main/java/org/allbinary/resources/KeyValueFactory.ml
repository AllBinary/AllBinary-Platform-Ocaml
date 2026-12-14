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
(* package org.allbinary.resources *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.logic.StdUtil *)
(* import org.allbinary.util.ABHashtable *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "KeyValueFactory.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "KeyValueFactory.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class keyValueFactory () =
  object
    val mutable mAP : Obj.t = Obj.repr 0
    method mAP : 'r. 'r = Obj.magic mAP
    method set_mAP : 'v. 'v -> unit = fun value' -> mAP <- Obj.repr value'
    

    method get ((key : string)) : string =
        try
        begin
        if (not ((Obj.magic mAP)#containsKey ((Obj.magic key)))) then begin
            raise (Java_return (Obj.repr (key)))
        end;
        (Obj.magic ((Obj.magic mAP)#get ((Obj.magic key))))
        end
        with Java_return value -> Obj.obj value

    initializer
      begin
        mAP <- (Obj.repr ((Obj.magic (Allbinary_java_null.java_non_null "StdUtil.getInstance" (java_call_static "StdUtil.getInstance" (Obj.repr ()))))#createHashtable ()));
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.resources.KeyValueFactory"
  end [@@warning "-20"]
let () = java_register_constructor "KeyValueFactory" (fun arguments -> Obj.repr (new keyValueFactory (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "KeyValueFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new keyValueFactory ())))


