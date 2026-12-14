(*

  AllBinary Open License Version 1
  Copyright (c) 2023 AllBinary
  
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
let () = java_register_static "ImageJ2MEScaleUtil.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "ImageJ2MEScaleUtil.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class imageJ2MEScaleUtil () =
  object
    
    

    method scaleArray : 'any1 'return. 'any1 * int * int -> 'return = fun (images, (width : int), (height : int)) ->
        let images = Obj.repr images in
        begin
        for index = 0 to (Array.length (Obj.magic images)) - 1 do
            let image : Obj.t ref = ref ((Obj.repr (Obj.magic images).(index))) in ();
            (Obj.magic images).(index) <- ((Obj.magic (Allbinary_java_null.java_non_null "ImageScaleUtil.getInstance" (java_call_static "ImageScaleUtil.getInstance" (Obj.repr ()))))#createImage2 ((Obj.magic (java_call_static "GameFeatureImageCacheFactory.getInstance" (Obj.repr ()))), (Obj.magic !image), ((float_of_int (width)) /. 2.), (float_of_int (((Obj.magic (!image))#getWidth ()))), (float_of_int (height)), (float_of_int (((Obj.magic (!image))#getHeight ()))), false))
        done;
        (Obj.magic ((Obj.magic images)))
        end [@@warning "-20"]
    

    method scale : 'any1 'return. 'any1 * int * int -> 'return = fun (image, (width : int), (height : int)) ->
        let image = Obj.repr image in
        begin
        (Obj.magic (((Obj.magic (Allbinary_java_null.java_non_null "ImageScaleUtil.getInstance" (java_call_static "ImageScaleUtil.getInstance" (Obj.repr ()))))#createImage2 ((Obj.magic (java_call_static "GameFeatureImageCacheFactory.getInstance" (Obj.repr ()))), (Obj.magic image), (float_of_int (width)), (float_of_int (((Obj.magic image)#getWidth ()))), (float_of_int (height)), (float_of_int (((Obj.magic image)#getHeight ()))), false))))
        end [@@warning "-20"]

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.media.image.ImageJ2MEScaleUtil"
  end
let () = java_register_constructor "ImageJ2MEScaleUtil" (fun arguments -> Obj.repr (new imageJ2MEScaleUtil (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "ImageJ2MEScaleUtil.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new imageJ2MEScaleUtil ())))


