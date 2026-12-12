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
(* import java.nio.channels.FileChannel *)
(* import java.nio.channels.FileLock *)
(* import org.allbinary.util.BasicArrayList *)
(* import org.allbinary.util.BasicArrayListD *)
(* import org.allbinary.logic.StdUtil *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.io.AbFileOutputStream *)
(* import org.allbinary.logic.io.StreamUtil *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "FileLockUtil.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "FileLockUtil.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class fileLockUtil () =
  object (self)
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    
    

    method getAll : 'any1 'return. 'any1 * bool -> 'return = fun (vector, (isReturnOnFailure : bool)) ->
        let vector = Obj.repr vector in
        try
        begin
        let fileLockVector : BasicArrayList.basicArrayList ref = ref (((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList)) in ();
        let size : int ref = ref (((Obj.magic vector)#size ())) in ();
        for index = 0 to !size - 1 do
            let file : Obj.t ref = ref ((Obj.repr (Obj.magic ((Obj.magic vector)#get (index))))) in ();
            let fileLock : Obj.t ref = ref ((Obj.repr (self#getLock_j1_AbFile ((Obj.magic !file))))) in ();
            if ((Obj.repr ((Obj.magic !fileLock))) != (Obj.repr ((Obj.magic 0)))) then begin
                ignore ((Obj.magic logUtil)#putF (("File Lock Obtained: " ^ ((Obj.magic (!file))#getAbsolutePath ())), (Obj.magic self), "getAll"));
                ignore ((!fileLockVector)#add ((Obj.magic !fileLock)))
            end else if isReturnOnFailure then begin
                ignore ((Obj.magic logUtil)#putF (("Total Locks Obtained: " ^ java_string_of (Obj.repr (((!fileLockVector)#size ())))), (Obj.magic self), "getAll"));
                raise (Java_return (Obj.repr (!fileLockVector)))
            end
        done;
        ignore ((Obj.magic logUtil)#putF (("Total Locks Obtained: " ^ java_string_of (Obj.repr (((!fileLockVector)#size ())))), (Obj.magic self), "getAll"));
        (Obj.magic (!fileLockVector))
        end
        with Java_return value -> Obj.obj value [@@warning "-20"]
    

    method getAllPossible : 'any1 'return. 'any1 -> 'return = fun (vector) ->
        let vector = Obj.repr vector in
        begin
        (Obj.magic ((self#getAll ((Obj.magic vector), false))))
        end [@@warning "-20"]
    

    method getAllOrNone : 'any1 'return. 'any1 -> 'return = fun (vector) ->
        let vector = Obj.repr vector in
        try
        begin
        let fileLockVector : BasicArrayList.basicArrayList ref = ref (((self#getAll ((Obj.magic vector), true)) :> BasicArrayList.basicArrayList)) in ();
        if (((Obj.magic vector)#size ()) <> ((!fileLockVector)#size ())) then begin
            raise (Java_return (Obj.repr ((new BasicArrayListD.basicArrayListD ()))))
        end else begin
            raise (Java_return (Obj.repr (!fileLockVector)))
        end
        end
        with Java_return value -> Obj.obj value [@@warning "-20"]
    

    method getLock_j1_AbFile : 'any1 'return. 'any1 -> 'return = fun (file) ->
        let file = Obj.repr file in
        begin
        Fun.protect ~finally:(fun () -> 
            ()
        ) (fun () -> (try
            (Obj.magic ((self#getLock_j1_AbFileOutputStream ((Obj.magic (java_call_static "AbFileOutputStream.createFromAbFileAppend" (Obj.repr ((Obj.magic file), true))))))))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            ignore ((Obj.magic logUtil)#put ("Exception returns null", (Obj.magic self), "getLock", e));
            (Obj.magic ((Obj.magic 0)))
        end))
        end [@@warning "-20"]
    

    method getLock_j1_AbFileOutputStream : 'any1 'return. 'any1 -> 'return = fun (fileOutputStream) ->
        let fileOutputStream = Obj.repr fileOutputStream in
        begin
        Fun.protect ~finally:(fun () -> 
            ignore ((Obj.magic logUtil)#putF ("Finally - Closing FileOutputStream", (Obj.magic self), "getLock"));
            ignore ((StreamUtil.getInstance ())#close ((Obj.magic fileOutputStream)))
        ) (fun () -> (try
            let fileLock : Obj.t ref = ref ((Obj.repr (self#getLock (((Obj.magic fileOutputStream)#getChannel ()))))) in ();
            (Obj.magic ((Obj.magic !fileLock)))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            ignore ((Obj.magic logUtil)#put ("Exception returns null", (Obj.magic self), "getLock", e));
            (Obj.magic ((Obj.magic 0)))
        end))
        end [@@warning "-20"]
    

    method getLock : 'any1 'return. 'any1 -> 'return = fun (fileChannel) ->
        let fileChannel = Obj.repr fileChannel in
        begin
        Fun.protect ~finally:(fun () -> 
            ignore ((Obj.magic logUtil)#putF ("Finally - Closing FileChannel", (Obj.magic self), "getLock"));
            ignore ((Obj.magic fileChannel)#close ())
        ) (fun () -> (try
            let fileLock : Obj.t ref = ref ((Obj.repr ((Obj.magic fileChannel)#tryLock ()))) in ();
            (Obj.magic ((Obj.magic !fileLock)))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            ignore ((Obj.magic logUtil)#put ("Exception returns null", (Obj.magic self), "getLock", e));
            (Obj.magic ((Obj.magic 0)))
        end))
        end [@@warning "-20"]

    method getLock_j1_FileChannel : 'any1 'return. 'any1 -> 'return = fun (fileChannel) ->
        let fileChannel = Obj.repr fileChannel in
        begin
        Fun.protect ~finally:(fun () -> 
            ignore ((Obj.magic logUtil)#putF ("Finally - Closing FileChannel", (Obj.magic self), "getLock"));
            ignore ((Obj.magic fileChannel)#close ())
        ) (fun () -> (try
            let fileLock : Obj.t ref = ref ((Obj.repr ((Obj.magic fileChannel)#tryLock ()))) in ();
            (Obj.magic ((Obj.magic !fileLock)))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            ignore ((Obj.magic logUtil)#put ("Exception returns null", (Obj.magic self), "getLock", e));
            (Obj.magic ((Obj.magic 0)))
        end))
        end [@@warning "-20"]

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.io.file.FileLockUtil"
  end [@@warning "-20"]
let () = java_register_constructor "FileLockUtil" (fun arguments -> Obj.repr (new fileLockUtil (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "FileLockUtil.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new fileLockUtil ())))


