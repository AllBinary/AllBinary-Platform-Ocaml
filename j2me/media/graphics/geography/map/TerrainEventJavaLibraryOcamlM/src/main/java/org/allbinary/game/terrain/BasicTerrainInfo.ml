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
(* package org.allbinary.game.terrain *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.math.Angle *)
(* import org.allbinary.math.AngleFactory *)

let nULL_BASIC_TERRAIN_INFO_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_nULL_BASIC_TERRAIN_INFO : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !nULL_BASIC_TERRAIN_INFO_cell with Lazy.Undefined -> java_null)
let set_nULL_BASIC_TERRAIN_INFO value' = nULL_BASIC_TERRAIN_INFO_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "BasicTerrainInfo.get_nULL_BASIC_TERRAIN_INFO" (fun _ -> Obj.repr (get_nULL_BASIC_TERRAIN_INFO ()))
let () = java_register_static "BasicTerrainInfo.set_nULL_BASIC_TERRAIN_INFO" (fun value' -> set_nULL_BASIC_TERRAIN_INFO value'; Obj.repr ())
class basicTerrainInfo ((angle_arg : Angle.angle)) =
  object
    val mutable angle : Angle.angle = (Obj.magic 0)
    method angle = angle
    method set_angle value' = angle <- value'
    
    

    method getAngle : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic (angle))
        end
    

    method setAngle : 'any1. 'any1 -> unit = fun (angle_arg) ->
        let angle_arg = Obj.repr angle_arg in
        begin
        angle <- (Obj.magic angle_arg)
        end [@@warning "-20"]

    initializer
      begin
        ();
        angle <- angle_arg
      end
    method jvmBinaryClassName () = "org.allbinary.game.terrain.BasicTerrainInfo"
  end
let () = java_register_constructor "BasicTerrainInfo" (fun arguments -> Obj.repr (new basicTerrainInfo (Obj.obj arguments)))

let () = nULL_BASIC_TERRAIN_INFO_cell := lazy (Obj.repr ((new basicTerrainInfo (((AngleFactory.getInstance ())#nOT_ANGLE : NamedAngle.namedAngle :> Angle.angle)))))


