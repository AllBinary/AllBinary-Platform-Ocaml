(*
 
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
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

let instanceC_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instanceC : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instanceC_cell with Lazy.Undefined -> java_null)
let set_instanceC value' = instanceC_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "ModifierOpenGLESImageProcessor.get_instanceC" (fun _ -> Obj.repr (get_instanceC ()))
let () = java_register_static "ModifierOpenGLESImageProcessor.set_instanceC" (fun value' -> set_instanceC value'; Obj.repr ())
class modifierOpenGLESImageProcessor () =
  object
    inherit OpenGLESImageProcessor.openGLESImageProcessor ()
    

    method colorMask : 'any1. 'any1 * float * float * float * float -> unit = fun (gl, (red : float), (green : float), (blue : float), (alpha : float)) ->
        let gl = Obj.repr gl in
        begin
        ignore ((Obj.magic gl)#glColor4f (red, green, blue, alpha))
        end [@@warning "-7-20"]

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.image.opengles.ModifierOpenGLESImageProcessor"
  end
let () = java_register_constructor "ModifierOpenGLESImageProcessor" (fun arguments -> Obj.repr (new modifierOpenGLESImageProcessor (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instanceC ()))))
        end
let () = java_register_static "ModifierOpenGLESImageProcessor.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instanceC_cell := lazy (Obj.repr ((new modifierOpenGLESImageProcessor ())))


