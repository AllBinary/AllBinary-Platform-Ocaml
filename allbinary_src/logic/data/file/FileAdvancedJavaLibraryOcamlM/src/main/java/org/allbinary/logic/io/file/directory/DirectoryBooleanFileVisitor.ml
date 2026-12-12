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
(* import org.allbinary.logic.util.visitor.VisitorInterface *)

class directoryBooleanFileVisitor () =
  object (self)
    
    

    method visit : 'any1. 'any1 -> Obj.t = fun (anyType) ->
        let anyType = Obj.repr anyType in
        begin
        (Obj.repr ((Obj.magic (self#visit_j1_AbFile ((Obj.magic anyType))))))
        end

    method visit_j1_Object : 'any1. 'any1 -> Obj.t = fun (anyType) ->
        let anyType = Obj.repr anyType in
        begin
        (Obj.repr ((Obj.magic (self#visit_j1_AbFile ((Obj.magic anyType))))))
        end
    

    method visit_j1_AbFile : 'any1. 'any1 -> bool = fun (file) ->
        let file = Obj.repr file in
        try
        begin
        if ((Obj.magic file)#isDirectory ()) then begin
            raise (Java_return (Obj.repr (true)))
        end;
        false
        end
        with Java_return value -> Obj.obj value [@@warning "-20"]

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.io.file.directory.DirectoryBooleanFileVisitor"
  end
let () = java_register_constructor "DirectoryBooleanFileVisitor" (fun arguments -> Obj.repr (new directoryBooleanFileVisitor (Obj.obj arguments)))


