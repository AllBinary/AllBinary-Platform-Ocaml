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
(* import java.io.FileInputStream *)
(* import java.io.FileNotFoundException *)
(* import java.io.IOException *)
(* import java.io.InputStream *)
(* import java.nio.channels.FileChannel *)

class abFileInputStream ((fileInputStream_arg : java_file_input_stream)) =
  object
    inherit java_input_stream ()
    val mutable fileInputStream : java_file_input_stream = (Obj.magic 0)
    method fileInputStream = fileInputStream
    method set_fileInputStream value' = fileInputStream <- value'
    
    

    method mark ((readlimit : int)) : unit =
        begin
        ignore (fileInputStream#mark (readlimit))
        end [@@warning "-7"]
    

    method markSupported () : bool =
        begin
        (fileInputStream#markSupported ())
        end [@@warning "-7"]
    

    method reset () : unit =
        begin
        ignore (fileInputStream#reset ())
        end [@@warning "-7"]
    

    method available () : int =
        begin
        (fileInputStream#available ())
        end [@@warning "-7"]
    

    method close () : unit =
        begin
        ignore (fileInputStream#close ())
        end [@@warning "-7"]
    

    method getChannel : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((fileInputStream#getChannel ())))
        end [@@warning "-7"]
    

    method read () : int =
        begin
        (fileInputStream#read ())
        end [@@warning "-7"]

    method read_j0 () : int =
        begin
        (fileInputStream#read ())
        end [@@warning "-7"]
    

    method read_j1 ((b : int array)) : int =
        begin
        (fileInputStream#read (b))
        end [@@warning "-7"]
    

    method read_j3 ((buffer : int array), (offset : int), (count : int)) : int =
        begin
        (fileInputStream#read (buffer, offset, count))
        end [@@warning "-7"]
    

    method skip ((n : int)) : int =
        begin
        (fileInputStream#skip (n))
        end [@@warning "-7"]

    initializer
      begin
        ();
        fileInputStream <- fileInputStream_arg
      end
    method jvmBinaryClassName () = "org.allbinary.logic.io.AbFileInputStream"
  end
let () = java_register_constructor "AbFileInputStream" (fun arguments -> Obj.repr (new abFileInputStream (Obj.obj arguments)))


