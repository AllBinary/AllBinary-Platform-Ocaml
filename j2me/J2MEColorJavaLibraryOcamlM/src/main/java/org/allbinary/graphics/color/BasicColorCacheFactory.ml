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
(* package org.allbinary.graphics.color *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.logic.StdUtil *)
(* import org.allbinary.util.ABHashtable *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "BasicColorCacheFactory.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "BasicColorCacheFactory.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class basicColorCacheFactory () =
  object
    val mutable hashtable : Obj.t = Obj.repr 0
    method hashtable : 'r. 'r = Obj.magic hashtable
    method set_hashtable : 'v. 'v -> unit = fun value' -> hashtable <- Obj.repr value'
    
    

    method add : 'any1. 'any1 -> unit = fun (basicDefaultColor) ->
        let basicDefaultColor = Obj.repr basicDefaultColor in
        begin
        ignore ((Obj.magic hashtable)#put (((Obj.magic basicDefaultColor)#intValue ()), (Obj.magic basicDefaultColor)))
        end [@@warning "-20"]
    

    method getAndOrCreate : 'return. int -> 'return = fun ((integer : int)) ->
        begin
        let basicColor : BasicColor.basicColor ref = ref (((Obj.magic ((Obj.magic hashtable)#get (integer))) :> BasicColor.basicColor)) in ();
        if ((Obj.repr (!basicColor)) == (Obj.repr ((Obj.magic 0)))) then begin
            basicColor := ((BasicColorFactory.getInstance ())#createInstance (integer));
            ignore ((Obj.magic hashtable)#put (integer, !basicColor))
        end;
        (Obj.magic (!basicColor))
        end

    initializer
      begin
        hashtable <- (Obj.repr ((Obj.magic (Allbinary_java_null.java_non_null "StdUtil.getInstance" (java_call_static "StdUtil.getInstance" (Obj.repr ()))))#createHashtable ()));
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.graphics.color.BasicColorCacheFactory"
  end [@@warning "-20"]
let () = java_register_constructor "BasicColorCacheFactory" (fun arguments -> Obj.repr (new basicColorCacheFactory (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "BasicColorCacheFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new basicColorCacheFactory ())))


