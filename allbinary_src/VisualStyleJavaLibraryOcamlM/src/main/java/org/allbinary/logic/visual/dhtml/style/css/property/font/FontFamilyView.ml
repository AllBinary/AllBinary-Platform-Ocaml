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
(* package org.allbinary.logic.visual.dhtml.style.css.property.font *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.logic.visual.dhtml.style.css.property.CssProperty *)
(* import org.allbinary.logic.visual.dhtml.style.css.property.CssPropertyView *)
(* import org.w3c.dom.Node *)

let jskip_fontFamilyView : bool ref = ref false
class fontFamilyView () =
  object
    inherit CssPropertyView.cssPropertyView ((CssProperty.new_cssProperty_1_String ((FontFamilyData.getInstance ())#vALUE)))
    
    

    initializer
      begin
        let jskip = !jskip_fontFamilyView in jskip_fontFamilyView := false;
        ();
        if not jskip then begin ();
        (* super(...) is the inherit clause *) ()
        end
      end
    method jvmBinaryClassName () = "org.allbinary.logic.visual.dhtml.style.css.property.font.FontFamilyView"
  end
(* Java overloaded constructors: an OCaml class has one constructor *)
let jinit_fontFamilyView_1 (jself : Obj.t) (node) : unit =
  let self : fontFamilyView = Obj.magic jself in
  ignore self [@@warning "-26-27-32"]
let () = java_register_constructor "FontFamilyView" (fun arguments -> Obj.repr (new fontFamilyView (Obj.obj arguments)))
let new_fontFamilyView_1 jarguments =
  let self = new fontFamilyView () in
  jinit_fontFamilyView_1 (Obj.repr self) jarguments;
  self
let () = java_register_constructor "FontFamilyView:1" (fun arguments -> Obj.repr (new_fontFamilyView_1 (Obj.obj arguments)))


