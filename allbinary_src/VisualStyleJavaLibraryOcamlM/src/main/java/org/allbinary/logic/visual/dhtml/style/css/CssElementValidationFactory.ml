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
(* package org.allbinary.logic.visual.dhtml.style.css *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.logic.control.validate.ValidationInterface *)
(* import org.w3c.dom.Node *)

class cssElementValidationFactory () =
  object
    

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.visual.dhtml.style.css.CssElementValidationFactory"
  end
let () = java_register_constructor "CssElementValidationFactory" (fun arguments -> Obj.repr (new cssElementValidationFactory (Obj.obj arguments)))

let getInstance : 'any1 'return. 'any1 -> 'return = fun (node) ->
        let node = Obj.repr node in
        begin
        (Obj.magic ((Obj.magic (Obj.obj (java_new "CssElementValidation:1" (Obj.repr ((Obj.magic node))))))))
        end [@@warning "-20"]
let () = java_register_static "CssElementValidationFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))


