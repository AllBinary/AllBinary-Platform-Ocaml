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
(* import org.allbinary.logic.io.file.AbFile *)
(* import org.allbinary.logic.io.file.visitor.IncludeFileExtensionsBooleanFileVisitor *)
(* import org.allbinary.util.BasicArrayList *)

let jskip_directoryOrIncludeFileExtensionBooleanFileVisitor : bool ref = ref false
class directoryOrIncludeFileExtensionBooleanFileVisitor ((filterStringBasicArrayList_arg : BasicArrayList.basicArrayList)) =
  object
    inherit IncludeFileExtensionsBooleanFileVisitor.includeFileExtensionsBooleanFileVisitor (filterStringBasicArrayList_arg) as super
    val mutable includesString : string = ""
    method includesString = includesString
    method set_includesString value' = includesString <- value'
    
    
    

    method visit_j1 : 'any1. 'any1 -> bool = fun (file) ->
        let file = Obj.repr file in
        try
        begin
        if ((Obj.magic file)#isDirectory ()) then begin
            raise (Java_return (Obj.repr (true)))
        end;
        if (((Obj.repr (includesString)) == (Obj.repr ((Obj.magic 0)))) || ((java_string_index_of ((Obj.magic file)#getAbsolutePath ()) (Obj.repr (includesString))) >= 0)) then begin
            raise (Java_return (Obj.repr ((super#visit_j1_AbFile ((Obj.magic file))))))
        end else begin
            raise (Java_return (Obj.repr (false)))
        end
        end
        with Java_return value -> Obj.obj value [@@warning "-7-20"]

    method visit_j1_AbFile : 'any1. 'any1 -> bool = fun (file) ->
        let file = Obj.repr file in
        try
        begin
        if ((Obj.magic file)#isDirectory ()) then begin
            raise (Java_return (Obj.repr (true)))
        end;
        if (((Obj.repr (includesString)) == (Obj.repr ((Obj.magic 0)))) || ((java_string_index_of ((Obj.magic file)#getAbsolutePath ()) (Obj.repr (includesString))) >= 0)) then begin
            raise (Java_return (Obj.repr ((super#visit_j1_AbFile ((Obj.magic file))))))
        end else begin
            raise (Java_return (Obj.repr (false)))
        end
        end
        with Java_return value -> Obj.obj value [@@warning "-7-20"]

    initializer
      begin
        let jskip = !jskip_directoryOrIncludeFileExtensionBooleanFileVisitor in jskip_directoryOrIncludeFileExtensionBooleanFileVisitor := false;
        ();
        if not jskip then begin ();
        (* super(...) is the inherit clause *) ();
        includesString <- (Obj.magic 0)
        end
      end
    method jvmBinaryClassName () = "org.allbinary.logic.io.file.directory.DirectoryOrIncludeFileExtensionBooleanFileVisitor"
  end
(* Java overloaded constructors: an OCaml class has one constructor *)
let jinit_directoryOrIncludeFileExtensionBooleanFileVisitor_2 (jself : Obj.t) ((filterStringBasicArrayList_arg : BasicArrayList.basicArrayList), (includesString_arg : string)) : unit =
  let self : directoryOrIncludeFileExtensionBooleanFileVisitor = Obj.magic jself in
        (* super(...) is the inherit clause *) ();
        self#set_includesString (includesString_arg);
  ignore self [@@warning "-26-27-32"]
let () = java_register_constructor "DirectoryOrIncludeFileExtensionBooleanFileVisitor" (fun arguments -> Obj.repr (new directoryOrIncludeFileExtensionBooleanFileVisitor (Obj.obj arguments)))
let new_directoryOrIncludeFileExtensionBooleanFileVisitor_2 ((filterStringBasicArrayList_arg : BasicArrayList.basicArrayList), (includesString_arg : string)) =
  jskip_directoryOrIncludeFileExtensionBooleanFileVisitor := true;
  let self = new directoryOrIncludeFileExtensionBooleanFileVisitor ((Obj.magic filterStringBasicArrayList_arg)) in
        (* super(...) is the inherit clause *) ();
        self#set_includesString (includesString_arg);
  self [@@warning "-26-27"]
let () = java_register_constructor "DirectoryOrIncludeFileExtensionBooleanFileVisitor:2" (fun arguments -> Obj.repr (new_directoryOrIncludeFileExtensionBooleanFileVisitor_2 (Obj.obj arguments)))


