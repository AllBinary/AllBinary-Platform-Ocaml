(* Generated Code Do Not Modify *)
(* package org.allbinary.game.layer.drop *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.layer.AllBinaryLayerFactoryInterface *)
(* import org.allbinary.util.BasicArrayList *)
(* import org.allbinary.util.BasicArrayListD *)
(* import org.allbinary.util.BasicArrayListUtil *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "PlacedLayerFactory.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "PlacedLayerFactory.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class placedLayerFactory () =
  object
    val mutable list : BasicArrayList.basicArrayList = (Obj.magic 0)
    method list = list
    method set_list value' = list <- value'
    val mutable basicArrayListUtil : BasicArrayListUtil.basicArrayListUtil = (Obj.magic 0)
    method basicArrayListUtil = basicArrayListUtil
    method set_basicArrayListUtil value' = basicArrayListUtil <- value'
    
    

    method clear () : unit =
        begin
        ignore (list#clear ())
        end
    

    method getSize () : int =
        begin
        (list#size ())
        end
    

    method getRandomInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (basicArrayListUtil#getRandom (list)))))
        end
    

    method add : 'any1. 'any1 -> unit = fun (layerInterfaceFactoryInterface) ->
        let layerInterfaceFactoryInterface = Obj.repr layerInterfaceFactoryInterface in
        begin
        ignore (list#add ((Obj.magic layerInterfaceFactoryInterface)))
        end [@@warning "-20"]

    initializer
      begin
        list <- ((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList);
        basicArrayListUtil <- ((BasicArrayListUtil.getInstance ()) :> BasicArrayListUtil.basicArrayListUtil);
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.game.layer.drop.PlacedLayerFactory"
  end
let () = java_register_constructor "PlacedLayerFactory" (fun arguments -> Obj.repr (new placedLayerFactory (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "PlacedLayerFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new placedLayerFactory ())))


