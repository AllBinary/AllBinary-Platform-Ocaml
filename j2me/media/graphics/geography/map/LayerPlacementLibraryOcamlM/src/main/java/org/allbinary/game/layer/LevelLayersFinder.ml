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
(* package org.allbinary.game.layer *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.util.Enumeration *)
(* import org.allbinary.layer.Layer *)
(* import org.allbinary.logic.math.SmallIntegerSingletonFactory *)
(* import org.allbinary.util.ABHashtable *)
(* import org.allbinary.util.BasicArrayList *)
(* import org.allbinary.util.BasicArrayListD *)
(* import org.allbinary.util.EnumerationUtil *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "LevelLayersFinder.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "LevelLayersFinder.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class levelLayersFinder () =
  object
    val mutable enumerationUtil : EnumerationUtil.enumerationUtil = (Obj.magic 0)
    method enumerationUtil = enumerationUtil
    method set_enumerationUtil value' = enumerationUtil <- value'
    

    method get : 'any1 'return. 'any1 -> 'return = fun (hashtable) ->
        let hashtable = Obj.repr hashtable in
        begin
        let smallIntegerSingletonFactory : SmallIntegerSingletonFactory.smallIntegerSingletonFactory ref = ref (((SmallIntegerSingletonFactory.getInstance ()) :> SmallIntegerSingletonFactory.smallIntegerSingletonFactory)) in ();
        let list : BasicArrayList.basicArrayList ref = ref (((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList)) in ();
        let enumeration : java_enumeration ref = ref ((((Obj.magic hashtable)#keys ()) :> java_enumeration)) in ();
        let layerHashtableCanBeNull : Obj.t ref = ref ((Obj.repr (Obj.magic 0))) in ();
        let integerCanBeNull : int ref = ref ((Obj.magic 0)) in ();
        let cachedIntegerCanBeNull : int ref = ref ((Obj.magic 0)) in ();
        while (enumerationUtil#hasMoreElements (!enumeration)) do
            layerHashtableCanBeNull := Obj.repr ((Obj.magic ((Obj.magic hashtable)#get ((Obj.magic (enumerationUtil#nextElement (!enumeration)))))));
            integerCanBeNull := (Obj.magic ((Obj.magic (!layerHashtableCanBeNull))#get ((Obj.magic (Layer.get_iD ())))));
            cachedIntegerCanBeNull := ((!smallIntegerSingletonFactory)#getAt ((!integerCanBeNull)));
            if (not ((!list)#contains (!cachedIntegerCanBeNull))) then begin
                ignore ((!list)#add (!cachedIntegerCanBeNull))
            end
        done;
        (Obj.magic (!list))
        end [@@warning "-20"]

    initializer
      begin
        enumerationUtil <- ((EnumerationUtil.getInstance ()) :> EnumerationUtil.enumerationUtil);
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.game.layer.LevelLayersFinder"
  end
let () = java_register_constructor "LevelLayersFinder" (fun arguments -> Obj.repr (new levelLayersFinder (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "LevelLayersFinder.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new levelLayersFinder ())))


