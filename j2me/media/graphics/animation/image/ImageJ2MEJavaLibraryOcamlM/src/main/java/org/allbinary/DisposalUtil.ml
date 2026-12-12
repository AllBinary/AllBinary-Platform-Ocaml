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
(* package org.allbinary *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import javax.microedition.lcdui.Image *)
(* import org.eclipse.swt.graphics.Resource *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "DisposalUtil.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "DisposalUtil.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class disposalUtil () =
  object
    

    method disposeImage : 'any1. 'any1 -> unit = fun (_image) ->
        begin
        ()
        end [@@warning "-20"]
    

    method disposeResource : 'any1. 'any1 -> unit = fun (resource) ->
        let resource = Obj.repr resource in
        begin
        if (not ((Obj.magic resource)#isDisposed ())) then begin
            ignore ((Obj.magic resource)#dispose ())
        end
        end [@@warning "-20"]

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.DisposalUtil"
  end
let () = java_register_constructor "DisposalUtil" (fun arguments -> Obj.repr (new disposalUtil (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "DisposalUtil.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new disposalUtil ())))


