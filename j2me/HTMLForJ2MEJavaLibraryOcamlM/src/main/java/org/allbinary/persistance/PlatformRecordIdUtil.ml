(*
 
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
*)
(* Generated Code Do Not Modify *)
(* package org.allbinary.persistance *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.string.CommonSeps *)
(* import org.allbinary.logic.string.StringMaker *)
(* import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "PlatformRecordIdUtil.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "PlatformRecordIdUtil.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class platformRecordIdUtil () =
  object
    val mutable pLATFORM_SHORT_NAME : string = ""
    method pLATFORM_SHORT_NAME = pLATFORM_SHORT_NAME
    method set_pLATFORM_SHORT_NAME value' = pLATFORM_SHORT_NAME <- value'
    

    method getRecordId : 'any1. 'any1 * string -> string = fun (abeClientInformation, (baseRecordId : string)) ->
        let abeClientInformation = Obj.repr abeClientInformation in
        begin
        (java_string_of (Obj.repr (((((new StringMaker.stringMaker ())#append (((Obj.magic abeClientInformation)#toShortString ())))#append ((CommonSeps.getInstance ())#uNDERSCORE))#append (pLATFORM_SHORT_NAME))#append (baseRecordId))))
        end [@@warning "-20"]

    initializer
      begin
        pLATFORM_SHORT_NAME <- "HTML";
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.persistance.PlatformRecordIdUtil"
  end
let () = java_register_constructor "PlatformRecordIdUtil" (fun arguments -> Obj.repr (new platformRecordIdUtil (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "PlatformRecordIdUtil.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new platformRecordIdUtil ())))


