(* Generated Code Do Not Modify *)
(* package org.allbinary.media.image *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import javax.microedition.lcdui.Image *)
(* import org.allbinary.graphics.opengles.OpenGLUtil *)
(* import org.allbinary.image.opengles.OpenGLESImage *)
(* import org.allbinary.image.opengles.OpenGLESImageExclusionUtil *)


let addImage : 'any1 'any2 'return. 'any1 * 'any2 -> 'return = fun (util, image) ->
        let util = Obj.repr util in
        let image = Obj.repr image in
        begin
        (Obj.magic (((Obj.magic util)#addImage ((Obj.magic image)))))
        end [@@warning "-20"]

and isCustomScaling : 'any1 'any2. 'any1 * 'any2 -> bool = fun (util, image) ->
        let util = Obj.repr util in
        let image = Obj.repr image in
        begin
        ((Obj.magic util)#isCustomScaling ((Obj.magic image)))
        end [@@warning "-20"]

and getOpenGLESImage : 'any1 'return. 'any1 -> 'return = fun (image) ->
        let image = Obj.repr image in
        begin
        (Obj.magic ((Obj.magic (Obj.magic image))))
        end [@@warning "-20"]

and getBitmapImage : 'any1 'return. 'any1 -> 'return = fun (image) ->
        let image = Obj.repr image in
        begin
        (Obj.magic (((Obj.magic (Obj.magic image))#openGLBitmap#getImage ())))
        end [@@warning "-20"]

and asImage : 'any1 'return. 'any1 -> 'return = fun (image) ->
        let image = Obj.repr image in
        begin
        (Obj.magic ((Obj.magic image)))
        end [@@warning "-20"]

let () = java_register_static "SwtOpenGLESImageBridge.addImage" (fun arguments -> Obj.repr (addImage (Obj.obj arguments)))
let () = java_register_static "SwtOpenGLESImageBridge.isCustomScaling" (fun arguments -> Obj.repr (isCustomScaling (Obj.obj arguments)))
let () = java_register_static "SwtOpenGLESImageBridge.getOpenGLESImage" (fun arguments -> Obj.repr (getOpenGLESImage (Obj.obj arguments)))
let () = java_register_static "SwtOpenGLESImageBridge.getBitmapImage" (fun arguments -> Obj.repr (getBitmapImage (Obj.obj arguments)))
let () = java_register_static "SwtOpenGLESImageBridge.asImage" (fun arguments -> Obj.repr (asImage (Obj.obj arguments)))
class swtOpenGLESImageBridge () =
  object
    

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.media.image.SwtOpenGLESImageBridge"
  end
let () = java_register_constructor "SwtOpenGLESImageBridge" (fun arguments -> Obj.repr (new swtOpenGLESImageBridge (Obj.obj arguments)))


