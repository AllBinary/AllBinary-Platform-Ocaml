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
(* package org.allbinary *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]

let threedResources_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_threedResources : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !threedResources_cell with Lazy.Undefined -> java_null)
let set_threedResources value' = threedResources_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "ThreedResources.get_threedResources" (fun _ -> Obj.repr (get_threedResources ()))
let () = java_register_static "ThreedResources.set_threedResources" (fun value' -> set_threedResources value'; Obj.repr ())
class threedResources () =
  object
    

    method add () : unit =
        begin
        ()
        end

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.ThreedResources"
  end
let () = java_register_constructor "ThreedResources" (fun arguments -> Obj.repr (new threedResources (Obj.obj arguments)))

let getThreedResources : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_threedResources ()))))
        end
let () = java_register_static "ThreedResources.getThreedResources" (fun arguments -> Obj.repr (getThreedResources (Obj.obj arguments)))

let () = threedResources_cell := lazy (Obj.repr ((new threedResources ())))


