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
(* package org.allbinary.graphics.paint *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]

class paintableFactory () =
  object
    

    method getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((NullPaintable.getInstance ())))
        end

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.graphics.paint.PaintableFactory"
  end
let () = java_register_constructor "PaintableFactory" (fun arguments -> Obj.repr (new paintableFactory (Obj.obj arguments)))


