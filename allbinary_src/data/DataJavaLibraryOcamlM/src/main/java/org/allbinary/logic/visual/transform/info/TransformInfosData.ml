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
(* package org.allbinary.logic.visual.transform.info *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "TransformInfosData.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "TransformInfosData.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class transformInfosData () =
  object
    val mutable nAME : string = ""
    method nAME = nAME
    method set_nAME value' = nAME <- value'
    val mutable gROUP : string = ""
    method gROUP = gROUP
    method set_gROUP value' = gROUP <- value'
    val mutable aLL : string = ""
    method aLL = aLL
    method set_aLL value' = aLL <- value'
    val mutable pREVIEW : string = ""
    method pREVIEW = pREVIEW
    method set_pREVIEW value' = pREVIEW <- value'
    val mutable sMALL_PREVIEW : string = ""
    method sMALL_PREVIEW = sMALL_PREVIEW
    method set_sMALL_PREVIEW value' = sMALL_PREVIEW <- value'
    

    initializer
      begin
        nAME <- "TRANSFORM_INFOS_NAME";
        gROUP <- "TRANSFORM_INFOS_GROUP";
        aLL <- "TRANSFORM_INFOS_ALL";
        pREVIEW <- "TRANSFORM_INFOS_PREVIEW";
        sMALL_PREVIEW <- "TRANSFORM_INFOS_SMALL_PREVIEW";
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.visual.transform.info.TransformInfosData"
  end
let () = java_register_constructor "TransformInfosData" (fun arguments -> Obj.repr (new transformInfosData (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "TransformInfosData.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new transformInfosData ())))


