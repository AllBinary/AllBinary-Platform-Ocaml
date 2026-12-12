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
(* import org.allbinary.logic.communication.log.PreLogUtil *)
(* import org.allbinary.logic.io.file.AbFile *)
(* import org.allbinary.logic.util.visitor.VisitorInterface *)
(* import org.allbinary.string.CommonStrings *)
(* import org.allbinary.util.BasicArrayList *)

class booleanFileVisitor ((filterStringBasicArrayList_arg : BasicArrayList.basicArrayList)) =
  object (self)
    val mutable commonStrings : CommonStrings.commonStrings = (Obj.magic 0)
    method commonStrings = commonStrings
    method set_commonStrings value' = commonStrings <- value'
    val mutable filterStringBasicArrayList : BasicArrayList.basicArrayList = (Obj.magic 0)
    method filterStringBasicArrayList = filterStringBasicArrayList
    method set_filterStringBasicArrayList value' = filterStringBasicArrayList <- value'
    
    

    method visit : 'any1. 'any1 -> Obj.t = fun (anyType) ->
        let anyType = Obj.repr anyType in
        begin
        (Obj.repr ((Obj.magic (self#visit_j1_AbFile ((Obj.magic anyType))))))
        end

    method visit_j1 : 'any1. 'any1 -> Obj.t = fun (anyType) ->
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
        let list : BasicArrayList.basicArrayList ref = ref (((self#getFilterStringBasicArrayList ()) :> BasicArrayList.basicArrayList)) in ();
        let size : int ref = ref (((!list)#size ())) in ();
        let nextFileFilterString : string ref = ref ("") in ();
        for index = 0 to !size - 1 do
            nextFileFilterString := (Obj.magic ((!list)#get (index)));
            if (self#visit_j2 ((Obj.magic file), !nextFileFilterString)) then begin
                raise (Java_return (Obj.repr (true)))
            end
        done;
        false
        end
        with Java_return value -> Obj.obj value [@@warning "-20"]
    

    method getFilterStringBasicArrayList : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic (filterStringBasicArrayList))
        end
    

    method setFilterStringBasicArrayList : 'any1. 'any1 -> unit = fun (filterStringBasicArrayList_arg) ->
        let filterStringBasicArrayList_arg = Obj.repr filterStringBasicArrayList_arg in
        begin
        filterStringBasicArrayList <- (Obj.magic filterStringBasicArrayList_arg)
        end [@@warning "-20"]
    

    method visit_j2 : 'any1. 'any1 * string -> bool = fun (_file, (_fileNameString : string)) ->
        begin
        false
        end [@@warning "-20"]

    initializer
      begin
        commonStrings <- ((CommonStrings.getInstance ()) :> CommonStrings.commonStrings);
        ();
        (self#setFilterStringBasicArrayList (filterStringBasicArrayList_arg));
        ignore (Obj.magic (java_call_static "PreLogUtil.put" (Obj.repr (("Filter BasicArrayList: " ^ (java_string_of (Obj.repr (self#getFilterStringBasicArrayList ())))), (Obj.magic self), commonStrings#cONSTRUCTOR))))
      end
    method jvmBinaryClassName () = "org.allbinary.logic.io.file.visitor.BooleanFileVisitor"
  end
let () = java_register_constructor "BooleanFileVisitor" (fun arguments -> Obj.repr (new booleanFileVisitor (Obj.obj arguments)))


