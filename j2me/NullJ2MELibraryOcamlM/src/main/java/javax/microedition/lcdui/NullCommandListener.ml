(* Generated Code Do Not Modify *)
(* package javax.microedition.lcdui *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]

let nULL_COMMAND_LISTENER_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_nULL_COMMAND_LISTENER : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !nULL_COMMAND_LISTENER_cell with Lazy.Undefined -> java_null)
let set_nULL_COMMAND_LISTENER value' = nULL_COMMAND_LISTENER_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "NullCommandListener.get_nULL_COMMAND_LISTENER" (fun _ -> Obj.repr (get_nULL_COMMAND_LISTENER ()))
let () = java_register_static "NullCommandListener.set_nULL_COMMAND_LISTENER" (fun value' -> set_nULL_COMMAND_LISTENER value'; Obj.repr ())
class nullCommandListener () =
  object
    

    method commandAction : 'any1 'any2. 'any1 * 'any2 -> unit = fun (_c, _d) ->
        begin
        ()
        end [@@warning "-20"]

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "javax.microedition.lcdui.NullCommandListener"
  end
let () = java_register_constructor "NullCommandListener" (fun arguments -> Obj.repr (new nullCommandListener (Obj.obj arguments)))

let () = nULL_COMMAND_LISTENER_cell := lazy (Obj.repr ((new nullCommandListener ())))


