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

class htmlLengthInput ((before_arg : string), (type__arg : string), (name_arg : string), (value_arg : string), (after_arg : string)) =
  object (self)
    inherit HtmlValueInput.htmlValueInput (before_arg, type__arg, name_arg, value_arg, after_arg)
    val mutable mAXLENGTH : string = ""
    method mAXLENGTH = mAXLENGTH
    method set_mAXLENGTH value' = mAXLENGTH <- value'
    val mutable sIZE : string = ""
    method sIZE = sIZE
    method set_sIZE value' = sIZE <- value'
    val mutable length : string = ""
    method length = length
    method set_length value' = length <- value'
    val mutable size : string = ""
    method size = size
    method set_size value' = size <- value'
    
    

    method setMaxLength ((length_arg : int)) : unit =
        begin
        length <- (java_string_of (Obj.repr ((string_of_int length_arg))));
        ignore (self#addAttribute (mAXLENGTH, length))
        end [@@warning "-7"]
    

    method setSize ((size_arg : int)) : unit =
        begin
        size <- (java_string_of (Obj.repr ((string_of_int size_arg))));
        ignore (self#addAttribute (mAXLENGTH, size))
        end [@@warning "-7"]

    initializer
      begin
        mAXLENGTH <- "MAXLENGTH";
        sIZE <- "SIZE";
        ();
        (* super(...) is the inherit clause *) ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.visual.dhtml.html.input.HtmlLengthInput"
  end
let () = java_register_constructor "HtmlLengthInput" (fun arguments -> Obj.repr (new htmlLengthInput (Obj.obj arguments)))


