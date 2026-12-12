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
(* package org.allbinary.logic.communication.log.config.type *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.util.BasicArrayList *)
(* import org.allbinary.util.BasicArrayListD *)

let lOGGING_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_lOGGING : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !lOGGING_cell with Lazy.Undefined -> java_null)
let set_lOGGING value' = lOGGING_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "LogConfigTypes.get_lOGGING" (fun _ -> Obj.repr (get_lOGGING ()))
let () = java_register_static "LogConfigTypes.set_lOGGING" (fun value' -> set_lOGGING value'; Obj.repr ())
class logConfigTypes () =
  object
    

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.communication.log.config.type.LogConfigTypes"
  end
let () = java_register_constructor "LogConfigTypes" (fun arguments -> Obj.repr (new logConfigTypes (Obj.obj arguments)))

let () = lOGGING_cell := lazy (Obj.repr ((new BasicArrayListD.basicArrayListD ())))


