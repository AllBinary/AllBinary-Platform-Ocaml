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
(* package org.allbinary.graphics.threed *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import javax.microedition.lcdui.Font *)
(* import javax.microedition.midlet.MIDlet *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "SWTJOGLProcessor.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "SWTJOGLProcessor.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class sWTJOGLProcessor () =
  object (self)
    val mutable glHolder : Obj.t = Obj.repr 0
    method glHolder : 'r. 'r = Obj.magic glHolder
    method set_glHolder : 'v. 'v -> unit = fun value' -> glHolder <- Obj.repr value'
    

    method init : 'any1 'any2. 'any1 * 'any2 -> unit = fun (_display, _comp) ->
        begin
        ()
        end
    

    method isHolderCreated () : bool =
        begin
        (Obj.magic (Obj.magic glHolder))#isCreated
        end
    

    method setRenderer : 'any1. 'any1 -> unit = fun (_renderer) ->
        begin
        ()
        end
    

    method isJOGL () : bool =
        begin
        false
        end
    

    method createSurface () : unit =
        begin
        ()
        end
    

    method onSurfaceCreated () : unit =
        begin
        ()
        end
    

    method onSurfaceChangedForEvent : 'any1. 'any1 -> unit = fun (_event) ->
        begin
        ()
        end
    

    method onSurfaceChanged () : unit =
        begin
        ()
        end
    

    method onSurfaceChangedWH ((_width : int), (_height : int)) : unit =
        begin
        ()
        end
    

    method addListener () : unit =
        begin
        ()
        end
    

    method addListeners : 'any1. 'any1 -> unit = fun (_midlet) ->
        begin
        ()
        end [@@warning "-20"]
    

    method run () : unit =
        begin
        ()
        end
    

    method clear () : unit =
        begin
        ()
        end
    

    method setCustom ((_width : int), (_height : int), (_ratio : float)) : unit =
        begin
        ()
        end
    

    method setRatioProcessor : 'any1. 'any1 -> unit = fun (_ratioProcessor) ->
        begin
        ()
        end [@@warning "-20"]
    

    method charWidth : 'any1. 'any1 * char -> int = fun (_font, (_ch : char)) ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end [@@warning "-20"]
    

    method charsWidth : 'any1. 'any1 * char array * int * int -> int = fun (_font, (_ch : char array), (_offset : int), (_length : int)) ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end [@@warning "-20"]
    

    method stringWidth : 'any1. 'any1 * string -> int = fun (_font, (_str : string)) ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end [@@warning "-20"]
    

    method substringWidth : 'any1. 'any1 * string * int * int -> int = fun (_font, (_str : string), (_offset : int), (_len : int)) ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end [@@warning "-20"]

    initializer
      begin
        glHolder <- (Obj.repr (object (self)
        (* late bound GLHolder *)
        

        method run : 'any1. 'any1 -> unit = fun (_renderer) ->
            begin
            ()
            end
    end));
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.graphics.threed.SWTJOGLProcessor"
  end [@@warning "-20"]
let () = java_register_constructor "SWTJOGLProcessor" (fun arguments -> Obj.repr (new sWTJOGLProcessor (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "SWTJOGLProcessor.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new sWTJOGLProcessor ())))


