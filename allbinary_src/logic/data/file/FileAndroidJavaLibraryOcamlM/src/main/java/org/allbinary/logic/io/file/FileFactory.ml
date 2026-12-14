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
(* import java.io.FileNotFoundException *)
(* import android.content.Context *)
(* import org.allbinary.data.resource.ResourceUtil *)

let sINGLETON_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_sINGLETON : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !sINGLETON_cell with Lazy.Undefined -> java_null)
let set_sINGLETON value' = sINGLETON_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "FileFactory.get_sINGLETON" (fun _ -> Obj.repr (get_sINGLETON ()))
let () = java_register_static "FileFactory.set_sINGLETON" (fun value' -> set_sINGLETON value'; Obj.repr ())
class fileFactory (context_arg) =
  object
    val mutable context : Obj.t = Obj.repr 0
    method context : 'r. 'r = Obj.magic context
    method set_context : 'v. 'v -> unit = fun value' -> context <- Obj.repr value'
    
    

    method isFile ((path : string)) : bool =
        begin
        (try
            ignore ((Obj.magic context)#openFileInput (path));
            true
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            false
        end)
        end
    

    method getContext : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic context)))
        end
    

    method getFile : 'return. string -> 'return = fun ((filePath : string)) ->
        begin
        (Obj.magic ((Obj.magic (java_call_static "AbFile.createAbFileFromRawPath" (Obj.repr (filePath))))))
        end
    

    method getInstance : 'any1 'return. 'any1 * string -> 'return = fun (file, (childFilePath : string)) ->
        let file = Obj.repr file in
        begin
        (Obj.magic ((Obj.magic (java_call_static "AbFile.createAbFileWithChild" (Obj.repr ((Obj.magic file), childFilePath))))))
        end [@@warning "-20"]

    initializer
      begin
        ();
        context <- Obj.repr (context_arg)
      end
    method jvmBinaryClassName () = "org.allbinary.logic.io.file.FileFactory"
  end [@@warning "-20"]
let () = java_register_constructor "FileFactory" (fun arguments -> Obj.repr (new fileFactory (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_sINGLETON ()))))
        end
let () = java_register_static "FileFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = sINGLETON_cell := lazy (Obj.repr ((new fileFactory (((Obj.magic (Allbinary_java_null.java_non_null "ResourceUtil.getInstance" (java_call_static "ResourceUtil.getInstance" (Obj.repr ()))))#getContext ())))))


