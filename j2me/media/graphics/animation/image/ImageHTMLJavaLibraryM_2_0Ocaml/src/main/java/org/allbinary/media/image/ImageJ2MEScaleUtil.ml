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
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.microemu.device.playn.PlaynImmutableImage *)
(* import org.microemu.device.playn.PlaynMutableImage *)
(* import playn.core.Canvas *)
(* import playn.core.CoreImage *)
(* import playn.core.ImageImpl *)
(* import playn.core.PlayN *)
(* import playn.html.HtmlGraphics *)
(* import playn.html.HtmlImage *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "ImageJ2MEScaleUtil.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "ImageJ2MEScaleUtil.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class imageJ2MEScaleUtil () =
  object (self)
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    
    

    method scaleArray : 'any1 'return. 'any1 * int * int -> 'return = fun (images, (width : int), (height : int)) ->
        let images = Obj.repr images in
        begin
        let scaledImages : Obj.t ref = ref ((Obj.repr (Array.make ((Array.length (Obj.magic images))) (Obj.magic 0)))) in ();
        let index : int ref = ref ((Array.length (Obj.magic images))) in ();
        while ((index := !index - 1; !index) >= 0) do
            (Obj.magic !scaledImages).(!index) <- (self#scale ((Obj.magic images).(!index), width, height))
        done;
        (Obj.magic ((Obj.magic !scaledImages)))
        end [@@warning "-20"]
    

    method scale : 'any1 'return. 'any1 * int * int -> 'return = fun (image, (width : int), (height : int)) ->
        let image = Obj.repr image in
        begin
        let originalPlayNImage : Obj.t ref = ref ((Obj.repr (Obj.magic 0))) in ();
        if ((Obj.magic image)#isMutable ()) then begin
            let originalHTMLImage : Obj.t ref = ref ((Obj.repr (Obj.magic (Obj.magic image)))) in ();
            originalPlayNImage := Obj.repr ((Obj.magic ((Obj.magic (!originalHTMLImage))#getImage ())))
        end else begin
            let originalHTMLImage : Obj.t ref = ref ((Obj.repr (Obj.magic (Obj.magic image)))) in ();
            originalPlayNImage := Obj.repr ((Obj.magic ((Obj.magic (!originalHTMLImage))#getImage ())))
        end;
        let scaledImage : Obj.t ref = ref ((Obj.repr (Obj.magic (java_call_static "Image.createImageWH" (Obj.repr (width, height)))))) in ();
        let htmlImage : Obj.t ref = ref ((Obj.repr (Obj.magic (Obj.magic !scaledImage)))) in ();
        let scaledPlayNImage : Obj.t ref = ref ((Obj.repr (Obj.magic ((Obj.magic (!htmlImage))#getImage ())))) in ();
        let canvas : Obj.t ref = ref ((Obj.repr (((Obj.magic ((PlayN.getInstance ())#graphics ())))#get ((Obj.magic (Obj.magic !scaledPlayNImage)))))) in ();
        ignore ((Obj.magic (!canvas))#drawScale ((Obj.magic !originalPlayNImage), 0, 0, ((Obj.magic (!scaledImage))#getWidth ()), ((Obj.magic (!scaledImage))#getHeight ()), 0, 0, ((Obj.magic image)#getWidth ()), ((Obj.magic image)#getHeight ())));
        (Obj.magic ((Obj.magic !scaledImage)))
        end [@@warning "-20"]

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.media.image.ImageJ2MEScaleUtil"
  end [@@warning "-20"]
let () = java_register_constructor "ImageJ2MEScaleUtil" (fun arguments -> Obj.repr (new imageJ2MEScaleUtil (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "ImageJ2MEScaleUtil.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new imageJ2MEScaleUtil ())))


