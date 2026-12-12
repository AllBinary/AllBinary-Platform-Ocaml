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
(* package org.allbinary.logic.visual.dhtml.html.head.meta *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "HtmlMetaAttributesData.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "HtmlMetaAttributesData.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class htmlMetaAttributesData () =
  object
    val mutable nAME_VALUE : string = ""
    method nAME_VALUE = nAME_VALUE
    method set_nAME_VALUE value' = nAME_VALUE <- value'
    val mutable hTTP_EQUIV_VALUE : string = ""
    method hTTP_EQUIV_VALUE = hTTP_EQUIV_VALUE
    method set_hTTP_EQUIV_VALUE value' = hTTP_EQUIV_VALUE <- value'
    

    initializer
      begin
        nAME_VALUE <- "name";
        hTTP_EQUIV_VALUE <- "http-equiv";
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.visual.dhtml.html.head.meta.HtmlMetaAttributesData"
  end
let () = java_register_constructor "HtmlMetaAttributesData" (fun arguments -> Obj.repr (new htmlMetaAttributesData (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "HtmlMetaAttributesData.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new htmlMetaAttributesData ())))


