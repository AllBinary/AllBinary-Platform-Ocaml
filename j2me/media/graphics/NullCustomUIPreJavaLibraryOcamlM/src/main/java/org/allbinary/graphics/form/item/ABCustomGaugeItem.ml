(* Generated Code Do Not Modify *)
(* package org.allbinary.graphics.form.item *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.graphics.color.BasicColor *)
(* import org.allbinary.graphics.color.BasicColorFactory *)
(* import org.allbinary.logic.string.StringUtil *)

let nULL_GAUGE_ITEM_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_nULL_GAUGE_ITEM : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !nULL_GAUGE_ITEM_cell with Lazy.Undefined -> java_null)
let set_nULL_GAUGE_ITEM value' = nULL_GAUGE_ITEM_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "ABCustomGaugeItem.get_nULL_GAUGE_ITEM" (fun _ -> Obj.repr (get_nULL_GAUGE_ITEM ()))
let () = java_register_static "ABCustomGaugeItem.set_nULL_GAUGE_ITEM" (fun value' -> set_nULL_GAUGE_ITEM value'; Obj.repr ())
class aBCustomGaugeItem ((label : string), (_maxValue : int), (_initialValue : int), (backgroundBasicColor : BasicColor.basicColor), (foregroundBasicColor : BasicColor.basicColor)) =
  object
    inherit ABCustomItem.aBCustomItem (label, backgroundBasicColor, foregroundBasicColor)
    

    initializer
      begin
        ();
        (* super(...) is the inherit clause *) ()
      end
    method jvmBinaryClassName () = "org.allbinary.graphics.form.item.ABCustomGaugeItem"
  end
let () = java_register_constructor "ABCustomGaugeItem" (fun arguments -> Obj.repr (new aBCustomGaugeItem (Obj.obj arguments)))

let () = nULL_GAUGE_ITEM_cell := lazy (Obj.repr ((new aBCustomGaugeItem ((StringUtil.getInstance ())#eMPTY_STRING, 1, 0, (BasicColorFactory.getInstance ())#bLACK, (BasicColorFactory.getInstance ())#wHITE))))


