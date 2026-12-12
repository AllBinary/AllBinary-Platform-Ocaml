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
(* import org.allbinary.logic.io.file.AbFile *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "DataOutputStreamFactory.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "DataOutputStreamFactory.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class dataOutputStreamFactory () =
  object
    

    method getInstanceForAbFile : 'any1 'return. 'any1 -> 'return = fun (file) ->
        let file = Obj.repr file in
        begin
        let idFileOutputStream : Obj.t ref = ref ((Obj.repr (Obj.magic (java_call_static "AbFileOutputStream.createFromAbFile" (Obj.repr ((Obj.magic file))))))) in ();
        let idOutData : AbDataOutputStream.abDataOutputStream ref = ref (((new AbDataOutputStream.abDataOutputStream ((Obj.magic !idFileOutputStream))) :> AbDataOutputStream.abDataOutputStream)) in ();
        (Obj.magic (!idOutData))
        end [@@warning "-20"]
    

    method getInstance : 'return. string * string -> 'return = fun ((filePath : string), (fileName : string)) ->
        begin
        let fileStreamFactory : Obj.t ref = ref ((Obj.repr (Obj.magic (java_call_static "FileStreamFactory.getInstance" (Obj.repr ()))))) in ();
        let fileOutputStream : Obj.t ref = ref ((Obj.repr ((Obj.magic (!fileStreamFactory))#getFileOutputStreamInstance (filePath, fileName)))) in ();
        let idOutData : AbDataOutputStream.abDataOutputStream ref = ref (((new AbDataOutputStream.abDataOutputStream ((Obj.magic !fileOutputStream))) :> AbDataOutputStream.abDataOutputStream)) in ();
        (Obj.magic (!idOutData))
        end

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.io.DataOutputStreamFactory"
  end
let () = java_register_constructor "DataOutputStreamFactory" (fun arguments -> Obj.repr (new dataOutputStreamFactory (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "DataOutputStreamFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new dataOutputStreamFactory ())))


