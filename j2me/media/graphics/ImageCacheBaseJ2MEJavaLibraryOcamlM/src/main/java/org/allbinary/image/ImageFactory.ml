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
(* package org.allbinary.image *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.io.InputStream *)
(* import javax.microedition.lcdui.Image *)
(* import org.allbinary.MIDPUtil *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "ImageFactory.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "ImageFactory.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class imageFactory () =
  object
    

    method createImageUrl : 'return. string -> 'return = fun ((url : string)) ->
        begin
        (Obj.magic ((Obj.magic (java_call_static "Image.createImage_j1" (Obj.repr (url))))))
        end
    

    method createImage : 'return. string * int * int -> 'return = fun ((_caller : string), (width : int), (height : int)) ->
        begin
        (Obj.magic (((Obj.magic (Allbinary_java_null.java_non_null "MIDPUtil.getInstance" (java_call_static "MIDPUtil.getInstance" (Obj.repr ()))))#createImageWH (width, height))))
        end
    

    method createImageFromInputStream : 'any1 'any2 'return. 'any1 * 'any2 -> 'return = fun (_key, inputStream) ->
        let inputStream = Obj.repr inputStream in
        begin
        let image : Obj.t ref = ref ((Obj.repr ((Obj.magic (Allbinary_java_null.java_non_null "MIDPUtil.getInstance" (java_call_static "MIDPUtil.getInstance" (Obj.repr ()))))#createImageFromInputStream ((Obj.magic inputStream))))) in ();
        (Obj.magic ((Obj.magic !image)))
        end [@@warning "-20"]

    method createImageFromInputStream_j2 : 'any1 'any2 'return. 'any1 * 'any2 -> 'return = fun (_key, inputStream) ->
        let inputStream = Obj.repr inputStream in
        begin
        let image : Obj.t ref = ref ((Obj.repr ((Obj.magic (Allbinary_java_null.java_non_null "MIDPUtil.getInstance" (java_call_static "MIDPUtil.getInstance" (Obj.repr ()))))#createImageFromInputStream ((Obj.magic inputStream))))) in ();
        (Obj.magic ((Obj.magic !image)))
        end [@@warning "-20"]
    

    method createImageFromInputStream_j1 : 'any1 'return. 'any1 -> 'return = fun (inputStream) ->
        let inputStream = Obj.repr inputStream in
        begin
        (Obj.magic (((Obj.magic (Allbinary_java_null.java_non_null "MIDPUtil.getInstance" (java_call_static "MIDPUtil.getInstance" (Obj.repr ()))))#createImageFromInputStream ((Obj.magic inputStream)))))
        end [@@warning "-20"]

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.image.ImageFactory"
  end
let () = java_register_constructor "ImageFactory" (fun arguments -> Obj.repr (new imageFactory (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "ImageFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new imageFactory ())))


