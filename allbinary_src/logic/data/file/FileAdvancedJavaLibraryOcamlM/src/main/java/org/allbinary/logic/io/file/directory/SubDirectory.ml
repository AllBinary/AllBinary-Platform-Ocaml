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
(* import org.allbinary.logic.io.file.AbFile *)
(* import org.allbinary.logic.string.StringMaker *)
(* import org.allbinary.string.CommonSeps *)
(* import org.allbinary.util.BasicArrayList *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "SubDirectory.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "SubDirectory.set_instance" (fun value' -> set_instance value'; Obj.repr ())

let toString : 'any1. 'any1 -> string = fun (files) ->
        let files = Obj.repr files in
        begin
        let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
        let nEW_LINE : string ref = ref ((CommonSeps.getInstance ())#nEW_LINE) in ();
        let size : int ref = ref (((Obj.magic files)#size ())) in ();
        for index = 0 to !size - 1 do
            let file : Obj.t ref = ref ((Obj.repr (Obj.magic ((Obj.magic files)#get (index))))) in ();
            ignore ((!stringBuffer)#append (((Obj.magic (!file))#getPath ())));
            ignore ((!stringBuffer)#append (!nEW_LINE))
        done;
        (java_string_of (Obj.repr (!stringBuffer)))
        end [@@warning "-20"]

let () = java_register_static "SubDirectory.toString" (fun arguments -> Obj.repr (toString (Obj.obj arguments)))
class subDirectory () =
  object
    val mutable directory : Directory.directory = (Obj.magic 0)
    method directory = directory
    method set_directory value' = directory <- value'
    
    

    method search : 'any1 'any2 'return. 'any1 * 'any2 -> 'return = fun (fileFilter, file) ->
        let fileFilter = Obj.repr fileFilter in
        let file = Obj.repr file in
        begin
        (Obj.magic ((directory#search_j3_FileFilter_AbFile_boolean ((Obj.magic fileFilter), (Obj.magic file), true))))
        end [@@warning "-20"]

    method search_j2 : 'any1 'any2 'return. 'any1 * 'any2 -> 'return = fun (fileFilter, file) ->
        let fileFilter = Obj.repr fileFilter in
        let file = Obj.repr file in
        begin
        (Obj.magic ((directory#search_j3_FileFilter_AbFile_boolean ((Obj.magic fileFilter), (Obj.magic file), true))))
        end [@@warning "-20"]

    method search_j2_FileFilter_AbFile : 'any1 'any2 'return. 'any1 * 'any2 -> 'return = fun (fileFilter, file) ->
        let fileFilter = Obj.repr fileFilter in
        let file = Obj.repr file in
        begin
        (Obj.magic ((directory#search_j3_FileFilter_AbFile_boolean ((Obj.magic fileFilter), (Obj.magic file), true))))
        end [@@warning "-20"]
    

    method search_j1 : 'any1 'return. 'any1 -> 'return = fun (file) ->
        let file = Obj.repr file in
        begin
        (Obj.magic ((directory#search_j2_AbFile_boolean ((Obj.magic file), true))))
        end [@@warning "-20"]
    

    method search_j2_String_AbFile : 'any2 'return. string * 'any2 -> 'return = fun ((searchValue : string), file) ->
        let file = Obj.repr file in
        begin
        (Obj.magic ((directory#search_j3_String_AbFile_boolean (searchValue, (Obj.magic file), true))))
        end [@@warning "-20"]
    

    method search_j2_int_AbFile : 'any2 'return. int * 'any2 -> 'return = fun ((level : int), file) ->
        let file = Obj.repr file in
        begin
        (Obj.magic ((directory#search_j3_int_AbFile_boolean (level, (Obj.magic file), true))))
        end [@@warning "-20"]

    initializer
      begin
        directory <- ((Directory.getInstance ()) :> Directory.directory);
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.io.file.directory.SubDirectory"
  end
let () = java_register_constructor "SubDirectory" (fun arguments -> Obj.repr (new subDirectory (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "SubDirectory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new subDirectory ())))


