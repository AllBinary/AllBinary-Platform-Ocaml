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
(* package admin.tags *)

open Allbinary_java [@@warning "-33"]

let pARENT : string = "TAG_PARENT"
let get_pARENT () = pARENT
let () = java_register_static "AbTagData.get_pARENT" (fun _ -> Obj.repr (get_pARENT ()))
class abTagData () =
  object
    

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "admin.tags.AbTagData"
  end
let () = java_register_constructor "AbTagData" (fun arguments -> Obj.repr (new abTagData (Obj.obj arguments)))


