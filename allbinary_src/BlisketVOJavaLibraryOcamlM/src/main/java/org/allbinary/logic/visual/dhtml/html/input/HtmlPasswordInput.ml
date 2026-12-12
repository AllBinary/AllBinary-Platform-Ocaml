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

class htmlPasswordInput ((before_arg : string), (name_arg : string), (value_arg : string), (after_arg : string)) =
  object (self)
    inherit HtmlLengthInput.htmlLengthInput (before_arg, (HtmlInputData.getInstance ())#pASSWORD, name_arg, value_arg, after_arg)
    

    initializer
      begin
        ();
        (* super(...) is the inherit clause *) ();
        ignore (self#setSize (32));
        ignore (self#setMaxLength (128))
      end
    method jvmBinaryClassName () = "org.allbinary.logic.visual.dhtml.html.input.HtmlPasswordInput"
  end
let () = java_register_constructor "HtmlPasswordInput" (fun arguments -> Obj.repr (new htmlPasswordInput (Obj.obj arguments)))


