(* Generated Code Do Not Modify *)
(* package org.allbinary.android *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import android.content.Context *)
(* import android.view.View *)
(* import android.widget.Toast *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.string.CommonStrings *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "ToastUtil.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "ToastUtil.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class toastUtil () =
  object
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    

    method makeToast : 'any1 'any2. 'any1 * 'any2 * string * int -> unit = fun (view, context_arg, (message : string), (time_arg : int)) ->
        let view = Obj.repr view in
        let context_arg = Obj.repr context_arg in
        begin
        ignore ((Obj.magic view)#post ((new MakeToast.makeToast ((Obj.magic context_arg), message, time_arg))))
        end [@@warning "-20"]

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.android.ToastUtil"
  end [@@warning "-20"]
let () = java_register_constructor "ToastUtil" (fun arguments -> Obj.repr (new toastUtil (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "ToastUtil.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new toastUtil ())))


