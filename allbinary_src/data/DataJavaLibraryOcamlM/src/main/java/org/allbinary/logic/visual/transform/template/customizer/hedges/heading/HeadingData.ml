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
(* package org.allbinary.logic.visual.transform.template.customizer.hedges.heading *)

open Allbinary_java [@@warning "-33"]

let nAME : string = "HEADER_NAME"
let get_nAME () = nAME
let () = java_register_static "HeadingData.get_nAME" (fun _ -> Obj.repr (get_nAME ()))
class headingData () =
  object
    

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.visual.transform.template.customizer.hedges.heading.HeadingData"
  end
let () = java_register_constructor "HeadingData" (fun arguments -> Obj.repr (new headingData (Obj.obj arguments)))


