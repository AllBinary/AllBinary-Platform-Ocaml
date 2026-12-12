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
(* package org.allbinary.game.ag.layer.pickup *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.game.multiplayer.layer.RemoteInfo *)
(* import org.allbinary.layer.AllBinaryLayer *)
(* import org.allbinary.layer.AllBinaryLayerFactoryInterface *)

class fallingPickupLayerFactory () =
  object
    

    method getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((new FallingPickupLayer.fallingPickupLayer ((Obj.magic (java_call_static "RemoteInfo.get_rEMOTE_INFO" (Obj.repr ())))))))
        end

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.game.ag.layer.pickup.FallingPickupLayerFactory"
  end
let () = java_register_constructor "FallingPickupLayerFactory" (fun arguments -> Obj.repr (new fallingPickupLayerFactory (Obj.obj arguments)))


