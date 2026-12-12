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
(* package org.allbinary.logic.system.security.crypt.jcehelper *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.logic.NullUtil *)

let nULL_SECRET_COMPOSITE_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_nULL_SECRET_COMPOSITE : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !nULL_SECRET_COMPOSITE_cell with Lazy.Undefined -> java_null)
let set_nULL_SECRET_COMPOSITE value' = nULL_SECRET_COMPOSITE_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "BaseSecretComposite.get_nULL_SECRET_COMPOSITE" (fun _ -> Obj.repr (get_nULL_SECRET_COMPOSITE ()))
let () = java_register_static "BaseSecretComposite.set_nULL_SECRET_COMPOSITE" (fun value' -> set_nULL_SECRET_COMPOSITE value'; Obj.repr ())
class baseSecretComposite () =
  object
    

    method encrypt ((_array : int array)) : int array =
        begin
        (NullUtil.getInstance ())#nULL_BYTE_ARRAY
        end
    

    method decrypt ((_array : int array)) : int array =
        begin
        (NullUtil.getInstance ())#nULL_BYTE_ARRAY
        end

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.system.security.crypt.jcehelper.BaseSecretComposite"
  end
let () = java_register_constructor "BaseSecretComposite" (fun arguments -> Obj.repr (new baseSecretComposite (Obj.obj arguments)))

let () = nULL_SECRET_COMPOSITE_cell := lazy (Obj.repr ((new baseSecretComposite ())))


