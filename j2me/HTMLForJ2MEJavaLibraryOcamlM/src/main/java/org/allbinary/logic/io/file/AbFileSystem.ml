(*
 
  AllBinary Open License Version 1 
  Copyright (c) 2026 AllBinary 
   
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
(* import java.io.InputStream *)
(* import org.allbinary.logic.NullUtil *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.string.StringUtil *)
(* import org.allbinary.string.CommonStrings *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "AbFileSystem.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "AbFileSystem.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class abFileSystem () =
  object (self)
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable commonStrings : CommonStrings.commonStrings = (Obj.magic 0)
    method commonStrings = commonStrings
    method set_commonStrings value' = commonStrings <- value'
    

    method isDirectoryOrFile ((_path : string)) : bool =
        begin
        false
        end
    

    method isDirectory ((_path : string)) : bool =
        begin
        false
        end
    

    method getFilesAsStringArrayForPath ((_currentDirPath : string)) : string array =
        begin
        ((StringUtil.getInstance ())#getArrayInstance ())
        end
    

    method readAsString_j1 ((fileName : string)) : string =
        begin
        let bytes : int array ref = ref ((Array.make (1000000) 0)) in ();
        (self#readAsString_j2 (fileName, !bytes))
        end
    

    method readAsString ((_fileName : string), (_bytes : int array)) : string =
        begin
        (StringUtil.getInstance ())#eMPTY_STRING
        end

    method readAsString_j2 ((_fileName : string), (_bytes : int array)) : string =
        begin
        (StringUtil.getInstance ())#eMPTY_STRING
        end
    

    method close : 'any1. 'any1 -> bool = fun (closeable) ->
        let closeable = Obj.repr closeable in
        begin
        (try
            if ((Obj.repr (closeable)) != (Obj.repr ((Obj.magic 0)))) then begin
                let inputStream : Obj.t ref = ref ((Obj.repr ((Obj.magic closeable)))) in ();
                ignore ((Obj.magic (!inputStream))#close ())
            end;
            true
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            ignore ((Obj.magic logUtil)#put (commonStrings#eXCEPTION, (Obj.magic self), commonStrings#cLOSE, e));
            false
        end)
        end

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        commonStrings <- ((CommonStrings.getInstance ()) :> CommonStrings.commonStrings);
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.io.file.AbFileSystem"
  end [@@warning "-20"]
let () = java_register_constructor "AbFileSystem" (fun arguments -> Obj.repr (new abFileSystem (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "AbFileSystem.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new abFileSystem ())))


