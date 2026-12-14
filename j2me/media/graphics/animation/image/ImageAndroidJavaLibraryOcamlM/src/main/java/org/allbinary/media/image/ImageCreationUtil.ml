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
(* package org.allbinary.media.image *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import javax.microedition.lcdui.Image *)
(* import org.allbinary.image.GameFeatureImageCacheFactory *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "ImageCreationUtil.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "ImageCreationUtil.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class imageCreationUtil () =
  object (self)
    
    

    method createImageWH : 'return. int * int -> 'return = fun ((width : int), (height : int)) ->
        begin
        let image : Obj.t ref = ref ((Obj.repr ((Obj.magic (Allbinary_java_null.java_non_null "GameFeatureImageCacheFactory.getInstance" (java_call_static "GameFeatureImageCacheFactory.getInstance" (Obj.repr ()))))#get ((java_get_class (Obj.repr self)), width, height)))) in ();
        (Obj.magic ((Obj.magic !image)))
        end
    

    method createImage : 'return. int * int * float * float -> 'return = fun ((width : int), (height : int), (maxScaleX : float), (maxScaleY : float)) ->
        begin
        let image : Obj.t ref = ref ((Obj.repr ((Obj.magic (Allbinary_java_null.java_non_null "GameFeatureImageCacheFactory.getInstance" (java_call_static "GameFeatureImageCacheFactory.getInstance" (Obj.repr ()))))#get ((java_get_class (Obj.repr self)), ((int_of_float ((((float_of_int (width)) *. maxScaleX)))) + 1), ((int_of_float ((((float_of_int (height)) *. maxScaleY)))) + 1))))) in ();
        (Obj.magic ((Obj.magic !image)))
        end

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.media.image.ImageCreationUtil"
  end
let () = java_register_constructor "ImageCreationUtil" (fun arguments -> Obj.repr (new imageCreationUtil (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "ImageCreationUtil.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new imageCreationUtil ())))


