(* Generated Code Do Not Modify *)
(* package org.allbinary.game.displayable.canvas *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import javax.microedition.lcdui.Canvas *)
(* import javax.microedition.lcdui.Graphics *)
(* import org.allbinary.canvas.BaseGameStatistics *)
(* import org.allbinary.canvas.GameStatisticsFactory *)

let sINGLETON_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_sINGLETON : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !sINGLETON_cell with Lazy.Undefined -> java_null)
let set_sINGLETON value' = sINGLETON_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "NullDisplayable.get_sINGLETON" (fun _ -> Obj.repr (get_sINGLETON ()))
let () = java_register_static "NullDisplayable.set_sINGLETON" (fun value' -> set_sINGLETON value'; Obj.repr ())
class nullDisplayable () =
  object
    inherit Canvas.canvas ()
    val mutable baseGameStatistics : BaseGameStatistics.baseGameStatistics = (Obj.magic 0)
    method baseGameStatistics = baseGameStatistics
    method set_baseGameStatistics value' = baseGameStatistics <- value'
    
    

    method paint : 'any1. 'any1 -> unit = fun (_graphics) ->
        begin
        ignore (baseGameStatistics#nextRefresh ())
        end [@@warning "-7-20"]

    initializer
      begin
        baseGameStatistics <- ((Obj.magic (java_call_static "GameStatisticsFactory.getInstance" (Obj.repr ()))) :> BaseGameStatistics.baseGameStatistics);
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.game.displayable.canvas.NullDisplayable"
  end
let () = java_register_constructor "NullDisplayable" (fun arguments -> Obj.repr (new nullDisplayable (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_sINGLETON ()))))
        end
let () = java_register_static "NullDisplayable.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = sINGLETON_cell := lazy (Obj.repr ((new nullDisplayable ())))


