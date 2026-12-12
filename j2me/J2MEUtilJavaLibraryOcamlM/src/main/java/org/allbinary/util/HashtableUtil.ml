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
(* package org.allbinary.util *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.util.Enumeration *)
(* import jsinterop.annotations.JsType *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "HashtableUtil.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "HashtableUtil.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class hashtableUtil () =
  object
    val mutable enumerationUtil : EnumerationUtil.enumerationUtil = (Obj.magic 0)
    method enumerationUtil = enumerationUtil
    method set_enumerationUtil value' = enumerationUtil <- value'
    

    method putAll : 'any1 'any2. 'any1 * 'any2 -> unit = fun (fromHashtable, hashtable) ->
        let fromHashtable = Obj.repr fromHashtable in
        let hashtable = Obj.repr hashtable in
        begin
        let enumeration : java_enumeration ref = ref ((((Obj.magic fromHashtable)#keys ()) :> java_enumeration)) in ();
        let keyCanBeNull : Obj.t ref = ref ((Obj.repr (Obj.magic 0))) in ();
        let valueCanBeNull : Obj.t ref = ref ((Obj.repr (Obj.magic 0))) in ();
        while (enumerationUtil#hasMoreElements (!enumeration)) do
            keyCanBeNull := (Obj.repr ((enumerationUtil#nextElement (!enumeration))));
            valueCanBeNull := (Obj.repr (((Obj.magic hashtable)#get (!keyCanBeNull))));
            if ((Obj.repr (!valueCanBeNull)) == (Obj.repr ((Obj.magic 0)))) then begin
                ()
            end else begin
                ignore ((Obj.magic hashtable)#put (!keyCanBeNull, !valueCanBeNull))
            end
        done
        end [@@warning "-20"]
    

    method getKeysAsArray : 'any1 'return. 'any1 -> 'return = fun (hashtable) ->
        let hashtable = Obj.repr hashtable in
        begin
        let objectArray : Obj.t array ref = ref ((Array.make (((Obj.magic hashtable)#size ())) (Obj.magic 0))) in ();
        let index : int ref = ref (0) in ();
        let enumeration : java_enumeration ref = ref ((((Obj.magic hashtable)#keys ()) :> java_enumeration)) in ();
        while (enumerationUtil#hasMoreElements (!enumeration)) do
            !objectArray.((let value = !index in index := !index + 1; value)) <- (Obj.repr ((enumerationUtil#nextElement (!enumeration))))
        done;
        (Obj.magic (!objectArray))
        end [@@warning "-20"]
    

    method getKeysAsList : 'any1 'return. 'any1 -> 'return = fun (hashtable) ->
        let hashtable = Obj.repr hashtable in
        begin
        let list : BasicArrayList.basicArrayList ref = ref (((new BasicArrayListS.basicArrayListS (((Obj.magic hashtable)#size ()))) :> BasicArrayList.basicArrayList)) in ();
        let enumeration : java_enumeration ref = ref ((((Obj.magic hashtable)#keys ()) :> java_enumeration)) in ();
        while (enumerationUtil#hasMoreElements (!enumeration)) do
            ignore ((!list)#add ((enumerationUtil#nextElement (!enumeration))))
        done;
        (Obj.magic (!list))
        end [@@warning "-20"]

    initializer
      begin
        enumerationUtil <- ((EnumerationUtil.getInstance ()) :> EnumerationUtil.enumerationUtil);
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.util.HashtableUtil"
  end
let () = java_register_constructor "HashtableUtil" (fun arguments -> Obj.repr (new hashtableUtil (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "HashtableUtil.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new hashtableUtil ())))


