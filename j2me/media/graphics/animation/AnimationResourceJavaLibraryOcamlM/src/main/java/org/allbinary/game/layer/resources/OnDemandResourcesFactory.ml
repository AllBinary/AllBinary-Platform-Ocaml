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
(* package org.allbinary.game.layer.resources *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]

class onDemandResourcesFactory () =
  object
    

    method size () : int =
        begin
        0
        end
    

    method remove : 'return. int -> 'return = fun ((_layerId : int)) ->
        begin
        (Obj.magic ((OnDemandResources.get_nULL_ON_DEMAND_RESOURCES ())))
        end

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.game.layer.resources.OnDemandResourcesFactory"
  end
let () = java_register_constructor "OnDemandResourcesFactory" (fun arguments -> Obj.repr (new onDemandResourcesFactory (Obj.obj arguments)))


