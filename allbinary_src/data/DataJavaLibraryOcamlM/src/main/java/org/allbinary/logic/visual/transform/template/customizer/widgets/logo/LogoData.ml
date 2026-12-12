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
(* package org.allbinary.logic.visual.transform.template.customizer.widgets.logo *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "LogoData.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "LogoData.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class logoData () =
  object
    val mutable nAME : string = ""
    method nAME = nAME
    method set_nAME value' = nAME <- value'
    val mutable iMAGEPATH : string = ""
    method iMAGEPATH = iMAGEPATH
    method set_iMAGEPATH value' = iMAGEPATH <- value'
    val mutable iMAGEFILENAME : string = ""
    method iMAGEFILENAME = iMAGEFILENAME
    method set_iMAGEFILENAME value' = iMAGEFILENAME <- value'
    val mutable iMAGE : string = ""
    method iMAGE = iMAGE
    method set_iMAGE value' = iMAGE <- value'
    

    initializer
      begin
        nAME <- "LOGO_NAME";
        iMAGEPATH <- "LOGO_IMAGE_PATH";
        iMAGEFILENAME <- "LOGO_IMAGE_FILE_NAME";
        iMAGE <- "LOGO_IMAGE";
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.visual.transform.template.customizer.widgets.logo.LogoData"
  end
let () = java_register_constructor "LogoData" (fun arguments -> Obj.repr (new logoData (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "LogoData.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new logoData ())))


