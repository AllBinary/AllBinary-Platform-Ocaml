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
(* package org.allbinary.gui.dialog *)

open Allbinary_java [@@warning "-33"]

class exitCloseListener () =
  object
    
    

    method onClose () : unit =
        begin
        ignore (exit ((- 1)))
        end

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.gui.dialog.ExitCloseListener"
  end
let () = java_register_constructor "ExitCloseListener" (fun arguments -> Obj.repr (new exitCloseListener (Obj.obj arguments)))


