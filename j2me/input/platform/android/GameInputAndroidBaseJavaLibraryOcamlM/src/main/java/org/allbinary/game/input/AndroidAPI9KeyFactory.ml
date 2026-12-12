(* Generated Code Do Not Modify *)
(* package org.allbinary.game.input *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import android.view.KeyEvent *)
(* import org.allbinary.logic.NullUtil *)

let instance : Obj.t ref = ref ((Obj.repr (NullUtil.getInstance ())#nULL_OBJECT))
let get_instance () = !instance
let set_instance value' = instance := value'
let () = java_register_static "AndroidAPI9KeyFactory.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "AndroidAPI9KeyFactory.set_instance" (fun value' -> set_instance (Obj.obj value'); Obj.repr ())
class androidAPI9KeyFactory () =
  object (self)
    inherit AndroidKeyFactory.androidKeyFactory ()
    

    initializer
      begin
        ();
        (self#set_kEYCODE_BUTTON_L1) (Obj.magic ((new AndroidGameKey.androidGameKey ((KeyEvent.get_kEYCODE_BUTTON_L1 ()), "BUTTON L1"))));
        (self#set_kEYCODE_BUTTON_R1) (Obj.magic ((new AndroidGameKey.androidGameKey ((KeyEvent.get_kEYCODE_BUTTON_R1 ()), "BUTTON R1"))));
        (self#set_kEYCODE_BUTTON_THUMBR) (Obj.magic ((new AndroidGameKey.androidGameKey ((KeyEvent.get_kEYCODE_BUTTON_THUMBR ()), "BUTTON THUMBR"))));
        (self#set_kEYCODE_BUTTON_THUMBL) (Obj.magic ((new AndroidGameKey.androidGameKey ((KeyEvent.get_kEYCODE_BUTTON_THUMBL ()), "BUTTON THUMBL"))));
        (self#set_kEYCODE_BUTTON_START) (Obj.magic ((new AndroidGameKey.androidGameKey ((KeyEvent.get_kEYCODE_BUTTON_START ()), "BUTTON START"))));
        (self#set_kEYCODE_BUTTON_MODE) (Obj.magic ((new AndroidGameKey.androidGameKey ((KeyEvent.get_kEYCODE_BUTTON_MODE ()), "BUTTON MODE"))));
        (self#set_kEYCODE_BUTTON_B) (Obj.magic ((new AndroidGameKey.androidGameKey ((KeyEvent.get_kEYCODE_BUTTON_B ()), "BUTTON B"))));
        (self#set_kEYCODE_BUTTON_A) (Obj.magic ((new AndroidGameKey.androidGameKey ((KeyEvent.get_kEYCODE_BUTTON_A ()), "BUTTON A"))));
        (self#set_kEYCODE_BUTTON_X) (Obj.magic ((new AndroidGameKey.androidGameKey ((KeyEvent.get_kEYCODE_BUTTON_X ()), "BUTTON X"))));
        (self#set_kEYCODE_BUTTON_Y) (Obj.magic ((new AndroidGameKey.androidGameKey ((KeyEvent.get_kEYCODE_BUTTON_Y ()), "BUTTON Y"))));
        (self#set_kEYCODE_BUTTON_L2) (Obj.magic ((new AndroidGameKey.androidGameKey ((KeyEvent.get_kEYCODE_BUTTON_L2 ()), "BUTTON L2"))));
        (self#set_kEYCODE_BUTTON_R2) (Obj.magic ((new AndroidGameKey.androidGameKey ((KeyEvent.get_kEYCODE_BUTTON_R2 ()), "BUTTON R2"))));
        (self#set_kEYCODE_BUTTON_SELECT) (Obj.magic ((new AndroidGameKey.androidGameKey ((KeyEvent.get_kEYCODE_BUTTON_SELECT ()), "BUTTON SELECT"))));
        (self#set_kEYCODE_BUTTON_C) (Obj.magic ((new AndroidGameKey.androidGameKey ((KeyEvent.get_kEYCODE_BUTTON_C ()), "BUTTON C"))));
        (self#set_kEYCODE_BUTTON_Z) (Obj.magic ((new AndroidGameKey.androidGameKey ((KeyEvent.get_kEYCODE_BUTTON_Z ()), "BUTTON Z"))))
      end
    method jvmBinaryClassName () = "org.allbinary.game.input.AndroidAPI9KeyFactory"
  end
let () = java_register_constructor "AndroidAPI9KeyFactory" (fun arguments -> Obj.repr (new androidAPI9KeyFactory (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        if ((Obj.repr !instance) == (Obj.repr (NullUtil.getInstance ())#nULL_OBJECT)) then begin
            instance := (Obj.repr ((new androidAPI9KeyFactory ())))
        end;
        (Obj.magic ((Obj.magic !instance)))
        end
let () = java_register_static "AndroidAPI9KeyFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))


