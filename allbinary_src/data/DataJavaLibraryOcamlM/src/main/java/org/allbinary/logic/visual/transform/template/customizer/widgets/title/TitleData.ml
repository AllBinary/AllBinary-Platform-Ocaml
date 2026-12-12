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
(* package org.allbinary.logic.visual.transform.template.customizer.widgets.title *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "TitleData.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "TitleData.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class titleData () =
  object
    val mutable nAME : string = ""
    method nAME = nAME
    method set_nAME value' = nAME <- value'
    val mutable tEXT : string = ""
    method tEXT = tEXT
    method set_tEXT value' = tEXT <- value'
    val mutable vIEWNAMEKEY : string = ""
    method vIEWNAMEKEY = vIEWNAMEKEY
    method set_vIEWNAMEKEY value' = vIEWNAMEKEY <- value'
    val mutable mAXLEN : int = 0
    method mAXLEN = mAXLEN
    method set_mAXLEN value' = mAXLEN <- value'
    

    initializer
      begin
        nAME <- "TITLE_NAME";
        tEXT <- "TITLE_TEXT";
        vIEWNAMEKEY <- "Title";
        mAXLEN <- 255;
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleData"
  end
let () = java_register_constructor "TitleData" (fun arguments -> Obj.repr (new titleData (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "TitleData.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new titleData ())))


