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
(* package org.allbinary.graphics.j2me.workarea.canvas *)

open Allbinary_java [@@warning "-33"]

class canvasTreeLabel ((str : string)) =
  object
    val mutable label : string = ""
    method label = label
    method set_label value' = label <- value'
    
    

    method toString () : string =
        begin
        label
        end

    initializer
      begin
        ();
        label <- str
      end
    method jvmBinaryClassName () = "org.allbinary.graphics.j2me.workarea.canvas.CanvasTreeLabel"
  end
let () = java_register_constructor "CanvasTreeLabel" (fun arguments -> Obj.repr (new canvasTreeLabel (Obj.obj arguments)))


