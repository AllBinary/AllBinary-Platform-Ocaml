(*
 
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
*)
(* Generated Code Do Not Modify *)
(* package org.allbinary.media.graphics.geography.map.racetrack *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]

class customMapGeneratorFactory () =
  object
    inherit CustomMapGeneratorBaseFactory.customMapGeneratorBaseFactory ()
    

    method create : 'any1 'return. 'any1 -> 'return = fun (raceTrackGeographicMap) ->
        let raceTrackGeographicMap = Obj.repr raceTrackGeographicMap in
        begin
        (Obj.magic ((new CustomMapGenerator.customMapGenerator ((Obj.magic raceTrackGeographicMap)))))
        end [@@warning "-7-20"]

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.media.graphics.geography.map.racetrack.CustomMapGeneratorFactory"
  end
let () = java_register_constructor "CustomMapGeneratorFactory" (fun arguments -> Obj.repr (new customMapGeneratorFactory (Obj.obj arguments)))


