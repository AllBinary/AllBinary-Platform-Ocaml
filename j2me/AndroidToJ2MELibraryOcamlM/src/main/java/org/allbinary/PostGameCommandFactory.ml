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
(* package org.allbinary *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.game.commands.GameCommandsFactory *)
(* import org.allbinary.game.configuration.feature.MultiPlayerGameFeatureFactory *)
(* import org.allbinary.graphics.displayable.MyCanvas *)
(* import org.allbinary.logic.system.os.GenericOperatingSystem *)
(* import org.allbinary.logic.system.os.OperatingSystemFactory *)

class postGameCommandFactory () =
  object
    

    method addCommands : 'any1. 'any1 -> unit = fun (canvas) ->
        let canvas = Obj.repr canvas in
        begin
        let operatingSystemInterface : GenericOperatingSystem.genericOperatingSystem ref = ref ((((Obj.magic (java_call_static "OperatingSystemFactory.getInstance" (Obj.repr ())))#getOperatingSystemInstance ()) :> GenericOperatingSystem.genericOperatingSystem)) in ();
        let gameCommandsFactory : GameCommandsFactory.gameCommandsFactory ref = ref (((GameCommandsFactory.getInstance ()) :> GameCommandsFactory.gameCommandsFactory)) in ();
        if (not ((!operatingSystemInterface)#isOverScan ())) then begin
            ignore ((Obj.magic canvas)#addCommand ((!gameCommandsFactory)#tOGGLE_KEYBOARD))
        end;
        ignore ((Obj.magic (java_call_static "MultiPlayerGameFeatureFactory.getInstance" (Obj.repr ())))#addCommands ((Obj.magic canvas)))
        end [@@warning "-20"]

    initializer
      begin
        ()
      end
  end
let () = java_register_constructor "PostGameCommandFactory" (fun arguments -> Obj.repr (new postGameCommandFactory (Obj.obj arguments)))

let instance = (new postGameCommandFactory ())
let get_instance () = instance
let () = java_register_static "PostGameCommandFactory.get_instance" (fun _ -> Obj.repr (get_instance ()))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic (instance))
        end
let () = java_register_static "PostGameCommandFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))


