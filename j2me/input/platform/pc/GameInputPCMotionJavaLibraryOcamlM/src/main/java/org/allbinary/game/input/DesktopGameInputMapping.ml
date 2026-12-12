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
(* import org.allbinary.game.input.mapping.InputToGameKeyMapping *)

class desktopGameInputMapping () =
  object
    inherit PCGameInputMapping.pCGameInputMapping ()
    

    method getDefault : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic (((Obj.obj (java_new "DesktopDefaultGameInputMapping" (Obj.repr ())))#getInputMapping ())))
        end [@@warning "-7"]

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.game.input.DesktopGameInputMapping"
  end
let () = java_register_constructor "DesktopGameInputMapping" (fun arguments -> Obj.repr (new desktopGameInputMapping (Obj.obj arguments)))


