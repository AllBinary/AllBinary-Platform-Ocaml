(*

  AllBinary Open License Version 1
  Copyright (c) 2011 AllBinary
  
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
  
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
  
  Created By: Travis Berthelot
   
*)
(* Generated Code Do Not Modify *)
(* package org.allbinary.logic.math *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.logic.string.StringMaker *)

let nONE_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_nONE : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !nONE_cell with Lazy.Undefined -> java_null)
let set_nONE value' = nONE_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "Orientation.get_nONE" (fun _ -> Obj.repr (get_nONE ()))
let () = java_register_static "Orientation.set_nONE" (fun value' -> set_nONE value'; Obj.repr ())
let sINGLETON_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_sINGLETON : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !sINGLETON_cell with Lazy.Undefined -> java_null)
let set_sINGLETON value' = sINGLETON_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "Orientation.get_sINGLETON" (fun _ -> Obj.repr (get_sINGLETON ()))
let () = java_register_static "Orientation.set_sINGLETON" (fun value' -> set_sINGLETON value'; Obj.repr ())
class orientation ((yaw_arg : int), (pitch_arg : int), (roll_arg : int)) =
  object
    val mutable yaw : BasicDecimal.basicDecimal = (Obj.magic 0)
    method yaw = yaw
    method set_yaw value' = yaw <- value'
    val mutable pitch : BasicDecimal.basicDecimal = (Obj.magic 0)
    method pitch = pitch
    method set_pitch value' = pitch <- value'
    val mutable roll : BasicDecimal.basicDecimal = (Obj.magic 0)
    method roll = roll
    method set_roll value' = roll <- value'
    
    

    method toString () : string =
        begin
        let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
        ignore ((!stringBuffer)#append ("Y: "));
        ignore ((!stringBuffer)#append ((java_string_of (Obj.repr yaw))));
        ignore ((!stringBuffer)#append (" P: "));
        ignore ((!stringBuffer)#append ((java_string_of (Obj.repr pitch))));
        ignore ((!stringBuffer)#append (" R: "));
        ignore ((!stringBuffer)#append ((java_string_of (Obj.repr roll))));
        (java_string_of (Obj.repr (!stringBuffer)))
        end

    initializer
      begin
        yaw <- ((new BasicDecimal.basicDecimal (0)) :> BasicDecimal.basicDecimal);
        pitch <- ((new BasicDecimal.basicDecimal (0)) :> BasicDecimal.basicDecimal);
        roll <- ((new BasicDecimal.basicDecimal (0)) :> BasicDecimal.basicDecimal);
        ();
        ignore (yaw#setint (yaw_arg));
        ignore (pitch#setint (pitch_arg));
        ignore (roll#setint (roll_arg))
      end
    method jvmBinaryClassName () = "org.allbinary.logic.math.Orientation"
  end
let () = java_register_constructor "Orientation" (fun arguments -> Obj.repr (new orientation (Obj.obj arguments)))

let getInstance : 'return. int * int * int -> 'return = fun ((yaw_arg : int), (pitch_arg : int), (roll_arg : int)) ->
        begin
        ignore ((Obj.magic (get_sINGLETON ()))#yaw#setint (yaw_arg));
        ignore ((Obj.magic (get_sINGLETON ()))#pitch#setint (pitch_arg));
        ignore ((Obj.magic (get_sINGLETON ()))#roll#setint (roll_arg));
        (Obj.magic ((Obj.magic (get_sINGLETON ()))))
        end
let () = java_register_static "Orientation.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = nONE_cell := lazy (Obj.repr ((new orientation (0, 0, 0))))

let () = sINGLETON_cell := lazy (Obj.repr ((new orientation (0, 0, 0))))


