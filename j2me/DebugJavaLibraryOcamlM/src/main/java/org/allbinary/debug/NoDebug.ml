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
(* package org.allbinary.debug *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]

let sINGLETON_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_sINGLETON : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !sINGLETON_cell with Lazy.Undefined -> java_null)
let set_sINGLETON value' = sINGLETON_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "NoDebug.get_sINGLETON" (fun _ -> Obj.repr (get_sINGLETON ()))
let () = java_register_static "NoDebug.set_sINGLETON" (fun value' -> set_sINGLETON value'; Obj.repr ())
class noDebug () =
  object
    

    method start () : unit =
        begin
        ()
        end
    

    method stop () : unit =
        begin
        ()
        end
    

    method getMaxTime () : int =
        begin
        10000
        end
    

    method getStartTime () : int =
        begin
        0
        end
    

    method isRunning () : bool =
        begin
        false
        end

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.debug.NoDebug"
  end
let () = java_register_constructor "NoDebug" (fun arguments -> Obj.repr (new noDebug (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.obj (get_sINGLETON ()) : DebugInterface.debugInterface)))
        end
let () = java_register_static "NoDebug.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = sINGLETON_cell := lazy (Obj.repr ((new noDebug ())))


