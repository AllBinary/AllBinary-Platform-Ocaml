(*
 
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
*)
(* Generated Code Do Not Modify *)
(* package org.allbinary.data.tree.dom *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "URIResolverStrings.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "URIResolverStrings.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class uRIResolverStrings () =
  object
    val mutable iMPORT_URL : string = ""
    method iMPORT_URL = iMPORT_URL
    method set_iMPORT_URL value' = iMPORT_URL <- value'
    val mutable aTTEMPT : string = ""
    method aTTEMPT = aTTEMPT
    method set_aTTEMPT value' = aTTEMPT <- value'
    val mutable bASE : string = ""
    method bASE = bASE
    method set_bASE value' = bASE <- value'
    val mutable nEW_PATH : string = ""
    method nEW_PATH = nEW_PATH
    method set_nEW_PATH value' = nEW_PATH <- value'
    val mutable nOTE : string = ""
    method nOTE = nOTE
    method set_nOTE value' = nOTE <- value'
    val mutable uRL_GLOBAL : string = ""
    method uRL_GLOBAL = uRL_GLOBAL
    method set_uRL_GLOBAL value' = uRL_GLOBAL <- value'
    val mutable rEQUIRED_EXTENSION : string = ""
    method rEQUIRED_EXTENSION = rEQUIRED_EXTENSION
    method set_rEQUIRED_EXTENSION value' = rEQUIRED_EXTENSION <- value'
    val mutable rESOLVE : string = ""
    method rESOLVE = rESOLVE
    method set_rESOLVE value' = rESOLVE <- value'

    initializer
      begin
        iMPORT_URL <- "/{import url}";
        aTTEMPT <- "attempt to use xsl:import: href=";
        bASE <- "\nBase= ";
        nEW_PATH <- "\nNew path= ";
        nOTE <- "\nNote: ";
        uRL_GLOBAL <- " is a urlglobal";
        rEQUIRED_EXTENSION <- "\nRequired Extension: ";
        rESOLVE <- "resolve";
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.data.tree.dom.URIResolverStrings"
  end
let () = java_register_constructor "URIResolverStrings" (fun arguments -> Obj.repr (new uRIResolverStrings (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "URIResolverStrings.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new uRIResolverStrings ())))


