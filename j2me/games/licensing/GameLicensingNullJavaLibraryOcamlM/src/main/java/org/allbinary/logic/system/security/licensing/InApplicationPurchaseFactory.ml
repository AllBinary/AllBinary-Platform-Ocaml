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
(* package org.allbinary.logic.system.security.licensing *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.logic.string.StringUtil *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "InApplicationPurchaseFactory.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "InApplicationPurchaseFactory.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class inApplicationPurchaseFactory () =
  object
    
    

    method init : 'any1 'any2. 'any1 * 'any2 -> unit = fun (_anyType, _stateObject) ->
        begin
        ()
        end
    

    method onCreate : 'any1 'any2. 'any1 * 'any2 -> unit = fun (_anyType, _stateObject) ->
        begin
        ()
        end
    

    method onStart () : unit =
        begin
        ()
        end
    

    method onResult : 'any3. int * int * 'any3 -> unit = fun ((_requestCode : int), (_resultCode : int), _data) ->
        begin
        ()
        end
    

    method onSaveState : 'any1. 'any1 -> unit = fun (_anyType) ->
        begin
        ()
        end
    

    method onStop () : unit =
        begin
        ()
        end
    

    method onDestroy () : unit =
        begin
        ()
        end
    

    method purchase : 'any1. 'any1 -> unit = fun (_lockableFeature) ->
        begin
        ()
        end [@@warning "-20"]
    

    method isPurchased : 'any1. 'any1 -> bool = fun (_lockableFeature) ->
        begin
        false
        end [@@warning "-20"]
    

    method add : 'any1. 'any1 -> unit = fun (_lockableFeature) ->
        begin
        ()
        end [@@warning "-20"]
    

    method getUserName () : string =
        begin
        (StringUtil.getInstance ())#eMPTY_STRING
        end
    

    method isEnabled () : bool =
        begin
        false
        end

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.system.security.licensing.InApplicationPurchaseFactory"
  end
let () = java_register_constructor "InApplicationPurchaseFactory" (fun arguments -> Obj.repr (new inApplicationPurchaseFactory (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "InApplicationPurchaseFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new inApplicationPurchaseFactory ())))


