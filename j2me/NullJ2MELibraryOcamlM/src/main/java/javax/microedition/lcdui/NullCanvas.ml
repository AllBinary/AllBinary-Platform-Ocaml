(* Generated Code Do Not Modify *)
(* package javax.microedition.lcdui *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.util.Stack *)

let nULL_CANVAS_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_nULL_CANVAS : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !nULL_CANVAS_cell with Lazy.Undefined -> java_null)
let set_nULL_CANVAS value' = nULL_CANVAS_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "NullCanvas.get_nULL_CANVAS" (fun _ -> Obj.repr (get_nULL_CANVAS ()))
let () = java_register_static "NullCanvas.set_nULL_CANVAS" (fun value' -> set_nULL_CANVAS value'; Obj.repr ())
class nullCanvas () =
  object
    inherit Canvas.canvas ()
    
    

    method setFullScreenMode ((_mode : bool)) : unit =
        begin
        ()
        end [@@warning "-7"]
    

    method sizeChanged ((_w : int), (_h : int)) : unit =
        begin
        ()
        end [@@warning "-7"]
    

    method getCommandStack () : java_stack =
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end [@@warning "-7"]
    

    method isCommand : 'any1. 'any1 -> bool = fun (_command) ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end [@@warning "-7-20"]
    

    method addCommand : 'any1. 'any1 -> unit = fun (_command) ->
        begin
        ()
        end [@@warning "-7-20"]
    

    method removeCommand : 'any1. 'any1 -> unit = fun (_command) ->
        begin
        ()
        end [@@warning "-7-20"]
    

    method removeAllCommands () : unit =
        begin
        ()
        end [@@warning "-7"]
    

    method setCommandListener : 'any1. 'any1 -> unit = fun (_l) ->
        begin
        ()
        end [@@warning "-7-20"]
    

    method getCustomCommandListener : 'return. unit -> 'return = fun () ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end [@@warning "-7"]
    

    method isPaused () : bool =
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end [@@warning "-7"]
    

    method removePauseCommand () : unit =
        begin
        ()
        end [@@warning "-7"]
    

    method pause () : unit =
        begin
        ()
        end [@@warning "-7"]
    

    method unPause () : unit =
        begin
        ()
        end [@@warning "-7"]
    

    method process () : unit =
        begin
        ()
        end [@@warning "-7"]
    

    method paint : 'any1. 'any1 -> unit = fun (_graphics) ->
        begin
        ()
        end [@@warning "-7-20"]
    

    method destroy () : unit =
        begin
        ()
        end [@@warning "-7"]
    

    method setPaused ((_isPaused : bool)) : unit =
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end [@@warning "-7"]
    

    method pointerDragged ((_x : int), (_y : int)) : unit =
        begin
        ()
        end [@@warning "-7"]
    

    method pointerPressed ((_x : int), (_y : int)) : unit =
        begin
        ()
        end [@@warning "-7"]
    

    method pointerReleased ((_x : int), (_y : int)) : unit =
        begin
        ()
        end [@@warning "-7"]

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "javax.microedition.lcdui.NullCanvas"
  end
let () = java_register_constructor "NullCanvas" (fun arguments -> Obj.repr (new nullCanvas (Obj.obj arguments)))

let () = nULL_CANVAS_cell := lazy (Obj.repr ((new nullCanvas ())))


