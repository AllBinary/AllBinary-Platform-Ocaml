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
(* package org.allbinary.logic.communication.http.file.upload *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.logic.io.file.AbFile *)
(* import org.allbinary.logic.io.path.AbPath *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "HttpFilePermissionsUtil.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "HttpFilePermissionsUtil.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class httpFilePermissionsUtil () =
  object
    

    method create : 'any1. 'any1 -> unit = fun (path) ->
        let path = Obj.repr path in
        begin
        let file : Obj.t ref = ref ((Obj.repr (Obj.magic (java_call_static "AbFile.createAbFileFromAbPath" (Obj.repr ((Obj.magic path))))))) in ();
        if (not ((Obj.magic (!file))#isFile ())) then begin
            ignore ((Obj.magic (!file))#createNewFile ())
        end
        end [@@warning "-20"]

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.communication.http.file.upload.HttpFilePermissionsUtil"
  end
let () = java_register_constructor "HttpFilePermissionsUtil" (fun arguments -> Obj.repr (new httpFilePermissionsUtil (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "HttpFilePermissionsUtil.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new httpFilePermissionsUtil ())))


