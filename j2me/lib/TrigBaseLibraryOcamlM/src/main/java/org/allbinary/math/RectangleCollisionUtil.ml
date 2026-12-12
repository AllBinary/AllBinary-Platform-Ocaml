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
(* package org.allbinary.math *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import jsinterop.annotations.JsType *)
(* import jsinterop.annotations.JsMethod *)
(* import jsinterop.annotations.JsConstructor *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "RectangleCollisionUtil.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "RectangleCollisionUtil.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class rectangleCollisionUtil () =
  object
    
    

    method isCollision ((rectX1 : int), (rectY1 : int), (rectX2 : int), (rectY2 : int), (rect2X1 : int), (rect2Y1 : int), (rect2X2 : int), (rect2Y2 : int)) : bool =
        try
        begin
        if ((((rect2X1 >= rectX2) || (rect2Y1 >= rectY2)) || (rect2X2 <= rectX1)) || (rect2Y2 <= rectY1)) then begin
            raise (Java_return (Obj.repr (false)))
        end else begin
            raise (Java_return (Obj.repr (true)))
        end
        end
        with Java_return value -> Obj.obj value
    

    method isInside ((rectX1 : int), (rectY1 : int), (rectX2 : int), (rectY2 : int), (x : int), (y : int)) : bool =
        try
        begin
        if ((((x >= rectX2) || (y >= rectY2)) || (x <= rectX1)) || (y <= rectY1)) then begin
            raise (Java_return (Obj.repr (false)))
        end else begin
            raise (Java_return (Obj.repr (true)))
        end
        end
        with Java_return value -> Obj.obj value

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.math.RectangleCollisionUtil"
  end
let () = java_register_constructor "RectangleCollisionUtil" (fun arguments -> Obj.repr (new rectangleCollisionUtil (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "RectangleCollisionUtil.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new rectangleCollisionUtil ())))


