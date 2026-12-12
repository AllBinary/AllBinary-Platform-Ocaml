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
(* package org.allbinary.graphics.font *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import javax.microedition.lcdui.Font *)
(* import javax.microedition.lcdui.Graphics *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "FontDebugFactory.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "FontDebugFactory.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class fontDebugFactory () =
  object
    

    method setFont : 'any1 'any2. 'any1 * 'any2 -> unit = fun (font, graphics) ->
        let font = Obj.repr font in
        let graphics = Obj.repr graphics in
        begin
        ignore ((Obj.magic graphics)#setFont ((Obj.magic font)))
        end [@@warning "-20"]

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.graphics.font.FontDebugFactory"
  end
let () = java_register_constructor "FontDebugFactory" (fun arguments -> Obj.repr (new fontDebugFactory (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "FontDebugFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new fontDebugFactory ())))


