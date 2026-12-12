(* Generated Code Do Not Modify *)
(* package org.allbinary.graphics.form.item *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.graphics.color.BasicColor *)
(* import org.allbinary.graphics.color.BasicColorFactory *)

let nULL_STRING_COMPONENT_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_nULL_STRING_COMPONENT : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !nULL_STRING_COMPONENT_cell with Lazy.Undefined -> java_null)
let set_nULL_STRING_COMPONENT value' = nULL_STRING_COMPONENT_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "ABStringComponent.get_nULL_STRING_COMPONENT" (fun _ -> Obj.repr (get_nULL_STRING_COMPONENT ()))
let () = java_register_static "ABStringComponent.set_nULL_STRING_COMPONENT" (fun value' -> set_nULL_STRING_COMPONENT value'; Obj.repr ())
class aBStringComponent ((_backgroundBasicColor : BasicColor.basicColor), (_foregroundBasicColor : BasicColor.basicColor)) =
  object
    

    method getBackgroundBasicColor : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((BasicColorFactory.getInstance ())#wHITE))
        end
    
    

    method getForegroundBasicColor : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((BasicColorFactory.getInstance ())#wHITE))
        end
    

    method setForegroundBasicColor : 'any1. 'any1 -> unit = fun (_foregroundBasicColor) ->
        begin
        ()
        end [@@warning "-20"]

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.graphics.form.item.ABStringComponent"
  end
let () = java_register_constructor "ABStringComponent" (fun arguments -> Obj.repr (new aBStringComponent (Obj.obj arguments)))

let () = nULL_STRING_COMPONENT_cell := lazy (Obj.repr ((new aBStringComponent ((BasicColorFactory.getInstance ())#bLACK, (BasicColorFactory.getInstance ())#wHITE))))


