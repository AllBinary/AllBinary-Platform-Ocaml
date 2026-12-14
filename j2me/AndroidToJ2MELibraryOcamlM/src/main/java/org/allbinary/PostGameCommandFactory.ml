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

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "PostGameCommandFactory.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "PostGameCommandFactory.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class postGameCommandFactory () =
  object
    

    method addCommands : 'any1. 'any1 -> unit = fun (canvas) ->
        let canvas = Obj.repr canvas in
        begin
        let operatingSystemInterface : GenericOperatingSystem.genericOperatingSystem ref = ref ((((Obj.magic (Allbinary_java_null.java_non_null "OperatingSystemFactory.getInstance" (java_call_static "OperatingSystemFactory.getInstance" (Obj.repr ()))))#getOperatingSystemInstance ()) :> GenericOperatingSystem.genericOperatingSystem)) in ();
        let gameCommandsFactory : GameCommandsFactory.gameCommandsFactory ref = ref (((GameCommandsFactory.getInstance ()) :> GameCommandsFactory.gameCommandsFactory)) in ();
        if (not ((!operatingSystemInterface)#isOverScan ())) then begin
            ignore ((Obj.magic canvas)#addCommand ((!gameCommandsFactory)#tOGGLE_KEYBOARD))
        end;
        ignore ((Obj.magic (Allbinary_java_null.java_non_null "MultiPlayerGameFeatureFactory.getInstance" (java_call_static "MultiPlayerGameFeatureFactory.getInstance" (Obj.repr ()))))#addCommands ((Obj.magic canvas)))
        end [@@warning "-20"]

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.PostGameCommandFactory"
  end
let () = java_register_constructor "PostGameCommandFactory" (fun arguments -> Obj.repr (new postGameCommandFactory (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "PostGameCommandFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new postGameCommandFactory ())))


