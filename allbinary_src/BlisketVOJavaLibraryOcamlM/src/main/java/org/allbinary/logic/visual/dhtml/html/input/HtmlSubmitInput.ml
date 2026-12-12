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
(* package org.allbinary.logic.visual.dhtml.html.input *)

open Allbinary_java [@@warning "-33"]

class htmlSubmitInput ((before_arg : string), (name_arg : string), (value_arg : string), (after_arg : string)) =
  object
    inherit HtmlValueInput.htmlValueInput (before_arg, (HtmlInputData.getInstance ())#sUBMIT, name_arg, value_arg, after_arg)
    

    initializer
      begin
        ();
        (* super(...) is the inherit clause *) ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.visual.dhtml.html.input.HtmlSubmitInput"
  end
let () = java_register_constructor "HtmlSubmitInput" (fun arguments -> Obj.repr (new htmlSubmitInput (Obj.obj arguments)))


