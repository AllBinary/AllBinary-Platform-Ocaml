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
(* package org.allbinary.game.ag.layer.pickup.points *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]

let sINGLETON_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_sINGLETON : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !sINGLETON_cell with Lazy.Undefined -> java_null)
let set_sINGLETON value' = sINGLETON_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "PointsResources.get_sINGLETON" (fun _ -> Obj.repr (get_sINGLETON ()))
let () = java_register_static "PointsResources.set_sINGLETON" (fun value' -> set_sINGLETON value'; Obj.repr ())
class pointsResources () =
  object
    val mutable rESOURCE : string = ""
    method rESOURCE = rESOURCE
    method set_rESOURCE value' = rESOURCE <- value'
    val mutable rESOURCE_2 : string = ""
    method rESOURCE_2 = rESOURCE_2
    method set_rESOURCE_2 value' = rESOURCE_2 <- value'
    val mutable rESOURCE_3 : string = ""
    method rESOURCE_3 = rESOURCE_3
    method set_rESOURCE_3 value' = rESOURCE_3 <- value'
    val mutable rESOURCE_4 : string = ""
    method rESOURCE_4 = rESOURCE_4
    method set_rESOURCE_4 value' = rESOURCE_4 <- value'
    

    initializer
      begin
        rESOURCE <- "points_drop_20_by_20.png";
        rESOURCE_2 <- "points_2_drop_20_by_20.png";
        rESOURCE_3 <- "points_3_drop_20_by_20.png";
        rESOURCE_4 <- "points_4_drop_20_by_20.png";
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.game.ag.layer.pickup.points.PointsResources"
  end
let () = java_register_constructor "PointsResources" (fun arguments -> Obj.repr (new pointsResources (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_sINGLETON ()))))
        end
let () = java_register_static "PointsResources.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = sINGLETON_cell := lazy (Obj.repr ((new pointsResources ())))


