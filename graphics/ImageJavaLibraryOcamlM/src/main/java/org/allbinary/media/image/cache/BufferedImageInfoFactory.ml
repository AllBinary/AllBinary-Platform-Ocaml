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
(* package org.allbinary.media.image.cache *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.util.HashMap *)
(* import org.allbinary.logic.StdUtil *)
(* import org.allbinary.logic.string.StringMaker *)

let hashMap_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_hashMap : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !hashMap_cell with Lazy.Undefined -> java_null)
let set_hashMap value' = hashMap_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "BufferedImageInfoFactory.get_hashMap" (fun _ -> Obj.repr (get_hashMap ()))
let () = java_register_static "BufferedImageInfoFactory.set_hashMap" (fun value' -> set_hashMap value'; Obj.repr ())
class bufferedImageInfoFactory () =
  object
    

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.media.image.cache.BufferedImageInfoFactory"
  end
let () = java_register_constructor "BufferedImageInfoFactory" (fun arguments -> Obj.repr (new bufferedImageInfoFactory (Obj.obj arguments)))

let getInstance : 'return. int * int * int -> 'return = fun ((width : int), (height : int), (type_ : int)) ->
        begin
        let stringbuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
        ignore ((!stringbuffer)#appendint (width));
        ignore ((!stringbuffer)#appendint (height));
        ignore ((!stringbuffer)#appendint (type_));
        let key : string ref = ref ((java_string_of (Obj.repr (!stringbuffer)))) in ();
        let bufferedImageInfo : BufferedImageInfo.bufferedImageInfo ref = ref (((Obj.magic ((Obj.obj (get_hashMap ()) : java_hash_map)#get (!key))) :> BufferedImageInfo.bufferedImageInfo)) in ();
        if ((Obj.repr (!bufferedImageInfo)) == (Obj.repr ((Obj.magic 0)))) then begin
            bufferedImageInfo := (new BufferedImageInfo.bufferedImageInfo (width, height, type_));
            ignore ((Obj.obj (get_hashMap ()) : java_hash_map)#put (!key, !bufferedImageInfo))
        end;
        (Obj.magic (!bufferedImageInfo))
        end
let () = java_register_static "BufferedImageInfoFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = hashMap_cell := lazy (Obj.repr (((Obj.magic (Allbinary_java_null.java_non_null "StdUtil.getInstance" (java_call_static "StdUtil.getInstance" (Obj.repr ()))))#createHashMap ())))


