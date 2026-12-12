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
(* import javax.microedition.khronos.opengles.GL10 *)
(* import org.allbinary.graphics.opengles.NullOpenGLProcessorFactory *)
(* import org.allbinary.graphics.opengles.OpenGLCapabilities *)
(* import org.allbinary.graphics.opengles.OpenGLProcessor *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "NullShaderComposite.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "NullShaderComposite.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class nullShaderComposite ((requiresOpenGLVersion_arg : string), (shaderArray_arg : Shader.shader array), compositeShaderUpdater_arg, (shaderInitializer_arg : ShaderInitializer.shaderInitializer), modelViewProjection_arg, (colorOpenGLProcessor_arg : OpenGLProcessor.openGLProcessor), (vertexOpenGLProcessor_arg : OpenGLProcessor.openGLProcessor), (disableProgramShaderOpenGLProcessor_arg : OpenGLProcessor.openGLProcessor)) =
  object (self)
    inherit ShaderComposite.shaderComposite (requiresOpenGLVersion_arg, shaderArray_arg, compositeShaderUpdater_arg, shaderInitializer_arg, modelViewProjection_arg, colorOpenGLProcessor_arg, vertexOpenGLProcessor_arg, disableProgramShaderOpenGLProcessor_arg)
    

    initializer
      begin
        ();
        (* super(...) is the inherit clause *) ();
        (self#set_useProgramShaderOpenGLProcessor) (Obj.magic ((NullOpenGLProcessorFactory.getInstance ())))
      end
    method jvmBinaryClassName () = "org.allbinary.graphics.opengles.shader.NullShaderComposite"
  end
let () = java_register_constructor "NullShaderComposite" (fun arguments -> Obj.repr (new nullShaderComposite (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "NullShaderComposite.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((object (self)
        inherit nullShaderComposite ((Obj.magic (java_call_static "OpenGLCapabilities.getInstance" (Obj.repr ())))#vERSION_2_0, [| (new Shader.shader ()); (new Shader.shader ()) |], (Obj.magic (java_call_static "CompositeShaderUpdater.getInstance" (Obj.repr ()))), (ShaderInitializer.getInstance ()), (Obj.magic (java_call_static "ModelViewProjection.getInstance" (Obj.repr ()))), (NullOpenGLProcessorFactory.getInstance ()), (NullOpenGLProcessorFactory.getInstance ()), (NullOpenGLProcessorFactory.getInstance ())) as super
        

        method init : 'any1. 'any1 -> unit = fun (_gl) ->
            begin
            ()
            end [@@warning "-20"]
    end)))


