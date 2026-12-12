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
(* package org.allbinary.graphics.opengles *)

open Allbinary_java [@@warning "-33"]
(* import org.allbinary.game.configuration.feature.Feature *)

class openGLFeature ((name_arg : string)) =
  object
    inherit Feature.feature (name_arg)
    

    initializer
      begin
        ();
        (* super(...) is the inherit clause *) ()
      end
    method jvmBinaryClassName () = "org.allbinary.graphics.opengles.OpenGLFeature"
  end
let () = java_register_constructor "OpenGLFeature" (fun arguments -> Obj.repr (new openGLFeature (Obj.obj arguments)))


