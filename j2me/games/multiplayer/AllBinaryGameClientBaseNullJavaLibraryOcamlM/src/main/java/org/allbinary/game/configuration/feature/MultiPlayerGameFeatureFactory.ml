(* Generated Code Do Not Modify *)
(* package org.allbinary.game.configuration.feature *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import javax.microedition.lcdui.Canvas *)
(* import org.allbinary.game.commands.GameCommandsFactory *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "MultiPlayerGameFeatureFactory.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "MultiPlayerGameFeatureFactory.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class multiPlayerGameFeatureFactory () =
  object
    
    

    method addCommands : 'any1. 'any1 -> unit = fun (anyType) ->
        let anyType = Obj.repr anyType in
        begin
        let gameCommandsFactory : GameCommandsFactory.gameCommandsFactory ref = ref (((GameCommandsFactory.getInstance ()) :> GameCommandsFactory.gameCommandsFactory)) in ();
        let canvas : Obj.t ref = ref ((Obj.repr (Obj.magic anyType))) in ();
        ignore ((Obj.magic (!canvas))#addCommand ((!gameCommandsFactory)#qUIT_COMMAND))
        end

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.game.configuration.feature.MultiPlayerGameFeatureFactory"
  end
let () = java_register_constructor "MultiPlayerGameFeatureFactory" (fun arguments -> Obj.repr (new multiPlayerGameFeatureFactory (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "MultiPlayerGameFeatureFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new multiPlayerGameFeatureFactory ())))


