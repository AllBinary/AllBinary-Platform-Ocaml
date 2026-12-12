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
(* import org.allbinary.game.configuration.feature.Features *)
(* import org.allbinary.game.configuration.feature.SensorFeatureFactory *)
(* import org.allbinary.input.gyro.AllBinaryOrientationSensor *)

let allBinaryAccelerometerSensor_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_allBinaryAccelerometerSensor : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !allBinaryAccelerometerSensor_cell with Lazy.Undefined -> java_null)
let set_allBinaryAccelerometerSensor value' = allBinaryAccelerometerSensor_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "AccelerometerSensorFactory.get_allBinaryAccelerometerSensor" (fun _ -> Obj.repr (get_allBinaryAccelerometerSensor ()))
let () = java_register_static "AccelerometerSensorFactory.set_allBinaryAccelerometerSensor" (fun value' -> set_allBinaryAccelerometerSensor value'; Obj.repr ())
class accelerometerSensorFactory () =
  object

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.input.accelerometer.AccelerometerSensorFactory"
  end
let () = java_register_constructor "AccelerometerSensorFactory" (fun arguments -> Obj.repr (new accelerometerSensorFactory (Obj.obj arguments)))

let init () : unit =
        begin
        let features : Features.features ref = ref (((Features.getInstance ()) :> Features.features)) in ();
        let sensorFeatureFactory : SensorFeatureFactory.sensorFeatureFactory ref = ref (((SensorFeatureFactory.getInstance ()) :> SensorFeatureFactory.sensorFeatureFactory)) in ();
        if ((!features)#isFeature ((!sensorFeatureFactory)#oRIENTATION_SENSORS)) then begin
            raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr ("No Orientation Sensors")))
        end else if ((!features)#isFeature ((!sensorFeatureFactory)#sIMULATED_ORIENTATION_SENSORS)) then begin
            raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr ("No Simulation Sensors")))
        end else if ((!features)#isFeature ((!sensorFeatureFactory)#nO_ORIENTATION)) then begin
            set_allBinaryAccelerometerSensor ((new NoAccelerometerSensor.noAccelerometerSensor ()))
        end else begin
            raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr ("Not Such SensorFeature")))
        end
        end

and getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_allBinaryAccelerometerSensor ()))))
        end
let () = java_register_static "AccelerometerSensorFactory.init" (fun arguments -> Obj.repr (init (Obj.obj arguments)))
let () = java_register_static "AccelerometerSensorFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = allBinaryAccelerometerSensor_cell := lazy (Obj.repr ((Obj.magic (java_call_static "AllBinaryOrientationSensor.get_nULL_ALLBINARY_ORIENTATION_SENSOR" (Obj.repr ())))))


