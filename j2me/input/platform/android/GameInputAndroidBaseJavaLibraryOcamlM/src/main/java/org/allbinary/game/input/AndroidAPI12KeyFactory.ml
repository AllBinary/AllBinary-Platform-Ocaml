(* Generated Code Do Not Modify *)
(* package org.allbinary.game.input *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import android.view.KeyEvent *)
(* import org.allbinary.logic.NullUtil *)

let instance12 : Obj.t ref = ref ((Obj.repr (NullUtil.getInstance ())#nULL_OBJECT))
let get_instance12 () = !instance12
let set_instance12 value' = instance12 := value'
let () = java_register_static "AndroidAPI12KeyFactory.get_instance12" (fun _ -> Obj.repr (get_instance12 ()))
let () = java_register_static "AndroidAPI12KeyFactory.set_instance12" (fun value' -> set_instance12 (Obj.obj value'); Obj.repr ())
class androidAPI12KeyFactory () =
  object (self)
    inherit AndroidAPI9KeyFactory.androidAPI9KeyFactory ()
    

    initializer
      begin
        ();
        (self#set_kEYCODE_BUTTON_1) (Obj.magic ((new AndroidGameKey.androidGameKey ((KeyEvent.get_kEYCODE_BUTTON_1 ()), "BUTTON 1"))));
        (self#set_kEYCODE_BUTTON_10) (Obj.magic ((new AndroidGameKey.androidGameKey ((KeyEvent.get_kEYCODE_BUTTON_10 ()), "BUTTON 10"))));
        (self#set_kEYCODE_BUTTON_11) (Obj.magic ((new AndroidGameKey.androidGameKey ((KeyEvent.get_kEYCODE_BUTTON_11 ()), "BUTTON 11"))));
        (self#set_kEYCODE_BUTTON_12) (Obj.magic ((new AndroidGameKey.androidGameKey ((KeyEvent.get_kEYCODE_BUTTON_12 ()), "BUTTON 12"))));
        (self#set_kEYCODE_BUTTON_13) (Obj.magic ((new AndroidGameKey.androidGameKey ((KeyEvent.get_kEYCODE_BUTTON_13 ()), "BUTTON 13"))));
        (self#set_kEYCODE_BUTTON_14) (Obj.magic ((new AndroidGameKey.androidGameKey ((KeyEvent.get_kEYCODE_BUTTON_14 ()), "BUTTON 14"))));
        (self#set_kEYCODE_BUTTON_15) (Obj.magic ((new AndroidGameKey.androidGameKey ((KeyEvent.get_kEYCODE_BUTTON_15 ()), "BUTTON 15"))));
        (self#set_kEYCODE_BUTTON_16) (Obj.magic ((new AndroidGameKey.androidGameKey ((KeyEvent.get_kEYCODE_BUTTON_16 ()), "BUTTON 16"))));
        (self#set_kEYCODE_BUTTON_2) (Obj.magic ((new AndroidGameKey.androidGameKey ((KeyEvent.get_kEYCODE_BUTTON_2 ()), "BUTTON 2"))));
        (self#set_kEYCODE_BUTTON_3) (Obj.magic ((new AndroidGameKey.androidGameKey ((KeyEvent.get_kEYCODE_BUTTON_3 ()), "BUTTON 3"))));
        (self#set_kEYCODE_BUTTON_4) (Obj.magic ((new AndroidGameKey.androidGameKey ((KeyEvent.get_kEYCODE_BUTTON_4 ()), "BUTTON 4"))));
        (self#set_kEYCODE_BUTTON_5) (Obj.magic ((new AndroidGameKey.androidGameKey ((KeyEvent.get_kEYCODE_BUTTON_5 ()), "BUTTON 5"))));
        (self#set_kEYCODE_BUTTON_6) (Obj.magic ((new AndroidGameKey.androidGameKey ((KeyEvent.get_kEYCODE_BUTTON_6 ()), "BUTTON 6"))));
        (self#set_kEYCODE_BUTTON_7) (Obj.magic ((new AndroidGameKey.androidGameKey ((KeyEvent.get_kEYCODE_BUTTON_7 ()), "BUTTON 7"))));
        (self#set_kEYCODE_BUTTON_8) (Obj.magic ((new AndroidGameKey.androidGameKey ((KeyEvent.get_kEYCODE_BUTTON_8 ()), "BUTTON 8"))));
        (self#set_kEYCODE_BUTTON_9) (Obj.magic ((new AndroidGameKey.androidGameKey ((KeyEvent.get_kEYCODE_BUTTON_9 ()), "BUTTON 9"))))
      end
    method jvmBinaryClassName () = "org.allbinary.game.input.AndroidAPI12KeyFactory"
  end
let () = java_register_constructor "AndroidAPI12KeyFactory" (fun arguments -> Obj.repr (new androidAPI12KeyFactory (Obj.obj arguments)))

let getAPI12Instance : 'return. unit -> 'return = fun () ->
        begin
        if ((Obj.repr !instance12) == (Obj.repr (NullUtil.getInstance ())#nULL_OBJECT)) then begin
            instance12 := (Obj.repr ((new androidAPI12KeyFactory ())))
        end;
        (Obj.magic ((Obj.magic !instance12)))
        end
let () = java_register_static "AndroidAPI12KeyFactory.getAPI12Instance" (fun arguments -> Obj.repr (getAPI12Instance (Obj.obj arguments)))


