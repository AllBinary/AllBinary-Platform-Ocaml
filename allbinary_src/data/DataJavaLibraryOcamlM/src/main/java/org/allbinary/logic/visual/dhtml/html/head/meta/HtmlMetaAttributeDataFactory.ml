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
let () = java_register_static "HtmlMetaAttributeDataFactory.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "HtmlMetaAttributeDataFactory.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class htmlMetaAttributeDataFactory () =
  object
    val mutable nAME : HtmlMetaAttributeData.htmlMetaAttributeData = (Obj.magic 0)
    method nAME = nAME
    method set_nAME value' = nAME <- value'
    val mutable hTTP_EQUIV : HtmlMetaAttributeData.htmlMetaAttributeData = (Obj.magic 0)
    method hTTP_EQUIV = hTTP_EQUIV
    method set_hTTP_EQUIV value' = hTTP_EQUIV <- value'
    val mutable cONTENT : HtmlMetaAttributeData.htmlMetaAttributeData = (Obj.magic 0)
    method cONTENT = cONTENT
    method set_cONTENT value' = cONTENT <- value'
    

    initializer
      begin
        nAME <- ((new HtmlMetaAttributeData.htmlMetaAttributeData (0, "HTMLMETA_ATTRIBUTE_NAME")) :> HtmlMetaAttributeData.htmlMetaAttributeData);
        hTTP_EQUIV <- ((new HtmlMetaAttributeData.htmlMetaAttributeData (1, "HTMLMETA_ATTRIBUTE_HTTPEQUIV")) :> HtmlMetaAttributeData.htmlMetaAttributeData);
        cONTENT <- ((new HtmlMetaAttributeData.htmlMetaAttributeData (2, "HTMLMETA_ATTRIBUTE_CONTENT")) :> HtmlMetaAttributeData.htmlMetaAttributeData);
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.visual.dhtml.html.head.meta.HtmlMetaAttributeDataFactory"
  end
let () = java_register_constructor "HtmlMetaAttributeDataFactory" (fun arguments -> Obj.repr (new htmlMetaAttributeDataFactory (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "HtmlMetaAttributeDataFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new htmlMetaAttributeDataFactory ())))


