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
(* package org.allbinary.collision *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.awt *)
(* import org.allbinary.graphics.GPoint *)


let isCollision : 'any1 'any2. 'any1 * 'any2 -> bool = fun (rectangle, point) ->
        let rectangle = Obj.repr rectangle in
        let point = Obj.repr point in
        try
        begin
        if ((((((Obj.magic point)#getX ()) > (((java_to_int (Obj.repr ((Obj.magic (Obj.magic rectangle))#x))) + ((Obj.magic rectangle)#getWidth ())))) || (((Obj.magic point)#getY ()) > (((java_to_int (Obj.repr ((Obj.magic (Obj.magic rectangle))#y))) + ((Obj.magic rectangle)#getHeight ()))))) || (((Obj.magic point)#getX ()) < (Obj.magic (Obj.magic rectangle))#x)) || (((Obj.magic point)#getY ()) < (Obj.magic (Obj.magic rectangle))#y)) then begin
            raise (Java_return (Obj.repr (false)))
        end else begin
            raise (Java_return (Obj.repr (true)))
        end
        end
        with Java_return value -> Obj.obj value [@@warning "-20"]
and isCollision_j2 : 'any1 'any2. 'any1 * 'any2 -> bool = fun (rectangle, point) ->
        let rectangle = Obj.repr rectangle in
        let point = Obj.repr point in
        try
        begin
        if ((((((Obj.magic point)#getX ()) > (((java_to_int (Obj.repr ((Obj.magic (Obj.magic rectangle))#x))) + ((Obj.magic rectangle)#getWidth ())))) || (((Obj.magic point)#getY ()) > (((java_to_int (Obj.repr ((Obj.magic (Obj.magic rectangle))#y))) + ((Obj.magic rectangle)#getHeight ()))))) || (((Obj.magic point)#getX ()) < (Obj.magic (Obj.magic rectangle))#x)) || (((Obj.magic point)#getY ()) < (Obj.magic (Obj.magic rectangle))#y)) then begin
            raise (Java_return (Obj.repr (false)))
        end else begin
            raise (Java_return (Obj.repr (true)))
        end
        end
        with Java_return value -> Obj.obj value [@@warning "-20"]
and isCollision_j2_Rectangle_GPoint : 'any1 'any2. 'any1 * 'any2 -> bool = fun (rectangle, point) ->
        let rectangle = Obj.repr rectangle in
        let point = Obj.repr point in
        try
        begin
        if ((((((Obj.magic point)#getX ()) > (((java_to_int (Obj.repr ((Obj.magic (Obj.magic rectangle))#x))) + ((Obj.magic rectangle)#getWidth ())))) || (((Obj.magic point)#getY ()) > (((java_to_int (Obj.repr ((Obj.magic (Obj.magic rectangle))#y))) + ((Obj.magic rectangle)#getHeight ()))))) || (((Obj.magic point)#getX ()) < (Obj.magic (Obj.magic rectangle))#x)) || (((Obj.magic point)#getY ()) < (Obj.magic (Obj.magic rectangle))#y)) then begin
            raise (Java_return (Obj.repr (false)))
        end else begin
            raise (Java_return (Obj.repr (true)))
        end
        end
        with Java_return value -> Obj.obj value [@@warning "-20"]

and isCollision_j8 ((rectX1 : int), (rectY1 : int), (rectX2 : int), (rectY2 : int), (rect2X1 : int), (rect2Y1 : int), (rect2X2 : int), (rect2Y2 : int)) : bool =
        try
        begin
        if ((((rect2X1 >= rectX2) || (rect2Y1 >= rectY2)) || (rect2X2 <= rectX1)) || (rect2Y2 <= rectY1)) then begin
            raise (Java_return (Obj.repr (false)))
        end else begin
            raise (Java_return (Obj.repr (true)))
        end
        end
        with Java_return value -> Obj.obj value

let () = java_register_static "RectangleCollisionUtil.isCollision" (fun arguments -> Obj.repr (isCollision (Obj.obj arguments)))
let () = java_register_static "RectangleCollisionUtil.isCollision_j2" (fun arguments -> Obj.repr (isCollision_j2 (Obj.obj arguments)))
let () = java_register_static "RectangleCollisionUtil.isCollision_j2_Rectangle_GPoint" (fun arguments -> Obj.repr (isCollision_j2_Rectangle_GPoint (Obj.obj arguments)))
let () = java_register_static "RectangleCollisionUtil.isCollision_j8" (fun arguments -> Obj.repr (isCollision_j8 (Obj.obj arguments)))
class rectangleCollisionUtil () =
  object
    

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.collision.RectangleCollisionUtil"
  end
let () = java_register_constructor "RectangleCollisionUtil" (fun arguments -> Obj.repr (new rectangleCollisionUtil (Obj.obj arguments)))

let rec isCollision_j2_Rectangle_Rectangle : 'any1 'any2. 'any1 * 'any2 -> bool = fun (rectangle1, rectangle2) ->
        let rectangle1 = Obj.repr rectangle1 in
        let rectangle2 = Obj.repr rectangle2 in
        begin
        (isCollision_j8 ((Obj.magic (Obj.magic rectangle1))#x, (Obj.magic (Obj.magic rectangle1))#y, ((Obj.magic (Obj.magic rectangle1))#x + (Obj.magic (Obj.magic rectangle1))#width), ((Obj.magic (Obj.magic rectangle1))#y + (Obj.magic (Obj.magic rectangle1))#height), (Obj.magic (Obj.magic rectangle2))#x, (Obj.magic (Obj.magic rectangle2))#y, ((Obj.magic (Obj.magic rectangle2))#x + (Obj.magic (Obj.magic rectangle2))#width), ((Obj.magic (Obj.magic rectangle2))#y + (Obj.magic (Obj.magic rectangle2))#height)))
        end [@@warning "-20"]
let () = java_register_static "RectangleCollisionUtil.isCollision_j2_Rectangle_Rectangle" (fun arguments -> Obj.repr (isCollision_j2_Rectangle_Rectangle (Obj.obj arguments)))


