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
(* package org.allbinary.logic.util.event *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import jsinterop.annotations.JsType *)
(* import org.allbinary.logic.NullUtil *)
(* import jsinterop.annotations.JsMethod *)
(* import jsinterop.annotations.JsConstructor *)
(* import jsinterop.annotations.JsProperty *)

let nULL_EVENT_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_nULL_EVENT : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !nULL_EVENT_cell with Lazy.Undefined -> java_null)
let set_nULL_EVENT value' = nULL_EVENT_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "AllBinaryEventObject.get_nULL_EVENT" (fun _ -> Obj.repr (get_nULL_EVENT ()))
let () = java_register_static "AllBinaryEventObject.set_nULL_EVENT" (fun value' -> set_nULL_EVENT value'; Obj.repr ())
class allBinaryEventObject ((anyType : Obj.t)) =
  object
    val mutable source : Obj.t = (Obj.magic 0)
    method source = source
    method set_source value' = source <- value'
    
    

    method getSource () : Obj.t =
        begin
        (Obj.repr (source))
        end
    

    method setSource : 'any1. 'any1 -> unit = fun (source_arg) ->
        let source_arg = Obj.repr source_arg in
        begin
        source <- (Obj.repr (source_arg))
        end

    initializer
      begin
        ();
        source <- (Obj.repr (anyType))
      end
    method jvmBinaryClassName () = "org.allbinary.logic.util.event.AllBinaryEventObject"
  end
let () = java_register_constructor "AllBinaryEventObject" (fun arguments -> Obj.repr (new allBinaryEventObject (Obj.obj arguments)))

let () = nULL_EVENT_cell := lazy (Obj.repr ((new allBinaryEventObject ((Obj.repr ((NullUtil.getInstance ())#nULL_OBJECT))))))


