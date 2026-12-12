(*
 
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
*)
(* Generated Code Do Not Modify *)
(* package org.allbinary.image.opengles *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import javax.microedition.khronos.opengles.GL10 *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "OpenGLESImageTranslate.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "OpenGLESImageTranslate.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class openGLESImageTranslate () =
  object
    

    method translate : 'any1 'any2. 'any1 * 'any2 * float * float -> unit = fun (gl, openGLESImage, (x : float), (y : float)) ->
        let gl = Obj.repr gl in
        let openGLESImage = Obj.repr openGLESImage in
        begin
        ignore ((Obj.magic (Obj.magic openGLESImage))#imageProcessor#translate ((Obj.magic gl), x, y))
        end [@@warning "-20"]
    

    method translate2 : 'any1 'any2. 'any1 * 'any2 -> unit = fun (_gl, _openGLESImage) ->
        begin
        ()
        end [@@warning "-20"]

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.image.opengles.OpenGLESImageTranslate"
  end
let () = java_register_constructor "OpenGLESImageTranslate" (fun arguments -> Obj.repr (new openGLESImageTranslate (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "OpenGLESImageTranslate.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new openGLESImageTranslate ())))


