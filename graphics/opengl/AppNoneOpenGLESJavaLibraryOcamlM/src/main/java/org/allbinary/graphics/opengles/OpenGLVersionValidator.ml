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
(* package org.allbinary.graphics.opengles *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.graphics.opengles.shader.ShaderComposite *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "OpenGLVersionValidator.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "OpenGLVersionValidator.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class openGLVersionValidator () =
  object
    val mutable eGL_CONTEXT_CLIENT_VERSION_VALUE : int = 0
    method eGL_CONTEXT_CLIENT_VERSION_VALUE = eGL_CONTEXT_CLIENT_VERSION_VALUE
    method set_eGL_CONTEXT_CLIENT_VERSION_VALUE value' = eGL_CONTEXT_CLIENT_VERSION_VALUE <- value'
    

    method isGL31OrHigher () : bool =
        begin
        false
        end
    

    method isAvailable ((_glVersionRequired : string)) : bool =
        begin
        false
        end
    

    method setShaderComposite : 'any1 'any2. 'any1 * 'any2 -> unit = fun (_shaderComposite, _anyType) ->
        begin
        ()
        end [@@warning "-20"]

    initializer
      begin
        eGL_CONTEXT_CLIENT_VERSION_VALUE <- (- 1);
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.graphics.opengles.OpenGLVersionValidator"
  end
let () = java_register_constructor "OpenGLVersionValidator" (fun arguments -> Obj.repr (new openGLVersionValidator (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "OpenGLVersionValidator.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new openGLVersionValidator ())))


