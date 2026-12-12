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
(* package org.allbinary.graphics.opengles.shader *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]

let instanceC_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instanceC : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instanceC_cell with Lazy.Undefined -> java_null)
let set_instanceC value' = instanceC_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "SimpleShaderInitializer.get_instanceC" (fun _ -> Obj.repr (get_instanceC ()))
let () = java_register_static "SimpleShaderInitializer.set_instanceC" (fun value' -> set_instanceC value'; Obj.repr ())
class simpleShaderInitializer () =
  object
    inherit ShaderInitializer.shaderInitializer ()

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.graphics.opengles.shader.SimpleShaderInitializer"
  end
let () = java_register_constructor "SimpleShaderInitializer" (fun arguments -> Obj.repr (new simpleShaderInitializer (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instanceC ()))))
        end
let () = java_register_static "SimpleShaderInitializer.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instanceC_cell := lazy (Obj.repr ((new simpleShaderInitializer ())))


