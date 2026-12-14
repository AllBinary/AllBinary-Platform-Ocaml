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
(* package org.allbinary.logic.communication.http *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.util.BasicArrayList *)
(* import org.allbinary.util.BasicArrayListD *)
(* import org.allbinary.TsUtil *)
(* import org.allbinary.logic.StdUtil *)

let jstatic_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_jstatic : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !jstatic_cell with Lazy.Undefined -> java_null)
let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> ignore (get_jstatic () : Obj.t); Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "AcceptableResponseUtil.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "AcceptableResponseUtil.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class acceptableResponseUtil () =
  object
    val mutable candidateVector : BasicArrayList.basicArrayList = (Obj.magic 0)
    method candidateVector = candidateVector
    method set_candidateVector value' = candidateVector <- value'
    val mutable tagNameVector : BasicArrayList.basicArrayList = (Obj.magic 0)
    method tagNameVector = tagNameVector
    method set_tagNameVector value' = tagNameVector <- value'
    

    method get ((index : int)) : string =
        begin
        (Obj.magic (candidateVector#get (index)))
        end
    

    method getTagName ((index : int)) : string =
        begin
        (Obj.magic (tagNameVector#get (index)))
        end
    

    method size () : int =
        begin
        (candidateVector#size ())
        end

    initializer
      begin
        candidateVector <- ((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList);
        tagNameVector <- ((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList);
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.communication.http.AcceptableResponseUtil"
  end
let () = java_register_constructor "AcceptableResponseUtil" (fun arguments -> Obj.repr (new acceptableResponseUtil (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "AcceptableResponseUtil.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new acceptableResponseUtil ())))

let () = jstatic_cell := lazy (Obj.repr ((fun () ->
        begin
        ignore ((Obj.magic (Allbinary_java_null.java_non_null "TsUtil.getInstance" (java_call_static "TsUtil.getInstance" (Obj.repr ()))))#hashCode ((Obj.magic (java_call_static "AcceptableResponseFactory.getInstance" (Obj.repr ())))#hTML))
        end) ()))


