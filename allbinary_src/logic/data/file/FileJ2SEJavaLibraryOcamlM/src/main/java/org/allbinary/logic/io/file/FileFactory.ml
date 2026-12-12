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
(* package org.allbinary.logic.io.file *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "FileFactory.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "FileFactory.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class fileFactory () =
  object
    

    method getInstance : 'return. string -> 'return = fun ((filePath : string)) ->
        begin
        (Obj.magic ((Obj.magic (java_call_static "AbFile.createAbFileFromRawPath" (Obj.repr (filePath))))))
        end

    method getInstance_j1 : 'return. string -> 'return = fun ((filePath : string)) ->
        begin
        (Obj.magic ((Obj.magic (java_call_static "AbFile.createAbFileFromRawPath" (Obj.repr (filePath))))))
        end
    

    method getInstance_j2 : 'any1 'return. 'any1 * string -> 'return = fun (file, (childFilePath : string)) ->
        let file = Obj.repr file in
        begin
        (Obj.magic ((Obj.magic (java_call_static "AbFile.createAbFileWithChild" (Obj.repr ((Obj.magic file), childFilePath))))))
        end [@@warning "-20"]
    

    method isFile ((path : string)) : bool =
        try
        begin
        let file : Obj.t ref = ref ((Obj.repr (Obj.magic (java_call_static "AbFile.createAbFile" (Obj.repr (path)))))) in ();
        if ((Obj.magic (!file))#exists ()) then begin
            raise (Java_return (Obj.repr (true)))
        end else begin
            raise (Java_return (Obj.repr (false)))
        end
        end
        with Java_return value -> Obj.obj value

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.io.file.FileFactory"
  end
let () = java_register_constructor "FileFactory" (fun arguments -> Obj.repr (new fileFactory (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "FileFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new fileFactory ())))


