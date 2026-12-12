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
(* package org.allbinary.logic.io.file.visitor *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.logic.io.file.AbFile *)
(* import org.allbinary.util.BasicArrayList *)

class includeFileExtensionsBooleanFileVisitor ((filterStringBasicArrayList_arg : BasicArrayList.basicArrayList)) =
  object (self)
    inherit BooleanFileVisitor.booleanFileVisitor (filterStringBasicArrayList_arg) as super
    
    

    method visit_j1 : 'any1. 'any1 -> bool = fun (file) ->
        let file = Obj.repr file in
        try
        begin
        if (((self#getFilterStringBasicArrayList ())#size ()) = 0) then begin
            raise (Java_return (Obj.repr (false)))
        end;
        (super#visit_j1_AbFile ((Obj.magic file)))
        end
        with Java_return value -> Obj.obj value [@@warning "-7-20"]

    method visit_j1_AbFile : 'any1. 'any1 -> bool = fun (file) ->
        let file = Obj.repr file in
        try
        begin
        if (((self#getFilterStringBasicArrayList ())#size ()) = 0) then begin
            raise (Java_return (Obj.repr (false)))
        end;
        (super#visit_j1_AbFile ((Obj.magic file)))
        end
        with Java_return value -> Obj.obj value [@@warning "-7-20"]
    

    method visit : 'any1. 'any1 * string -> bool = fun (file, (fileNameString : string)) ->
        let file = Obj.repr file in
        try
        begin
        let fileNameAndExtension : string ref = ref (((Obj.magic file)#getPath ())) in ();
        if ((String.length (!fileNameAndExtension)) > (String.length fileNameString)) then begin
            let startIndex : int ref = ref (((String.length (!fileNameAndExtension)) - (String.length fileNameString))) in ();
            let fileName : string ref = ref ((String.sub (!fileNameAndExtension) (!startIndex) (String.length (!fileNameAndExtension) - (!startIndex)))) in ();
            if ((String.compare (!fileName) (fileNameString)) == 0) then begin
                raise (Java_return (Obj.repr (true)))
            end
        end;
        false
        end
        with Java_return value -> Obj.obj value [@@warning "-7-20"]

    method visit_j2 : 'any1. 'any1 * string -> bool = fun (file, (fileNameString : string)) ->
        let file = Obj.repr file in
        try
        begin
        let fileNameAndExtension : string ref = ref (((Obj.magic file)#getPath ())) in ();
        if ((String.length (!fileNameAndExtension)) > (String.length fileNameString)) then begin
            let startIndex : int ref = ref (((String.length (!fileNameAndExtension)) - (String.length fileNameString))) in ();
            let fileName : string ref = ref ((String.sub (!fileNameAndExtension) (!startIndex) (String.length (!fileNameAndExtension) - (!startIndex)))) in ();
            if ((String.compare (!fileName) (fileNameString)) == 0) then begin
                raise (Java_return (Obj.repr (true)))
            end
        end;
        false
        end
        with Java_return value -> Obj.obj value [@@warning "-7-20"]

    initializer
      begin
        ();
        (* super(...) is the inherit clause *) ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.io.file.visitor.IncludeFileExtensionsBooleanFileVisitor"
  end
let () = java_register_constructor "IncludeFileExtensionsBooleanFileVisitor" (fun arguments -> Obj.repr (new includeFileExtensionsBooleanFileVisitor (Obj.obj arguments)))


