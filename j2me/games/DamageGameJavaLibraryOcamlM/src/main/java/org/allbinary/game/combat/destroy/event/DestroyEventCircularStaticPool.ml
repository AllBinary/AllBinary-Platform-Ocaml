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
(* package org.allbinary.game.combat.destroy.event *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas *)
(* import org.allbinary.layer.AllBinaryLayer *)
(* import org.allbinary.logic.util.event.AllBinaryEventCircularPool *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "DestroyEventCircularStaticPool.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "DestroyEventCircularStaticPool.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class destroyEventCircularStaticPool () =
  object
    val mutable eVENT_POOL : AllBinaryEventCircularPool.allBinaryEventCircularPool = (Obj.magic 0)
    method eVENT_POOL = eVENT_POOL
    method set_eVENT_POOL value' = eVENT_POOL <- value'
    
    

    method init : 'any1. 'any1 -> unit = fun (combatGameCanvas) ->
        let combatGameCanvas = Obj.repr combatGameCanvas in
        begin
        ignore (eVENT_POOL#initAllBinaryEventCircularPool ((new DestroyEventFactory.destroyEventFactory ((Obj.magic combatGameCanvas)))))
        end [@@warning "-20"]
    

    method getInstanceForLayer : 'any1 'return. 'any1 -> 'return = fun (layerInterface) ->
        let layerInterface = Obj.repr layerInterface in
        begin
        let destroyedEvent : DestroyedEvent.destroyedEvent ref = ref (((Obj.magic (eVENT_POOL#getNextInstance ())) :> DestroyedEvent.destroyedEvent)) in ();
        ignore ((!destroyedEvent)#setLayerInterfaceForCircularStaticPool ((Obj.magic layerInterface)));
        (Obj.magic (!destroyedEvent))
        end [@@warning "-20"]

    initializer
      begin
        eVENT_POOL <- ((new AllBinaryEventCircularPool.allBinaryEventCircularPool (20)) :> AllBinaryEventCircularPool.allBinaryEventCircularPool);
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.game.combat.destroy.event.DestroyEventCircularStaticPool"
  end
let () = java_register_constructor "DestroyEventCircularStaticPool" (fun arguments -> Obj.repr (new destroyEventCircularStaticPool (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "DestroyEventCircularStaticPool.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new destroyEventCircularStaticPool ())))


