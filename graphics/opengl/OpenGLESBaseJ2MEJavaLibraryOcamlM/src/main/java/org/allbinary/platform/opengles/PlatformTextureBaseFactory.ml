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
(* package org.allbinary.platform.opengles *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import javax.microedition.khronos.opengles.GL10 *)
(* import javax.microedition.lcdui.Image *)
(* import org.allbinary.string.CommonStrings *)

let nULL_PLATFORM_TEXTURE_BASE_FACTORY_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_nULL_PLATFORM_TEXTURE_BASE_FACTORY : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !nULL_PLATFORM_TEXTURE_BASE_FACTORY_cell with Lazy.Undefined -> java_null)
let set_nULL_PLATFORM_TEXTURE_BASE_FACTORY value' = nULL_PLATFORM_TEXTURE_BASE_FACTORY_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "PlatformTextureBaseFactory.get_nULL_PLATFORM_TEXTURE_BASE_FACTORY" (fun _ -> Obj.repr (get_nULL_PLATFORM_TEXTURE_BASE_FACTORY ()))
let () = java_register_static "PlatformTextureBaseFactory.set_nULL_PLATFORM_TEXTURE_BASE_FACTORY" (fun value' -> set_nULL_PLATFORM_TEXTURE_BASE_FACTORY value'; Obj.repr ())
class platformTextureBaseFactory () =
  object
    val mutable commonStrings : CommonStrings.commonStrings = (Obj.magic 0)
    method commonStrings = commonStrings
    method set_commonStrings value' = commonStrings <- value'
    

    method load : 'any1 'any4. 'any1 * int * int * 'any4 * int * bool -> unit = fun (_gl, (_target : int), (_level : int), _image, (_border : int), (_flip : bool)) ->
        begin
        ()
        end [@@warning "-20"]

    initializer
      begin
        commonStrings <- ((CommonStrings.getInstance ()) :> CommonStrings.commonStrings);
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.platform.opengles.PlatformTextureBaseFactory"
  end
let () = java_register_constructor "PlatformTextureBaseFactory" (fun arguments -> Obj.repr (new platformTextureBaseFactory (Obj.obj arguments)))

let () = nULL_PLATFORM_TEXTURE_BASE_FACTORY_cell := lazy (Obj.repr ((new platformTextureBaseFactory ())))


