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
(* package org.allbinary.game *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]

let sINGLETON_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_sINGLETON : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !sINGLETON_cell with Lazy.Undefined -> java_null)
let set_sINGLETON value' = sINGLETON_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "NullIntermissionEnableListener.get_sINGLETON" (fun _ -> Obj.repr (get_sINGLETON ()))
let () = java_register_static "NullIntermissionEnableListener.set_sINGLETON" (fun value' -> set_sINGLETON value'; Obj.repr ())
class nullIntermissionEnableListener () =
  object
    
    

    method notifyIntermission ((_enable : bool)) : unit =
        begin
        ()
        end

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.game.NullIntermissionEnableListener"
  end
let () = java_register_constructor "NullIntermissionEnableListener" (fun arguments -> Obj.repr (new nullIntermissionEnableListener (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.obj (get_sINGLETON ()) : IntermissionEnableListenerInterface.intermissionEnableListenerInterface)))
        end
let () = java_register_static "NullIntermissionEnableListener.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = sINGLETON_cell := lazy (Obj.repr ((new nullIntermissionEnableListener ())))


