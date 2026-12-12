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
(* package org.allbinary.animation.image *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.logic.util.cache.BasicArrayListResetablePool *)
(* import org.allbinary.logic.util.cache.CacheableInterface *)
(* import org.allbinary.logic.util.cache.CacheableInterfaceFactoryInterface *)
(* import org.allbinary.logic.util.cache.PoolInterface *)

let iMAGE_ROTATION_ANIMATION_POOL_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_iMAGE_ROTATION_ANIMATION_POOL : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !iMAGE_ROTATION_ANIMATION_POOL_cell with Lazy.Undefined -> java_null)
let set_iMAGE_ROTATION_ANIMATION_POOL value' = iMAGE_ROTATION_ANIMATION_POOL_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "ImageArrayRotationAnimationPool.get_iMAGE_ROTATION_ANIMATION_POOL" (fun _ -> Obj.repr (get_iMAGE_ROTATION_ANIMATION_POOL ()))
let () = java_register_static "ImageArrayRotationAnimationPool.set_iMAGE_ROTATION_ANIMATION_POOL" (fun value' -> set_iMAGE_ROTATION_ANIMATION_POOL value'; Obj.repr ())
class imageArrayRotationAnimationPool ((cacheableInterfaceFactoryInterface_arg : CacheableInterfaceFactoryInterface.cacheableInterfaceFactoryInterface)) =
  object
    inherit BasicArrayListResetablePool.basicArrayListResetablePool (cacheableInterfaceFactoryInterface_arg) as super
    
    

    method remove : 'any1 'return. 'any1 -> 'return = fun (key) ->
        let key = Obj.repr key in
        begin
        let cacheableInterface : CacheableInterface.cacheableInterface ref = ref (((super#remove (key)) :> CacheableInterface.cacheableInterface)) in ();
        let allBinaryImageRotationAnimationInfo : ImageArrayRotationAnimationInfo.imageArrayRotationAnimationInfo ref = ref (((Obj.magic key) :> ImageArrayRotationAnimationInfo.imageArrayRotationAnimationInfo)) in ();
        let imageArrayRotationAnimationCacheable : ImageArrayRotationAnimationCacheable.imageArrayRotationAnimationCacheable ref = ref ((((Obj.magic !cacheableInterface)) :> ImageArrayRotationAnimationCacheable.imageArrayRotationAnimationCacheable)) in ();
        ignore ((!imageArrayRotationAnimationCacheable)#setImageArray (((!allBinaryImageRotationAnimationInfo)#getImageArray ())));
        (Obj.magic (!cacheableInterface))
        end [@@warning "-7"]

    initializer
      begin
        ();
        (* super(...) is the inherit clause *) ()
      end
    method jvmBinaryClassName () = "org.allbinary.animation.image.ImageArrayRotationAnimationPool"
  end
let () = java_register_constructor "ImageArrayRotationAnimationPool" (fun arguments -> Obj.repr (new imageArrayRotationAnimationPool (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.obj (get_iMAGE_ROTATION_ANIMATION_POOL ()) : PoolInterface.poolInterface)))
        end
let () = java_register_static "ImageArrayRotationAnimationPool.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = iMAGE_ROTATION_ANIMATION_POOL_cell := lazy (Obj.repr ((new imageArrayRotationAnimationPool (((new ImageArrayRotationAnimationCacheableInterfaceFactory.imageArrayRotationAnimationCacheableInterfaceFactory ()) : ImageArrayRotationAnimationCacheableInterfaceFactory.imageArrayRotationAnimationCacheableInterfaceFactory :> CacheableInterfaceFactoryInterface.cacheableInterfaceFactoryInterface)))))


