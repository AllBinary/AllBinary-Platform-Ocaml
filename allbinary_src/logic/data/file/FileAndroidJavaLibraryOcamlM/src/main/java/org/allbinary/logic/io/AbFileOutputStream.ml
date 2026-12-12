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
(* package org.allbinary.logic.io *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.io.FileNotFoundException *)
(* import java.io.FileOutputStream *)
(* import java.io.IOException *)
(* import java.io.OutputStream *)
(* import java.nio.channels.FileChannel *)
(* import org.allbinary.logic.io.file.AbFile *)
(* import org.allbinary.logic.io.file.AbFileNativeUtil *)

class abFileOutputStream ((fileOutputStream_arg : java_file_output_stream)) =
  object
    inherit java_output_stream ()
    val mutable fileOutputStream : java_file_output_stream = (Obj.magic 0)
    method fileOutputStream = fileOutputStream
    method set_fileOutputStream value' = fileOutputStream <- value'
    
    

    method close () : unit =
        begin
        ignore (fileOutputStream#close ())
        end [@@warning "-7"]
    

    method getChannel : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((fileOutputStream#getChannel ())))
        end [@@warning "-7"]
    

    method write_j1_byteArr ((buffer : int array)) : unit =
        begin
        ignore (fileOutputStream#write (buffer))
        end [@@warning "-7"]
    

    method write_j3 ((buffer : int array), (offset : int), (count : int)) : unit =
        begin
        ignore (fileOutputStream#write (buffer, offset, count))
        end [@@warning "-7"]
    

    method write ((b : int)) : unit =
        begin
        ignore (fileOutputStream#write (b))
        end [@@warning "-7"]

    method write_j1_int ((b : int)) : unit =
        begin
        ignore (fileOutputStream#write (b))
        end [@@warning "-7"]

    initializer
      begin
        ();
        fileOutputStream <- fileOutputStream_arg
      end
    method jvmBinaryClassName () = "org.allbinary.logic.io.AbFileOutputStream"
  end
let () = java_register_constructor "AbFileOutputStream" (fun arguments -> Obj.repr (new abFileOutputStream (Obj.obj arguments)))

let createFromAbFile : 'any1 'return. 'any1 -> 'return = fun (file) ->
        let file = Obj.repr file in
        begin
        (Obj.magic ((new abFileOutputStream ((new java_file_output_stream (Obj.repr ((AbFileNativeUtil.get ((Obj.magic file))))))))))
        end [@@warning "-20"]

and createFromAbFileAppend : 'any1 'return. 'any1 * bool -> 'return = fun (file, (_append : bool)) ->
        let file = Obj.repr file in
        begin
        (Obj.magic ((new abFileOutputStream ((new java_file_output_stream (Obj.repr (((Obj.magic file)#getPath ()))))))))
        end [@@warning "-20"]

and createFromFilePath : 'return. string -> 'return = fun ((name : string)) ->
        begin
        (Obj.magic ((new abFileOutputStream ((new java_file_output_stream (Obj.repr (name)))))))
        end

and createFromFilePathAppend : 'return. string * bool -> 'return = fun ((name : string), (_append : bool)) ->
        begin
        (Obj.magic ((new abFileOutputStream ((new java_file_output_stream (Obj.repr (name)))))))
        end
let () = java_register_static "AbFileOutputStream.createFromAbFile" (fun arguments -> Obj.repr (createFromAbFile (Obj.obj arguments)))
let () = java_register_static "AbFileOutputStream.createFromAbFileAppend" (fun arguments -> Obj.repr (createFromAbFileAppend (Obj.obj arguments)))
let () = java_register_static "AbFileOutputStream.createFromFilePath" (fun arguments -> Obj.repr (createFromFilePath (Obj.obj arguments)))
let () = java_register_static "AbFileOutputStream.createFromFilePathAppend" (fun arguments -> Obj.repr (createFromFilePathAppend (Obj.obj arguments)))


