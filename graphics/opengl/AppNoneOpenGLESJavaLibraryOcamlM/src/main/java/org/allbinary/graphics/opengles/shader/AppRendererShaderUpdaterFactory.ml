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
let () = java_register_static "AppRendererShaderUpdaterFactory.get_instanceC" (fun _ -> Obj.repr (get_instanceC ()))
let () = java_register_static "AppRendererShaderUpdaterFactory.set_instanceC" (fun value' -> set_instanceC value'; Obj.repr ())
class appRendererShaderUpdaterFactory () =
  object
    inherit ShaderUpdater.shaderUpdater ()
    val mutable nULL_SHADER_COMPOSITE_ARRAY : Obj.t = Obj.repr 0
    method nULL_SHADER_COMPOSITE_ARRAY : 'r. 'r = Obj.magic nULL_SHADER_COMPOSITE_ARRAY
    method set_nULL_SHADER_COMPOSITE_ARRAY : 'v. 'v -> unit = fun value' -> nULL_SHADER_COMPOSITE_ARRAY <- Obj.repr value'
    val mutable shaderCompositeArray : Obj.t = Obj.repr 0
    method shaderCompositeArray : 'r. 'r = Obj.magic shaderCompositeArray
    method set_shaderCompositeArray : 'v. 'v -> unit = fun value' -> shaderCompositeArray <- Obj.repr value'
    val mutable shaderOpenGLProcessorArray : ShaderOpenGLProcessor.shaderOpenGLProcessor array = (Obj.magic 0)
    method shaderOpenGLProcessorArray = shaderOpenGLProcessorArray
    method set_shaderOpenGLProcessorArray value' = shaderOpenGLProcessorArray <- value'
    

    method getTestShaders : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic (shaderOpenGLProcessorArray))
        end [@@warning "-7"]
    

    method setShaderComposite : 'any1. 'any1 -> unit = fun (_object3d) ->
        begin
        ()
        end [@@warning "-7"]

    initializer
      begin
        nULL_SHADER_COMPOSITE_ARRAY <- (Obj.repr (Array.make (0) (Obj.magic 0)));
        shaderCompositeArray <- (Obj.repr (Obj.magic nULL_SHADER_COMPOSITE_ARRAY));
        shaderOpenGLProcessorArray <- (Array.make (0) (Obj.magic 0));
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.graphics.opengles.shader.AppRendererShaderUpdaterFactory"
  end [@@warning "-20"]
let () = java_register_constructor "AppRendererShaderUpdaterFactory" (fun arguments -> Obj.repr (new appRendererShaderUpdaterFactory (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instanceC ()))))
        end
let () = java_register_static "AppRendererShaderUpdaterFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instanceC_cell := lazy (Obj.repr ((new appRendererShaderUpdaterFactory ())))


