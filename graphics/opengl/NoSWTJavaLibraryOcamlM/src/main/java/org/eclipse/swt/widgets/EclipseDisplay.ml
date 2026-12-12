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
(* package org.eclipse.swt.widgets *)

open Allbinary_java [@@warning "-33"]

class eclipseDisplay () =
  object
    

    method sleep () : unit =
        begin
        ()
        end

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.eclipse.swt.widgets.Display"
  end
let () = java_register_constructor "EclipseDisplay" (fun arguments -> Obj.repr (new eclipseDisplay (Obj.obj arguments)))


