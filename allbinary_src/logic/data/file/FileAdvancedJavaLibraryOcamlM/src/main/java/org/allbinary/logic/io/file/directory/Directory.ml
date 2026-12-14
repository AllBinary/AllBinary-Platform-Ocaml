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
(* package org.allbinary.logic.io.file.directory *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.io.FileFilter *)
(* import org.allbinary.logic.communication.log.PreLogUtil *)
(* import org.allbinary.logic.io.file.AbFile *)
(* import org.allbinary.logic.io.file.FileFactory *)
(* import org.allbinary.logic.io.file.FileWrapperUtil *)
(* import org.allbinary.logic.io.path.AbPath *)
(* import org.allbinary.util.BasicArrayList *)
(* import org.allbinary.util.BasicArrayListD *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "Directory.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "Directory.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class directory () =
  object (self)
    
    

    method create_j1_AbPath : 'any1. 'any1 -> bool = fun (directoryAbPath) ->
        let directoryAbPath = Obj.repr directoryAbPath in
        begin
        (self#create_j1_String (((Obj.magic directoryAbPath)#toFileSystemString ())))
        end [@@warning "-20"]
    

    method remove_j1_AbPath : 'any1. 'any1 -> unit = fun (existingDirectoryAbPath) ->
        let existingDirectoryAbPath = Obj.repr existingDirectoryAbPath in
        begin
        (self#remove_j1_String (((Obj.magic existingDirectoryAbPath)#toFileSystemString ())))
        end [@@warning "-20"]
    

    method create ((directory : string)) : bool =
        try
        begin
        (try
            let directoryFile : Obj.t ref = ref ((Obj.repr ((Obj.magic (Allbinary_java_null.java_non_null "FileFactory.getInstance" (java_call_static "FileFactory.getInstance" (Obj.repr ()))))#getInstance (directory)))) in ();
            if (not ((Obj.magic (!directoryFile))#isDirectory ())) then begin
                ignore (Obj.magic (java_call_static "PreLogUtil.put" (Obj.repr (("Creating Directories: " ^ directory), (Obj.magic self), "create"))));
                if (not ((Obj.magic (!directoryFile))#mkdirs ())) then begin
                    raise (Java_return (Obj.repr (false)))
                end
            end;
            true
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            ignore (Obj.magic (java_call_static "PreLogUtil.putOE" (Obj.repr (("Error Creating Directories: " ^ directory), (Obj.magic self), "create", e))));
            false
        end)
        end
        with Java_return value -> Obj.obj value

    method create_j1_String ((directory : string)) : bool =
        try
        begin
        (try
            let directoryFile : Obj.t ref = ref ((Obj.repr ((Obj.magic (Allbinary_java_null.java_non_null "FileFactory.getInstance" (java_call_static "FileFactory.getInstance" (Obj.repr ()))))#getInstance (directory)))) in ();
            if (not ((Obj.magic (!directoryFile))#isDirectory ())) then begin
                ignore (Obj.magic (java_call_static "PreLogUtil.put" (Obj.repr (("Creating Directories: " ^ directory), (Obj.magic self), "create"))));
                if (not ((Obj.magic (!directoryFile))#mkdirs ())) then begin
                    raise (Java_return (Obj.repr (false)))
                end
            end;
            true
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            ignore (Obj.magic (java_call_static "PreLogUtil.putOE" (Obj.repr (("Error Creating Directories: " ^ directory), (Obj.magic self), "create", e))));
            false
        end)
        end
        with Java_return value -> Obj.obj value
    

    method remove ((existingDirectory : string)) : unit =
        begin
        let existingDirectoryFile : Obj.t ref = ref ((Obj.repr ((Obj.magic (Allbinary_java_null.java_non_null "FileFactory.getInstance" (java_call_static "FileFactory.getInstance" (Obj.repr ()))))#getInstance (existingDirectory)))) in ();
        if ((Obj.magic (!existingDirectoryFile))#isDirectory ()) then begin
            if ((Array.length ((Obj.magic (!existingDirectoryFile))#list ())) > 0) then begin
                raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr ((("Did not remove category: " ^ existingDirectory) ^ " because files exist"))))
            end else if ((Obj.magic (!existingDirectoryFile))#delete ()) then begin
                ignore (Obj.magic (java_call_static "PreLogUtil.put" (Obj.repr (("Successfully Removed: " ^ existingDirectory), "Directory", "remove"))))
            end
        end else begin
            raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr (("Category Directory Is Missing:" ^ existingDirectory))))
        end
        end

    method remove_j1_String ((existingDirectory : string)) : unit =
        begin
        let existingDirectoryFile : Obj.t ref = ref ((Obj.repr ((Obj.magic (Allbinary_java_null.java_non_null "FileFactory.getInstance" (java_call_static "FileFactory.getInstance" (Obj.repr ()))))#getInstance (existingDirectory)))) in ();
        if ((Obj.magic (!existingDirectoryFile))#isDirectory ()) then begin
            if ((Array.length ((Obj.magic (!existingDirectoryFile))#list ())) > 0) then begin
                raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr ((("Did not remove category: " ^ existingDirectory) ^ " because files exist"))))
            end else if ((Obj.magic (!existingDirectoryFile))#delete ()) then begin
                ignore (Obj.magic (java_call_static "PreLogUtil.put" (Obj.repr (("Successfully Removed: " ^ existingDirectory), "Directory", "remove"))))
            end
        end else begin
            raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr (("Category Directory Is Missing:" ^ existingDirectory))))
        end
        end
    

    method search : 'any1 'any2 'return. 'any1 * 'any2 -> 'return = fun (fileFilter, file) ->
        let fileFilter = Obj.repr fileFilter in
        let file = Obj.repr file in
        begin
        (Obj.magic ((self#search_j3_FileFilter_AbFile_boolean ((Obj.magic fileFilter), (Obj.magic file), false))))
        end [@@warning "-20"]

    method search_j2 : 'any1 'any2 'return. 'any1 * 'any2 -> 'return = fun (fileFilter, file) ->
        let fileFilter = Obj.repr fileFilter in
        let file = Obj.repr file in
        begin
        (Obj.magic ((self#search_j3_FileFilter_AbFile_boolean ((Obj.magic fileFilter), (Obj.magic file), false))))
        end [@@warning "-20"]

    method search_j2_FileFilter_AbFile : 'any1 'any2 'return. 'any1 * 'any2 -> 'return = fun (fileFilter, file) ->
        let fileFilter = Obj.repr fileFilter in
        let file = Obj.repr file in
        begin
        (Obj.magic ((self#search_j3_FileFilter_AbFile_boolean ((Obj.magic fileFilter), (Obj.magic file), false))))
        end [@@warning "-20"]
    

    method search_j3 : 'any1 'any2 'return. 'any1 * 'any2 * bool -> 'return = fun (fileFilter, file, (isRecursiveSearch : bool)) ->
        let fileFilter = Obj.repr fileFilter in
        let file = Obj.repr file in
        try
        begin
        let fileList : BasicArrayList.basicArrayList ref = ref (((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList)) in ();
        let recursiveFileList : BasicArrayList.basicArrayList ref = ref (((Obj.magic 0) :> BasicArrayList.basicArrayList)) in ();
        if ((Obj.magic file)#isDirectory ()) then begin
            let fileArray : Obj.t array ref = ref (((Obj.magic file)#listFilesFileFilter ((Obj.magic fileFilter)))) in ();
            if ((Obj.repr (!fileArray)) == (Obj.repr ((Obj.magic 0)))) then begin
                raise (Java_return (Obj.repr (!fileList)))
            end;
            let files : Obj.t ref = ref ((Obj.repr (Obj.magic (java_call_static "FileWrapperUtil.wrapFiles" (Obj.repr (!fileArray)))))) in ();
            if ((Obj.repr ((Obj.magic !files))) == (Obj.repr ((Obj.magic 0)))) then begin
                raise (Java_return (Obj.repr (!fileList)))
            end;
            let size : int ref = ref ((Array.length (Obj.magic (!files)))) in ();
            for index = 0 to !size - 1 do
                ignore ((!fileList)#add ((Obj.magic !files).(index)));
                if isRecursiveSearch then begin
                    recursiveFileList := (self#search_j3_FileFilter_AbFile_boolean ((Obj.magic fileFilter), (Obj.magic !files).(index), isRecursiveSearch));
                    ignore ((!fileList)#addAllList (!recursiveFileList))
                end
            done
        end;
        (Obj.magic (!fileList))
        end
        with Java_return value -> Obj.obj value [@@warning "-20"]

    method search_j3_FileFilter_AbFile_boolean : 'any1 'any2 'return. 'any1 * 'any2 * bool -> 'return = fun (fileFilter, file, (isRecursiveSearch : bool)) ->
        let fileFilter = Obj.repr fileFilter in
        let file = Obj.repr file in
        try
        begin
        let fileList : BasicArrayList.basicArrayList ref = ref (((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList)) in ();
        let recursiveFileList : BasicArrayList.basicArrayList ref = ref (((Obj.magic 0) :> BasicArrayList.basicArrayList)) in ();
        if ((Obj.magic file)#isDirectory ()) then begin
            let fileArray : Obj.t array ref = ref (((Obj.magic file)#listFilesFileFilter ((Obj.magic fileFilter)))) in ();
            if ((Obj.repr (!fileArray)) == (Obj.repr ((Obj.magic 0)))) then begin
                raise (Java_return (Obj.repr (!fileList)))
            end;
            let files : Obj.t ref = ref ((Obj.repr (Obj.magic (java_call_static "FileWrapperUtil.wrapFiles" (Obj.repr (!fileArray)))))) in ();
            if ((Obj.repr ((Obj.magic !files))) == (Obj.repr ((Obj.magic 0)))) then begin
                raise (Java_return (Obj.repr (!fileList)))
            end;
            let size : int ref = ref ((Array.length (Obj.magic (!files)))) in ();
            for index = 0 to !size - 1 do
                ignore ((!fileList)#add ((Obj.magic !files).(index)));
                if isRecursiveSearch then begin
                    recursiveFileList := (self#search_j3_FileFilter_AbFile_boolean ((Obj.magic fileFilter), (Obj.magic !files).(index), isRecursiveSearch));
                    ignore ((!fileList)#addAllList (!recursiveFileList))
                end
            done
        end;
        (Obj.magic (!fileList))
        end
        with Java_return value -> Obj.obj value [@@warning "-20"]
    

    method search_j1 : 'any1 'return. 'any1 -> 'return = fun (file) ->
        let file = Obj.repr file in
        begin
        (Obj.magic ((self#search_j2_AbFile_boolean ((Obj.magic file), false))))
        end [@@warning "-20"]
    

    method search_j2_AbFile_boolean : 'any1 'return. 'any1 * bool -> 'return = fun (file, (isRecursiveSearch : bool)) ->
        let file = Obj.repr file in
        try
        begin
        let fileList : BasicArrayList.basicArrayList ref = ref (((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList)) in ();
        let recursiveFileList : BasicArrayList.basicArrayList ref = ref (((Obj.magic 0) :> BasicArrayList.basicArrayList)) in ();
        if ((Obj.magic file)#isDirectory ()) then begin
            let fileArray : Obj.t array ref = ref (((Obj.magic file)#listFiles ())) in ();
            if ((Obj.repr (!fileArray)) == (Obj.repr ((Obj.magic 0)))) then begin
                raise (Java_return (Obj.repr (!fileList)))
            end;
            let files : Obj.t ref = ref ((Obj.repr (Obj.magic (java_call_static "FileWrapperUtil.wrapFiles" (Obj.repr (!fileArray)))))) in ();
            if ((Obj.repr ((Obj.magic !files))) == (Obj.repr ((Obj.magic 0)))) then begin
                raise (Java_return (Obj.repr (!fileList)))
            end;
            for index = 0 to (Array.length (Obj.magic (!files))) - 1 do
                ignore ((!fileList)#add ((Obj.magic !files).(index)));
                if isRecursiveSearch then begin
                    recursiveFileList := (self#search_j2_AbFile_boolean ((Obj.magic !files).(index), isRecursiveSearch));
                    ignore ((!fileList)#addAllList (!recursiveFileList))
                end
            done
        end;
        (Obj.magic (!fileList))
        end
        with Java_return value -> Obj.obj value [@@warning "-20"]
    

    method search_j2_String_AbFile : 'any2 'return. string * 'any2 -> 'return = fun ((searchValue : string), file) ->
        let file = Obj.repr file in
        begin
        (Obj.magic ((self#search_j3_String_AbFile_boolean (searchValue, (Obj.magic file), false))))
        end [@@warning "-20"]
    

    method search_j3_String_AbFile_boolean : 'any2 'return. string * 'any2 * bool -> 'return = fun ((searchValue : string), file, (isRecursiveSearch : bool)) ->
        let file = Obj.repr file in
        try
        begin
        let fileList : BasicArrayList.basicArrayList ref = ref (((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList)) in ();
        let recursiveFileList : BasicArrayList.basicArrayList ref = ref (((Obj.magic 0) :> BasicArrayList.basicArrayList)) in ();
        if ((Obj.magic file)#isDirectory ()) then begin
            let fileArray : Obj.t array ref = ref (((Obj.magic file)#listFiles ())) in ();
            if ((Obj.repr (!fileArray)) == (Obj.repr ((Obj.magic 0)))) then begin
                raise (Java_return (Obj.repr (!fileList)))
            end;
            let files : Obj.t ref = ref ((Obj.repr (Obj.magic (java_call_static "FileWrapperUtil.wrapFiles" (Obj.repr (!fileArray)))))) in ();
            if ((Obj.repr ((Obj.magic !files))) == (Obj.repr ((Obj.magic 0)))) then begin
                raise (Java_return (Obj.repr (!fileList)))
            end;
            for index = 0 to (Array.length (Obj.magic (!files))) - 1 do
                if ((((Obj.magic !files).(index)#getPath ())#indexOf (searchValue)) >= 0) then begin
                    ignore ((!fileList)#add ((Obj.magic !files).(index)))
                end;
                if isRecursiveSearch then begin
                    recursiveFileList := (self#search_j3_String_AbFile_boolean (searchValue, (Obj.magic !files).(index), isRecursiveSearch));
                    ignore ((!fileList)#addAllList (!recursiveFileList))
                end
            done
        end;
        (Obj.magic (!fileList))
        end
        with Java_return value -> Obj.obj value [@@warning "-20"]
    

    method search_j2_int_AbFile : 'any2 'return. int * 'any2 -> 'return = fun ((level : int), file) ->
        let file = Obj.repr file in
        begin
        (Obj.magic ((self#search_j3_int_AbFile_boolean (level, (Obj.magic file), false))))
        end [@@warning "-20"]
    

    method search_j3_int_AbFile_boolean : 'any2 'return. int * 'any2 * bool -> 'return = fun ((level : int), file, (isRecursiveSearch : bool)) ->
        let file = Obj.repr file in
        try
        begin
        let fileList : BasicArrayList.basicArrayList ref = ref (((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList)) in ();
        let recursiveFileList : BasicArrayList.basicArrayList ref = ref (((Obj.magic 0) :> BasicArrayList.basicArrayList)) in ();
        if ((Obj.magic file)#isDirectory ()) then begin
            let fileArray : Obj.t array ref = ref (((Obj.magic file)#listFiles ())) in ();
            if ((Obj.repr (!fileArray)) == (Obj.repr ((Obj.magic 0)))) then begin
                raise (Java_return (Obj.repr (!fileList)))
            end;
            let files : Obj.t ref = ref ((Obj.repr (Obj.magic (java_call_static "FileWrapperUtil.wrapFiles" (Obj.repr (!fileArray)))))) in ();
            if ((Obj.repr ((Obj.magic !files))) == (Obj.repr ((Obj.magic 0)))) then begin
                raise (Java_return (Obj.repr (!fileList)))
            end;
            for index = 0 to (Array.length (Obj.magic (!files))) - 1 do
                ignore ((!fileList)#add ((Obj.magic !files).(index)));
                if (level <= 0) then begin
                    raise (Java_return (Obj.repr (!fileList)))
                end;
                recursiveFileList := (self#search_j3_int_AbFile_boolean ((level - 1), (Obj.magic !files).(index), isRecursiveSearch));
                ignore ((!fileList)#addAllList (!recursiveFileList))
            done
        end;
        (Obj.magic (!fileList))
        end
        with Java_return value -> Obj.obj value [@@warning "-20"]

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.io.file.directory.Directory"
  end
let () = java_register_constructor "Directory" (fun arguments -> Obj.repr (new directory (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "Directory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new directory ())))


