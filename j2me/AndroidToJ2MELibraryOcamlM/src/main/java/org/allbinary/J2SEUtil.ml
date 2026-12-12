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
(* package org.allbinary *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.util.HashMap *)
(* import java.util.Map *)
(* import java.util.Set *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "J2SEUtil.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "J2SEUtil.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class j2SEUtil () =
  object
    

    method getHashMapAsArray : 'return. java_hash_map -> 'return = fun ((hashMap : java_hash_map)) ->
        begin
        let objectArray : Obj.t array ref = ref (((hashMap#keySet ())#toArray ())) in ();
        (Obj.magic (!objectArray))
        end
    

    method getMapAsArray : 'any1 'return. 'any1 -> 'return = fun (map) ->
        let map = Obj.repr map in
        begin
        let objectArray : Obj.t array ref = ref ((((Obj.magic map)#keySet ())#toArray ())) in ();
        (Obj.magic (!objectArray))
        end [@@warning "-20"]
    

    method getSetAsArray : 'any1 'return. 'any1 -> 'return = fun (set) ->
        let set = Obj.repr set in
        begin
        let objectArray : Obj.t array ref = ref (((Obj.magic set)#toArray ())) in ();
        (Obj.magic (!objectArray))
        end [@@warning "-20"]

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.J2SEUtil"
  end
let () = java_register_constructor "J2SEUtil" (fun arguments -> Obj.repr (new j2SEUtil (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "J2SEUtil.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new j2SEUtil ())))


