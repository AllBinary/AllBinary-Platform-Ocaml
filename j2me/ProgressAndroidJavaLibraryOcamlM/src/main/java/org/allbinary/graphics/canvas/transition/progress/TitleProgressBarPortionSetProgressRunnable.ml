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
(* package org.allbinary.graphics.canvas.transition.progress *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.string.CommonStrings *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import android.app.Activity *)

class titleProgressBarPortionSetProgressRunnable (midletActivity_arg, (progressCanvas_arg : ProgressCanvas.progressCanvas)) =
  object (self)
    inherit ProgressRunnable.progressRunnable (midletActivity_arg, progressCanvas_arg)
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    
    

    method run () : unit =
        begin
        (try
            let progressCanvas : Obj.t ref = ref ((Obj.repr (Obj.magic (self#progressCanvas)))) in ();
            ignore ((self#midletActivity)#onSetProgress ((int_of_float (((((self#progressCanvas)#getValue ()) +. (((self#progressCanvas)#getMaxValue ()) /. (float_of_int (((Obj.magic (!progressCanvas))#getPortion ())))))))), ((self#progressCanvas)#getText ())))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            let commonStrings : CommonStrings.commonStrings ref = ref (((CommonStrings.getInstance ()) :> CommonStrings.commonStrings)) in ();
            ignore ((Obj.magic logUtil)#put ((!commonStrings)#eXCEPTION, (Obj.magic self), (!commonStrings)#rUN, e))
        end)
        end [@@warning "-7"]

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        ();
        (* super(...) is the inherit clause *) ()
      end
    method jvmBinaryClassName () = "org.allbinary.graphics.canvas.transition.progress.TitleProgressBarPortionSetProgressRunnable"
  end [@@warning "-20"]
let () = java_register_constructor "TitleProgressBarPortionSetProgressRunnable" (fun arguments -> Obj.repr (new titleProgressBarPortionSetProgressRunnable (Obj.obj arguments)))


