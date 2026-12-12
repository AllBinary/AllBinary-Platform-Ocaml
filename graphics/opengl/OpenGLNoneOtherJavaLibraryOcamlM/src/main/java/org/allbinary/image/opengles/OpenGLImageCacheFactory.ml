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
(* package org.allbinary.image.opengles *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.image.ImageCache *)

let iMAGE_CACHE_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_iMAGE_CACHE : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !iMAGE_CACHE_cell with Lazy.Undefined -> java_null)
let set_iMAGE_CACHE value' = iMAGE_CACHE_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "OpenGLImageCacheFactory.get_iMAGE_CACHE" (fun _ -> Obj.repr (get_iMAGE_CACHE ()))
let () = java_register_static "OpenGLImageCacheFactory.set_iMAGE_CACHE" (fun value' -> set_iMAGE_CACHE value'; Obj.repr ())
class openGLImageCacheFactory () =
  object

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.image.opengles.OpenGLImageCacheFactory"
  end
let () = java_register_constructor "OpenGLImageCacheFactory" (fun arguments -> Obj.repr (new openGLImageCacheFactory (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_iMAGE_CACHE ()))))
        end

and init () : unit =
        begin
        if ((Obj.repr ((Obj.magic (get_iMAGE_CACHE ())))) == (Obj.repr ((Obj.magic 0)))) then begin
            ()
        end
        end
let () = java_register_static "OpenGLImageCacheFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))
let () = java_register_static "OpenGLImageCacheFactory.init" (fun arguments -> Obj.repr (init (Obj.obj arguments)))

let () = iMAGE_CACHE_cell := lazy (Obj.repr ((Obj.magic (java_call_static "ImageCache.get_nULL_IMAGE_CACHE" (Obj.repr ())))))


