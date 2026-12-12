(* Generated Code Do Not Modify *)
(* package org.allbinary.android *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import android.content.Context *)
(* import android.view.View *)
(* import android.widget.Toast *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.string.CommonStrings *)

class makeToast (context_arg, (string_arg : string), (time_arg : int)) =
  object (self)
    val mutable context : Obj.t = Obj.repr 0
    method context : 'r. 'r = Obj.magic context
    method set_context : 'v. 'v -> unit = fun value' -> context <- Obj.repr value'
    val mutable string : string = ""
    method string = string
    method set_string value' = string <- value'
    val mutable time : int = 0
    method time = time
    method set_time value' = time <- value'
    
    

    method run () : unit =
        begin
        let logUtil : Obj.t ref = ref ((Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))))) in ();
        (try
            ignore ((Toast.makeText ((Obj.magic context), string, time))#show ())
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            let commonStrings : CommonStrings.commonStrings ref = ref (((CommonStrings.getInstance ()) :> CommonStrings.commonStrings)) in ();
            ignore ((Obj.magic (!logUtil))#put ((!commonStrings)#eXCEPTION, (Obj.magic self), (!commonStrings)#rUN, e))
        end)
        end

    initializer
      begin
        ();
        context <- Obj.repr (context_arg);
        string <- string_arg;
        time <- time_arg
      end
    method jvmBinaryClassName () = "org.allbinary.android.ToastUtil$MakeToast"
  end [@@warning "-20"]
let () = java_register_constructor "MakeToast" (fun arguments -> Obj.repr (new makeToast (Obj.obj arguments)))


