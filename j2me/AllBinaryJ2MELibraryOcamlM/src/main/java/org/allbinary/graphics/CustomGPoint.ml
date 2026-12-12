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
(* package org.allbinary.graphics *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]

let nULL_CUSTOM_POINT_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_nULL_CUSTOM_POINT : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !nULL_CUSTOM_POINT_cell with Lazy.Undefined -> java_null)
let set_nULL_CUSTOM_POINT value' = nULL_CUSTOM_POINT_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "CustomGPoint.get_nULL_CUSTOM_POINT" (fun _ -> Obj.repr (get_nULL_CUSTOM_POINT ()))
let () = java_register_static "CustomGPoint.set_nULL_CUSTOM_POINT" (fun value' -> set_nULL_CUSTOM_POINT value'; Obj.repr ())
class customGPoint ((x_arg : int), (y_arg : int), (z_arg : int)) =
  object
    inherit GPoint.gPoint (x_arg, y_arg, z_arg)
    val mutable cx : int = 0
    method cx = cx
    method set_cx value' = cx <- value'
    val mutable cy : int = 0
    method cy = cy
    method set_cy value' = cy <- value'
    val mutable cz : int = 0
    method cz = cz
    method set_cz value' = cz <- value'
    
    

    method setX ((x : int)) : unit =
        begin
        cx <- x
        end [@@warning "-7"]
    

    method getX () : int =
        begin
        cx
        end [@@warning "-7"]
    

    method setY ((y : int)) : unit =
        begin
        cy <- y
        end [@@warning "-7"]
    

    method getY () : int =
        begin
        cy
        end [@@warning "-7"]
    

    method setZ ((z : int)) : unit =
        begin
        cz <- z
        end [@@warning "-7"]
    

    method getZ () : int =
        begin
        cz
        end [@@warning "-7"]

    initializer
      begin
        ();
        (* super(...) is the inherit clause *) ()
      end
    method jvmBinaryClassName () = "org.allbinary.graphics.CustomGPoint"
  end
let () = java_register_constructor "CustomGPoint" (fun arguments -> Obj.repr (new customGPoint (Obj.obj arguments)))

let getInstance : 'any1 'return. 'any1 -> 'return = fun (point) ->
        let point = Obj.repr point in
        begin
        (Obj.magic ((new customGPoint (((Obj.magic point)#getX ()), ((Obj.magic point)#getY ()), ((Obj.magic point)#getZ ())))))
        end [@@warning "-20"]

and getInstance3 : 'return. int * int -> 'return = fun ((x : int), (y : int)) ->
        begin
        (Obj.magic ((new customGPoint (x, y, 3))))
        end
let () = java_register_static "CustomGPoint.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))
let () = java_register_static "CustomGPoint.getInstance3" (fun arguments -> Obj.repr (getInstance3 (Obj.obj arguments)))

let () = nULL_CUSTOM_POINT_cell := lazy (Obj.repr ((new customGPoint (0, 0, 0))))


