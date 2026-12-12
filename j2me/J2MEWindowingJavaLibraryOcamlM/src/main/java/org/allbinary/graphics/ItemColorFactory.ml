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
(* package org.allbinary.graphics *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "ItemColorFactory.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "ItemColorFactory.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class itemColorFactory () =
  object
    val mutable iNVERT_PAINT : int = 0
    method iNVERT_PAINT = iNVERT_PAINT
    method set_iNVERT_PAINT value' = iNVERT_PAINT <- value'
    val mutable pAINT : int = 0
    method pAINT = pAINT
    method set_pAINT value' = pAINT <- value'
    val mutable tEXT_FIELD_NO_FOCUS : int = 0
    method tEXT_FIELD_NO_FOCUS = tEXT_FIELD_NO_FOCUS
    method set_tEXT_FIELD_NO_FOCUS value' = tEXT_FIELD_NO_FOCUS <- value'

    initializer
      begin
        iNVERT_PAINT <- 0xFF000000;
        pAINT <- 0xFFe07718;
        tEXT_FIELD_NO_FOCUS <- 0x7F7F7F;
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.graphics.ItemColorFactory"
  end
let () = java_register_constructor "ItemColorFactory" (fun arguments -> Obj.repr (new itemColorFactory (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "ItemColorFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new itemColorFactory ())))


