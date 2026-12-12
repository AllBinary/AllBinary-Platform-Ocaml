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
(* package org.allbinary.graphics.j2me *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.logic.communication.log.GuiLog *)
(* import org.allbinary.logic.communication.log.LogUtil *)

let jskip_graphicsException : bool ref = ref false
class graphicsException ((msg : string), (obj : Obj.t), (method_ : string)) =
  object (self)
    inherit java_throwable (Obj.repr (msg))
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable guiLog : GuiLog.guiLog = (Obj.magic 0)
    method guiLog = guiLog
    method set_guiLog value' = guiLog <- value'
    
    

    initializer
      begin
        let jskip = !jskip_graphicsException in jskip_graphicsException := false;
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        guiLog <- ((GuiLog.getInstance ()) :> GuiLog.guiLog);
        ();
        if not jskip then begin ();
        (* super(...) is the inherit clause *) ();
        (try
            ignore (guiLog#showDialog (msg));
            ignore ((Obj.magic logUtil)#put (msg, obj, method_, (Obj.magic self)))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            ()
        end)
        end
      end
    method jvmBinaryClassName () = "org.allbinary.graphics.j2me.GraphicsException"
  end [@@warning "-20"]
(* Java overloaded constructors: an OCaml class has one constructor *)
let jinit_graphicsException_3_String_String_String (jself : Obj.t) ((msg : string), (className : string), (method_ : string)) : unit =
  let self : graphicsException = Obj.magic jself in
        (* super(...) is the inherit clause *) ();
        (try
            ignore (self#guiLog#showDialog (msg));
            ignore ((Obj.magic self#logUtil)#put (msg, className, method_, (Obj.magic self)))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            ()
        end);
  ignore self [@@warning "-26-27-32"]
let () = java_register_constructor "GraphicsException" (fun arguments -> Obj.repr (new graphicsException (Obj.obj arguments)))


