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
(* package org.allbinary.game.configuration.feature *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.game.configuration.event.ChangedGameFeatureListener *)
(* import org.allbinary.logic.StdUtil *)
(* import org.allbinary.util.ABHashtable *)

let hashtable_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_hashtable : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !hashtable_cell with Lazy.Undefined -> java_null)
let set_hashtable value' = hashtable_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "Feature.get_hashtable" (fun _ -> Obj.repr (get_hashtable ()))
let () = java_register_static "Feature.set_hashtable" (fun value' -> set_hashtable value'; Obj.repr ())
class feature ((name_arg : string)) =
  object (self)
    val mutable name : string = ""
    method name = name
    method set_name value' = name <- value'
    
    

    method toString () : string =
        begin
        (self#getName ())
        end
    

    method getName () : string =
        begin
        name
        end

    initializer
      begin
        ();
        name <- name_arg;
        ignore (Obj.magic (java_call_static "Feature.add" (Obj.repr (name_arg, (Obj.magic self)))));
        ignore ((Obj.magic (Allbinary_java_null.java_non_null "ChangedGameFeatureListener.getInstance" (java_call_static "ChangedGameFeatureListener.getInstance" (Obj.repr ()))))#add ((Obj.magic self)))
      end
    method jvmBinaryClassName () = "org.allbinary.game.configuration.feature.Feature"
  end
let () = java_register_constructor "Feature" (fun arguments -> Obj.repr (new feature (Obj.obj arguments)))

let getInstance : 'return. string -> 'return = fun ((name_arg : string)) ->
        begin
        (Obj.magic ((Obj.magic ((Obj.magic (get_hashtable ()))#get (name_arg)))))
        end

and add : 'any2. string * 'any2 -> unit = fun ((name_arg : string), gameFeature) ->
        let gameFeature = Obj.repr gameFeature in
        begin
        ignore ((Obj.magic (get_hashtable ()))#put (name_arg, (Obj.magic gameFeature)))
        end [@@warning "-20"]
let () = java_register_static "Feature.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))
let () = java_register_static "Feature.add" (fun arguments -> Obj.repr (add (Obj.obj arguments)))

let () = hashtable_cell := lazy (Obj.repr (((Obj.magic (Allbinary_java_null.java_non_null "StdUtil.getInstance" (java_call_static "StdUtil.getInstance" (Obj.repr ()))))#createHashtable ())))


