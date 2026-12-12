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
(* package org.allbinary.game.input *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import javax.microedition.lcdui.Canvas *)

class inputProcessor () =
  object
    val mutable gameInputStrings : GameInputStrings.gameInputStrings = (Obj.magic 0)
    method gameInputStrings = gameInputStrings
    method set_gameInputStrings value' = gameInputStrings <- value'
    

    method keyPressedByDevice ((_keyCode : int), (_deviceId : int)) : unit =
        begin
        ()
        end
    

    method keyReleasedByDevice : 'any1. 'any1 * int * int -> unit = fun (_canvas, (_keyCode : int), (_deviceId : int)) ->
        begin
        ()
        end [@@warning "-20"]

    initializer
      begin
        gameInputStrings <- ((GameInputStrings.getInstance ()) :> GameInputStrings.gameInputStrings);
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.game.input.InputProcessor"
  end
let () = java_register_constructor "InputProcessor" (fun arguments -> Obj.repr (new inputProcessor (Obj.obj arguments)))


