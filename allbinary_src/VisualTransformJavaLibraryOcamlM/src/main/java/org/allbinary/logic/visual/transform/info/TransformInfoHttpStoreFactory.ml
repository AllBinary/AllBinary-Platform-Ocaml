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
(* package org.allbinary.logic.visual.transform.info *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.util.HashMap *)
(* import javax.servlet.jsp.PageContext *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "TransformInfoHttpStoreFactory.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "TransformInfoHttpStoreFactory.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class transformInfoHttpStoreFactory () =
  object
    
    

    method getInstance : 'any3 'return. java_hash_map * java_hash_map * 'any3 -> 'return = fun ((databaseHashMap : java_hash_map), (propertiesHashMap : java_hash_map), pageContext) ->
        let pageContext = Obj.repr pageContext in
        begin
        (Obj.magic ((Obj.obj (java_new "TransformInfoHttpStore:3_HashMap_HashMap_PageContext" (Obj.repr (databaseHashMap, propertiesHashMap, (Obj.magic pageContext)))))))
        end [@@warning "-20"]

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.visual.transform.info.TransformInfoHttpStoreFactory"
  end
let () = java_register_constructor "TransformInfoHttpStoreFactory" (fun arguments -> Obj.repr (new transformInfoHttpStoreFactory (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "TransformInfoHttpStoreFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new transformInfoHttpStoreFactory ())))


