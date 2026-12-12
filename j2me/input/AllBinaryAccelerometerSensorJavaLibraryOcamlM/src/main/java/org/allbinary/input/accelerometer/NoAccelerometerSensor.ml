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
(* package org.allbinary.input.accelerometer *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.input.gyro.AllBinaryOrientationSensor *)
(* import org.allbinary.logic.math.Orientation *)

class noAccelerometerSensor () =
  object
    inherit AllBinaryOrientationSensor.allBinaryOrientationSensor ()
    
    

    method getOrientation : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Orientation.get_nONE ())))
        end [@@warning "-7"]
    

    method onSensorChange () : unit =
        begin
        ()
        end [@@warning "-7"]

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.input.accelerometer.NoAccelerometerSensor"
  end
let () = java_register_constructor "NoAccelerometerSensor" (fun arguments -> Obj.repr (new noAccelerometerSensor (Obj.obj arguments)))


