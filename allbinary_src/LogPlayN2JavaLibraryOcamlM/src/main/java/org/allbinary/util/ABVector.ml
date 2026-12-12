(*
 
  AllBinary Open License Version 1 
  Copyright (c) 2026 AllBinary 
   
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
(* import java.util.Vector *)
(* import jsinterop.annotations.JsType *)

class aBVector () =
  object (self)
    inherit java_vector () as super
    

    method ensureCapacity ((minCapacity : int)) : unit =
        begin
        ignore (super#ensureCapacity (minCapacity))
        end [@@warning "-7"]
    

    method capacity () : int =
        begin
        (super#capacity ())
        end [@@warning "-7"]
    

    method size () : int =
        begin
        (super#size ())
        end [@@warning "-7"]
    

    method isEmpty () : bool =
        begin
        (super#isEmpty ())
        end [@@warning "-7"]
    

    method contains : 'any1. 'any1 -> bool = fun (obj) ->
        let obj = Obj.repr obj in
        begin
        (super#contains (obj))
        end [@@warning "-7"]
    

    method indexOf : 'any1. 'any1 -> int = fun (obj) ->
        let obj = Obj.repr obj in
        begin
        (super#indexOf (obj))
        end [@@warning "-7"]

    method indexOf_j1 : 'any1. 'any1 -> int = fun (obj) ->
        let obj = Obj.repr obj in
        begin
        (super#indexOf (obj))
        end [@@warning "-7"]
    

    method lastIndexOf : 'any1. 'any1 -> int = fun (obj) ->
        let obj = Obj.repr obj in
        begin
        (super#lastIndexOf (obj))
        end [@@warning "-7"]

    method lastIndexOf_j1 : 'any1. 'any1 -> int = fun (obj) ->
        let obj = Obj.repr obj in
        begin
        (super#lastIndexOf (obj))
        end [@@warning "-7"]
    

    method elementAt : 'return. int -> 'return = fun ((index : int)) ->
        begin
        (Obj.magic ((super#elementAt (index))))
        end [@@warning "-7"]
    

    method firstElement : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((super#firstElement ())))
        end [@@warning "-7"]
    

    method lastElement : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((super#lastElement ())))
        end [@@warning "-7"]
    

    method setElementAt_j2_E_int : 'any1. 'any1 * int -> unit = fun (obj, (index : int)) ->
        let obj = Obj.repr obj in
        begin
        ignore (super#setElementAt ((Obj.magic obj), index))
        end [@@warning "-7-20"]
    

    method removeElementAt ((index : int)) : unit =
        begin
        ignore (super#removeElementAt (index))
        end [@@warning "-7"]
    

    method addElement_j1_E : 'any1. 'any1 -> unit = fun (obj) ->
        let obj = Obj.repr obj in
        begin
        ignore (super#addElement ((Obj.magic obj)))
        end [@@warning "-7-20"]
    

    method insertElementAt_j2_E_int : 'any1. 'any1 * int -> unit = fun (obj, (index : int)) ->
        let obj = Obj.repr obj in
        begin
        ignore (super#insertElementAt ((Obj.magic obj), index))
        end [@@warning "-7-20"]
    

    method removeElement : 'any1. 'any1 -> bool = fun (obj) ->
        let obj = Obj.repr obj in
        begin
        (super#removeElement (obj))
        end [@@warning "-7"]
    

    method removeAllElements () : unit =
        begin
        ignore (super#removeAllElements ())
        end [@@warning "-7"]
    

    method clone () : Obj.t =
        begin
        (Obj.repr ((Oo.copy self)))
        end [@@warning "-7"]
    

    method toArray : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((super#toArray ())))
        end [@@warning "-7"]
    

    method set : 'any2 'return. int * 'any2 -> 'return = fun ((index : int), element) ->
        let element = Obj.repr element in
        begin
        (Obj.magic ((super#set (index, (Obj.magic element)))))
        end [@@warning "-7-20"]
    

    method add : 'any1. 'any1 -> bool = fun (element) ->
        let element = Obj.repr element in
        begin
        (super#add ((Obj.magic element)))
        end [@@warning "-7-20"]

    method add_j1 : 'any1. 'any1 -> bool = fun (element) ->
        let element = Obj.repr element in
        begin
        (super#add ((Obj.magic element)))
        end [@@warning "-7-20"]
    

    method remove : 'any1. 'any1 -> bool = fun (obj) ->
        let obj = Obj.repr obj in
        begin
        (super#remove (obj))
        end [@@warning "-7"]

    method remove_j1_Object : 'any1. 'any1 -> bool = fun (obj) ->
        let obj = Obj.repr obj in
        begin
        (super#remove (obj))
        end [@@warning "-7"]
    

    method add_j2 : 'any2. int * 'any2 -> unit = fun ((index : int), element) ->
        let element = Obj.repr element in
        begin
        ignore (super#add (index, (Obj.magic element)))
        end [@@warning "-7-20"]
    

    method remove_j1_int : 'return. int -> 'return = fun ((index : int)) ->
        begin
        (Obj.magic ((super#remove (index))))
        end [@@warning "-7"]
    

    method clear () : unit =
        begin
        ignore (super#clear ())
        end [@@warning "-7"]
    

    method equals : 'any1. 'any1 -> bool = fun (obj) ->
        let obj = Obj.repr obj in
        begin
        ((Obj.repr self) == (Obj.repr (obj)))
        end [@@warning "-7"]
    

    method hashCode () : int =
        begin
        (Oo.id self)
        end [@@warning "-7"]
    

    method toString () : string =
        begin
        (super#toString ())
        end [@@warning "-7"]
    

    method removeRange ((fromIndex : int), (toIndex : int)) : unit =
        begin
        ignore (super#removeRange (fromIndex, toIndex))
        end [@@warning "-7"]

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.util.ABVector"
  end
let () = java_register_constructor "ABVector" (fun arguments -> Obj.repr (new aBVector (Obj.obj arguments)))


