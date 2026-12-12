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
(* import org.microemu.device.playn.PlaynImmutableImage *)
(* import org.microemu.device.playn.PlaynMutableImage *)
(* import playn.core.Canvas *)
(* import playn.core.CoreImage *)
(* import playn.core.ImageImpl *)
(* import playn.html.HTMLPlaynUtil *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "ImageRotationUtil.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "ImageRotationUtil.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class imageRotationUtil () =
  object (self)
    val mutable playnUtil : Obj.t = Obj.repr 0
    method playnUtil : 'r. 'r = Obj.magic playnUtil
    method set_playnUtil : 'v. 'v -> unit = fun value' -> playnUtil <- Obj.repr value'
    
    

    method rotateImage : 'any1 'any2 'return. 'any1 * 'any2 * int -> 'return = fun (originalImage, image, (totalAngle : int)) ->
        let originalImage = Obj.repr originalImage in
        let image = Obj.repr image in
        try
        begin
        if ((Obj.magic image)#isMutable ()) then begin
            let htmlImage : Obj.t ref = ref ((Obj.repr (Obj.magic (Obj.magic image)))) in ();
            let canvasImage : Obj.t ref = ref ((Obj.repr (Obj.magic ((Obj.magic (!htmlImage))#getImage ())))) in ();
            let canvas : Obj.t ref = ref ((Obj.repr ((Obj.magic playnUtil)#getCanvas ((Obj.magic !canvasImage))))) in ();
            ignore ((Obj.magic (!canvas))#save ());
            ignore ((Obj.magic (!canvas))#clear ());
            ignore ((Obj.magic (!canvas))#translate ((((Obj.magic originalImage)#getWidth ()) / 2), (((Obj.magic originalImage)#getHeight ()) / 2)));
            let image2 : Obj.t ref = ref ((Obj.repr (self#rotateImageCanvasSurface ((Obj.magic originalImage), (Obj.magic image), (Obj.magic !canvas), totalAngle)))) in ();
            (self#drawImage ((Obj.magic originalImage), (Obj.magic image), (Obj.magic !canvas)));
            ignore ((Obj.magic (!canvas))#restore ());
            raise (Java_return (Obj.repr ((Obj.magic !image2))))
        end else begin
            raise (Java_return (Obj.repr ((Obj.magic 0))))
        end
        end
        with Java_return value -> Obj.obj value [@@warning "-20"]
    

    method rotateImageCanvasSurfaceClear : 'any1 'any2 'any3 'return. 'any1 * 'any2 * 'any3 * int -> 'return = fun (originalImage, image, canvasSurface, (totalAngle : int)) ->
        let originalImage = Obj.repr originalImage in
        let image = Obj.repr image in
        let canvasSurface = Obj.repr canvasSurface in
        try
        begin
        if ((Obj.magic image)#isMutable ()) then begin
            ignore ((Obj.magic canvasSurface)#translate (((- ((Obj.magic originalImage)#getWidth ())) / 2), ((- ((Obj.magic originalImage)#getHeight ())) / 2)));
            ignore ((Obj.magic canvasSurface)#clear ());
            ignore ((Obj.magic canvasSurface)#translate ((((Obj.magic originalImage)#getWidth ()) / 2), (((Obj.magic originalImage)#getHeight ()) / 2)));
            raise (Java_return (Obj.repr ((self#rotateImageCanvasSurface ((Obj.magic originalImage), (Obj.magic image), (Obj.magic canvasSurface), totalAngle)))))
        end else begin
            raise (Java_return (Obj.repr ((Obj.magic 0))))
        end
        end
        with Java_return value -> Obj.obj value [@@warning "-20"]
    

    method rotateImageCanvasSurface : 'any1 'any2 'any3 'return. 'any1 * 'any2 * 'any3 * int -> 'return = fun (_originalImage, image, canvasSurface, (totalAngle : int)) ->
        let image = Obj.repr image in
        let canvasSurface = Obj.repr canvasSurface in
        try
        begin
        if ((Obj.magic image)#isMutable ()) then begin
            ignore ((Obj.magic canvasSurface)#rotate (((totalAngle) *. Float.pi /. 180.0)));
            raise (Java_return (Obj.repr ((Obj.magic image))))
        end else begin
            raise (Java_return (Obj.repr ((Obj.magic 0))))
        end
        end
        with Java_return value -> Obj.obj value [@@warning "-20"]
    

    method drawImage : 'any1 'any2 'any3. 'any1 * 'any2 * 'any3 -> unit = fun (originalImage, _image, canvasSurface) ->
        let originalImage = Obj.repr originalImage in
        let canvasSurface = Obj.repr canvasSurface in
        begin
        let originalPlayNImage : Obj.t ref = ref ((Obj.repr (Obj.magic 0))) in ();
        if ((Obj.magic originalImage)#isMutable ()) then begin
            let originalHTMLImage : Obj.t ref = ref ((Obj.repr (Obj.magic (Obj.magic originalImage)))) in ();
            originalPlayNImage := Obj.repr ((Obj.magic ((Obj.magic (!originalHTMLImage))#getImage ())))
        end else begin
            let originalHTMLImage : Obj.t ref = ref ((Obj.repr (Obj.magic (Obj.magic originalImage)))) in ();
            originalPlayNImage := Obj.repr ((Obj.magic ((Obj.magic (!originalHTMLImage))#getImage ())))
        end;
        ignore ((Obj.magic canvasSurface)#draw ((Obj.magic !originalPlayNImage), ((- ((Obj.magic originalImage)#getWidth ())) / 2), ((- ((Obj.magic originalImage)#getHeight ())) / 2)))
        end [@@warning "-20"]
    

    method createRotatedImage : 'any1 'return. 'any1 * int -> 'return = fun (originalImage, (rotationInDegrees : int)) ->
        let originalImage = Obj.repr originalImage in
        begin
        let image : Obj.t ref = ref ((Obj.repr ((ImageCreationUtil.getInstance ())#createImageWH (((Obj.magic originalImage)#getWidth ()), ((Obj.magic originalImage)#getHeight ()))))) in ();
        let rotatedImage : Obj.t ref = ref ((Obj.repr (self#rotateImage ((Obj.magic originalImage), (Obj.magic !image), rotationInDegrees)))) in ();
        if ((Obj.repr ((Obj.magic !rotatedImage))) == (Obj.repr ((Obj.magic 0)))) then begin
            raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr ("Not Mutable")))
        end;
        (Obj.magic ((Obj.magic !rotatedImage)))
        end [@@warning "-20"]

    initializer
      begin
        playnUtil <- (Obj.repr (HTMLPlaynUtil.getInstance ()));
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.media.image.ImageRotationUtil"
  end [@@warning "-20"]
let () = java_register_constructor "ImageRotationUtil" (fun arguments -> Obj.repr (new imageRotationUtil (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "ImageRotationUtil.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new imageRotationUtil ())))


