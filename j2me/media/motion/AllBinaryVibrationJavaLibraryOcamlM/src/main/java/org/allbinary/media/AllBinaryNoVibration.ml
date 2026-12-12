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
(* package org.allbinary.media *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]

let nO_VIBRATION_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_nO_VIBRATION : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !nO_VIBRATION_cell with Lazy.Undefined -> java_null)
let set_nO_VIBRATION value' = nO_VIBRATION_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "AllBinaryNoVibration.get_nO_VIBRATION" (fun _ -> Obj.repr (get_nO_VIBRATION ()))
let () = java_register_static "AllBinaryNoVibration.set_nO_VIBRATION" (fun value' -> set_nO_VIBRATION value'; Obj.repr ())
class allBinaryNoVibration () =
  object
    inherit AllBinaryVibrationME.allBinaryVibrationME ()
    

    method vibrate ((_duration : int), (_type_ : int), (_volume : int)) : unit =
        begin
        ()
        end [@@warning "-7"]

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.media.AllBinaryNoVibration"
  end
let () = java_register_constructor "AllBinaryNoVibration" (fun arguments -> Obj.repr (new allBinaryNoVibration (Obj.obj arguments)))

let () = nO_VIBRATION_cell := lazy (Obj.repr ((new allBinaryNoVibration ())))


