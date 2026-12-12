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
(* package org.allbinary.game.layer.pickup *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.util.BasicArrayList *)
(* import org.allbinary.util.BasicArrayListD *)

let sINGLETON_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_sINGLETON : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !sINGLETON_cell with Lazy.Undefined -> java_null)
let set_sINGLETON value' = sINGLETON_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "CountedPickedUpLayerInterfaceFactoryPool.get_sINGLETON" (fun _ -> Obj.repr (get_sINGLETON ()))
let () = java_register_static "CountedPickedUpLayerInterfaceFactoryPool.set_sINGLETON" (fun value' -> set_sINGLETON value'; Obj.repr ())
class countedPickedUpLayerInterfaceFactoryPool () =
  object
    val mutable list : BasicArrayList.basicArrayList = (Obj.magic 0)
    method list = list
    method set_list value' = list <- value'
    
    

    method getList : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic (list))
        end

    initializer
      begin
        ();
        list <- ((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList)
      end
    method jvmBinaryClassName () = "org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactoryPool"
  end
let () = java_register_constructor "CountedPickedUpLayerInterfaceFactoryPool" (fun arguments -> Obj.repr (new countedPickedUpLayerInterfaceFactoryPool (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_sINGLETON ()))))
        end

and init () : unit =
        begin
        set_sINGLETON ((new countedPickedUpLayerInterfaceFactoryPool ()))
        end
let () = java_register_static "CountedPickedUpLayerInterfaceFactoryPool.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))
let () = java_register_static "CountedPickedUpLayerInterfaceFactoryPool.init" (fun arguments -> Obj.repr (init (Obj.obj arguments)))

let () = sINGLETON_cell := lazy (Obj.repr ((new countedPickedUpLayerInterfaceFactoryPool ())))


