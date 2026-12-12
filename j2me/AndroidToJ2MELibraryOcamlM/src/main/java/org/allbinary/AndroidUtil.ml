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
(* package org.allbinary *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import android.app.Activity *)
(* import android.os.Build *)

let nULL_ACTIVITY_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_nULL_ACTIVITY : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !nULL_ACTIVITY_cell with Lazy.Undefined -> java_null)
let set_nULL_ACTIVITY value' = nULL_ACTIVITY_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "AndroidUtil.get_nULL_ACTIVITY" (fun _ -> Obj.repr (get_nULL_ACTIVITY ()))
let () = java_register_static "AndroidUtil.set_nULL_ACTIVITY" (fun value' -> set_nULL_ACTIVITY value'; Obj.repr ())
let version_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_version : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !version_cell with Lazy.Undefined -> java_null)
let set_version value' = version_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "AndroidUtil.get_version" (fun _ -> Obj.repr (get_version ()))
let () = java_register_static "AndroidUtil.set_version" (fun value' -> set_version value'; Obj.repr ())

let isAndroid () : bool =
        begin
        true
        end

let () = java_register_static "AndroidUtil.isAndroid" (fun arguments -> Obj.repr (isAndroid (Obj.obj arguments)))
class androidUtil () =
  object

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.AndroidUtil"
  end
let () = java_register_constructor "AndroidUtil" (fun arguments -> Obj.repr (new androidUtil (Obj.obj arguments)))

let isMemoryRestrictive () : bool =
        try
        begin
        if ((Obj.obj (get_version ()) : int) < 30) then begin
            raise (Java_return (Obj.repr (true)))
        end;
        false
        end
        with Java_return value -> Obj.obj value
let () = java_register_static "AndroidUtil.isMemoryRestrictive" (fun arguments -> Obj.repr (isMemoryRestrictive (Obj.obj arguments)))

let () = nULL_ACTIVITY_cell := lazy (Obj.repr ((new Activity.activity ())))

let () = version_cell := lazy (Obj.repr ((Allbinary_java_exception.java_parse_int ((Build.get_vERSION ())#sDK))))


