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
(* package org.allbinary.android *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import android.os.Parcelable *)
(* import android.os.Parcel *)

let nULL_PARCELABLE_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_nULL_PARCELABLE : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !nULL_PARCELABLE_cell with Lazy.Undefined -> java_null)
let set_nULL_PARCELABLE value' = nULL_PARCELABLE_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "NullParcelable.get_nULL_PARCELABLE" (fun _ -> Obj.repr (get_nULL_PARCELABLE ()))
let () = java_register_static "NullParcelable.set_nULL_PARCELABLE" (fun value' -> set_nULL_PARCELABLE value'; Obj.repr ())
class nullParcelable () =
  object
    

    method describeContents () : int =
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method writeToParcel : 'any1. 'any1 * int -> unit = fun (_dest, (_flags : int)) ->
        begin
        ()
        end [@@warning "-20"]

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.android.NullParcelable"
  end
let () = java_register_constructor "NullParcelable" (fun arguments -> Obj.repr (new nullParcelable (Obj.obj arguments)))

let () = nULL_PARCELABLE_cell := lazy (Obj.repr ((new nullParcelable ())))


