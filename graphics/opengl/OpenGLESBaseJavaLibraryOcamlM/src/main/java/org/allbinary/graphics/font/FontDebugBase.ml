(* Generated Code Do Not Modify *)
(* package org.allbinary.graphics.font *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import javax.microedition.lcdui.Font *)
(* import org.allbinary.logic.string.StringMaker *)

let instanceBase_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instanceBase : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instanceBase_cell with Lazy.Undefined -> java_null)
let set_instanceBase value' = instanceBase_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "FontDebugBase.get_instanceBase" (fun _ -> Obj.repr (get_instanceBase ()))
let () = java_register_static "FontDebugBase.set_instanceBase" (fun value' -> set_instanceBase value'; Obj.repr ())
class fontDebugBase () =
  object
    val mutable sET_FONT : string = ""
    method sET_FONT = sET_FONT
    method set_sET_FONT value' = sET_FONT <- value'
    

    method debugMetrics : 'any1 'any3 'any4. 'any1 * float * 'any3 * 'any4 -> unit = fun (_currentFont, (_convertedTextSize : float), _displayMetrics, _stringBuffer) ->
        begin
        ()
        end [@@warning "-20"]
    

    method debugDpi : 'any2. int * 'any2 -> unit = fun ((_densityDpi : int), _stringBuffer) ->
        begin
        ()
        end [@@warning "-20"]
    

    method debugDimension : 'any1 'any4. 'any1 * float * int * 'any4 -> unit = fun (_currentFont, (_convertedTextSize : float), (_longestDimensionTotalPixels : int), _stringBuffer) ->
        begin
        ()
        end [@@warning "-20"]

    initializer
      begin
        sET_FONT <- "setFont";
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.graphics.font.FontDebugBase"
  end
let () = java_register_constructor "FontDebugBase" (fun arguments -> Obj.repr (new fontDebugBase (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instanceBase ()))))
        end
let () = java_register_static "FontDebugBase.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instanceBase_cell := lazy (Obj.repr ((new fontDebugBase ())))


