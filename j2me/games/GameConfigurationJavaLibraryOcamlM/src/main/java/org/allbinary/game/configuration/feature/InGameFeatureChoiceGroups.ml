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
(* import org.allbinary.logic.StdUtil *)
(* import org.allbinary.util.ABHashtable *)
(* import org.allbinary.util.BasicArrayList *)

let gameFeatureChoiceGroupsExclusive_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_gameFeatureChoiceGroupsExclusive : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !gameFeatureChoiceGroupsExclusive_cell with Lazy.Undefined -> java_null)
let set_gameFeatureChoiceGroupsExclusive value' = gameFeatureChoiceGroupsExclusive_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "InGameFeatureChoiceGroups.get_gameFeatureChoiceGroupsExclusive" (fun _ -> Obj.repr (get_gameFeatureChoiceGroupsExclusive ()))
let () = java_register_static "InGameFeatureChoiceGroups.set_gameFeatureChoiceGroupsExclusive" (fun value' -> set_gameFeatureChoiceGroupsExclusive value'; Obj.repr ())
let gameFeatureChoiceGroupsMultiple_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_gameFeatureChoiceGroupsMultiple : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !gameFeatureChoiceGroupsMultiple_cell with Lazy.Undefined -> java_null)
let set_gameFeatureChoiceGroupsMultiple value' = gameFeatureChoiceGroupsMultiple_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "InGameFeatureChoiceGroups.get_gameFeatureChoiceGroupsMultiple" (fun _ -> Obj.repr (get_gameFeatureChoiceGroupsMultiple ()))
let () = java_register_static "InGameFeatureChoiceGroups.set_gameFeatureChoiceGroupsMultiple" (fun value' -> set_gameFeatureChoiceGroupsMultiple value'; Obj.repr ())
class inGameFeatureChoiceGroups () =
  object
    val mutable hashtable : Obj.t = Obj.repr 0
    method hashtable : 'r. 'r = Obj.magic hashtable
    method set_hashtable : 'v. 'v -> unit = fun value' -> hashtable <- Obj.repr value'
    
    

    method get : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic hashtable)))
        end
    

    method add : 'any2. string * 'any2 -> unit = fun ((name : string), list) ->
        let list = Obj.repr list in
        begin
        ignore ((Obj.magic hashtable)#put (name, (Obj.magic list)))
        end [@@warning "-20"]

    initializer
      begin
        hashtable <- (Obj.repr ((Obj.magic (Allbinary_java_null.java_non_null "StdUtil.getInstance" (java_call_static "StdUtil.getInstance" (Obj.repr ()))))#createHashtable ()));
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.game.configuration.feature.InGameFeatureChoiceGroups"
  end [@@warning "-20"]
let () = java_register_constructor "InGameFeatureChoiceGroups" (fun arguments -> Obj.repr (new inGameFeatureChoiceGroups (Obj.obj arguments)))

let getExclusiveInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_gameFeatureChoiceGroupsExclusive ()))))
        end

and getMultipleInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_gameFeatureChoiceGroupsMultiple ()))))
        end
let () = java_register_static "InGameFeatureChoiceGroups.getExclusiveInstance" (fun arguments -> Obj.repr (getExclusiveInstance (Obj.obj arguments)))
let () = java_register_static "InGameFeatureChoiceGroups.getMultipleInstance" (fun arguments -> Obj.repr (getMultipleInstance (Obj.obj arguments)))

let () = gameFeatureChoiceGroupsExclusive_cell := lazy (Obj.repr ((new inGameFeatureChoiceGroups ())))

let () = gameFeatureChoiceGroupsMultiple_cell := lazy (Obj.repr ((new inGameFeatureChoiceGroups ())))


