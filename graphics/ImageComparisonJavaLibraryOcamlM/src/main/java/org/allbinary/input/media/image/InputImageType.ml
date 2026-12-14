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
(* package org.allbinary.input.media.image *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.util.HashMap *)
(* import org.allbinary.util.BasicArrayList *)
(* import org.allbinary.util.BasicArrayListD *)
(* import org.allbinary.logic.StdUtil *)

let hashMap_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_hashMap : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !hashMap_cell with Lazy.Undefined -> java_null)
let set_hashMap value' = hashMap_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "InputImageType.get_hashMap" (fun _ -> Obj.repr (get_hashMap ()))
let () = java_register_static "InputImageType.set_hashMap" (fun value' -> set_hashMap value'; Obj.repr ())
let tYPE_VECTOR_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_tYPE_VECTOR : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !tYPE_VECTOR_cell with Lazy.Undefined -> java_null)
let set_tYPE_VECTOR value' = tYPE_VECTOR_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "InputImageType.get_tYPE_VECTOR" (fun _ -> Obj.repr (get_tYPE_VECTOR ()))
let () = java_register_static "InputImageType.set_tYPE_VECTOR" (fun value' -> set_tYPE_VECTOR value'; Obj.repr ())
let cAPTURE_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_cAPTURE : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !cAPTURE_cell with Lazy.Undefined -> java_null)
let set_cAPTURE value' = cAPTURE_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "InputImageType.get_cAPTURE" (fun _ -> Obj.repr (get_cAPTURE ()))
let () = java_register_static "InputImageType.set_cAPTURE" (fun value' -> set_cAPTURE value'; Obj.repr ())
let cOMPARISON_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_cOMPARISON : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !cOMPARISON_cell with Lazy.Undefined -> java_null)
let set_cOMPARISON value' = cOMPARISON_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "InputImageType.get_cOMPARISON" (fun _ -> Obj.repr (get_cOMPARISON ()))
let () = java_register_static "InputImageType.set_cOMPARISON" (fun value' -> set_cOMPARISON value'; Obj.repr ())
let mOTION_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_mOTION : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !mOTION_cell with Lazy.Undefined -> java_null)
let set_mOTION value' = mOTION_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "InputImageType.get_mOTION" (fun _ -> Obj.repr (get_mOTION ()))
let () = java_register_static "InputImageType.set_mOTION" (fun value' -> set_mOTION value'; Obj.repr ())
class inputImageType ((name_arg : string), (index_arg : int)) =
  object (self)
    val mutable name : string = ""
    method name = name
    method set_name value' = name <- value'
    val mutable index : int = 0
    method index = index
    method set_index value' = index <- value'
    
    

    method toString () : string =
        begin
        ("ImageType: " ^ (self#getName ()))
        end
    

    method getName () : string =
        begin
        name
        end
    

    method getIndex () : int =
        begin
        index
        end

    initializer
      begin
        ();
        name <- name_arg;
        index <- index_arg;
        ignore ((Obj.obj (get_tYPE_VECTOR ()) : BasicArrayList.basicArrayList)#add ((Obj.magic self)));
        ignore ((Obj.obj (get_hashMap ()) : java_hash_map)#put ((self#getName ()), (Obj.magic self)))
      end
    method jvmBinaryClassName () = "org.allbinary.input.media.image.InputImageType"
  end
let () = java_register_constructor "InputImageType" (fun arguments -> Obj.repr (new inputImageType (Obj.obj arguments)))

let getInstance : 'return. string -> 'return = fun ((imageTypeString : string)) ->
        begin
        (Obj.magic ((Obj.magic ((Obj.obj (get_hashMap ()) : java_hash_map)#get (imageTypeString)))))
        end

and getAllAsVector : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.obj (get_tYPE_VECTOR ()) : BasicArrayList.basicArrayList)))
        end
let () = java_register_static "InputImageType.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))
let () = java_register_static "InputImageType.getAllAsVector" (fun arguments -> Obj.repr (getAllAsVector (Obj.obj arguments)))

let () = hashMap_cell := lazy (Obj.repr (((Obj.magic (Allbinary_java_null.java_non_null "StdUtil.getInstance" (java_call_static "StdUtil.getInstance" (Obj.repr ()))))#createHashMap ())))

let () = tYPE_VECTOR_cell := lazy (Obj.repr ((new BasicArrayListD.basicArrayListD ())))

let () = cAPTURE_cell := lazy (Obj.repr ((new inputImageType ("Capture", 0))))

let () = cOMPARISON_cell := lazy (Obj.repr ((new inputImageType ("Comparison", 1))))

let () = mOTION_cell := lazy (Obj.repr ((new inputImageType ("Motion", 2))))


