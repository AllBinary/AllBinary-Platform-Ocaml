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
(* package org.allbinary.input.gyro *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]

let allBinaryGyroSensor_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_allBinaryGyroSensor : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !allBinaryGyroSensor_cell with Lazy.Undefined -> java_null)
let set_allBinaryGyroSensor value' = allBinaryGyroSensor_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "GyroSensorFactory.get_allBinaryGyroSensor" (fun _ -> Obj.repr (get_allBinaryGyroSensor ()))
let () = java_register_static "GyroSensorFactory.set_allBinaryGyroSensor" (fun value' -> set_allBinaryGyroSensor value'; Obj.repr ())
class gyroSensorFactory () =
  object

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.input.gyro.GyroSensorFactory"
  end
let () = java_register_constructor "GyroSensorFactory" (fun arguments -> Obj.repr (new gyroSensorFactory (Obj.obj arguments)))

let init () : unit =
        begin
        set_allBinaryGyroSensor ((new NoGyroSensor.noGyroSensor ()))
        end

and getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_allBinaryGyroSensor ()))))
        end
let () = java_register_static "GyroSensorFactory.init" (fun arguments -> Obj.repr (init (Obj.obj arguments)))
let () = java_register_static "GyroSensorFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = allBinaryGyroSensor_cell := lazy (Obj.repr ((Obj.magic (java_call_static "AllBinaryOrientationSensor.get_nULL_ALLBINARY_ORIENTATION_SENSOR" (Obj.repr ())))))


