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
(* import org.allbinary.logic.math.MathUtil *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "DistanceUtil.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "DistanceUtil.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class distanceUtil () =
  object
    val mutable mathUtil : MathUtil.mathUtil = (Obj.magic 0)
    method mathUtil = mathUtil
    method set_mathUtil value' = mathUtil <- value'
    

    method getDistance ((x1 : int), (y1 : int), (x2 : int), (y2 : int)) : int =
        begin
        let dx : int ref = ref ((x1 - x2)) in ();
        let dy : int ref = ref ((y1 - y2)) in ();
        (mathUtil#sqrt ((((!dx * !dx)) + ((!dy * !dy)))))
        end

    initializer
      begin
        mathUtil <- ((MathUtil.getInstance ()) :> MathUtil.mathUtil);
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.math.DistanceUtil"
  end
let () = java_register_constructor "DistanceUtil" (fun arguments -> Obj.repr (new distanceUtil (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "DistanceUtil.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new distanceUtil ())))


