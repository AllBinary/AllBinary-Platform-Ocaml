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
(* package org.allbinary.logic.string *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import jsinterop.annotations.JsType *)
(* import jsinterop.annotations.JsMethod *)
(* import jsinterop.annotations.JsConstructor *)
(* import jsinterop.annotations.JsProperty *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "StringUtil.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "StringUtil.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class stringUtil () =
  object
    val mutable iNIT_STRING : string = ""
    method iNIT_STRING = iNIT_STRING
    method set_iNIT_STRING value' = iNIT_STRING <- value'
    val mutable nULL_STRING : string = ""
    method nULL_STRING = nULL_STRING
    method set_nULL_STRING value' = nULL_STRING <- value'
    val mutable eMPTY_STRING : string = ""
    method eMPTY_STRING = eMPTY_STRING
    method set_eMPTY_STRING value' = eMPTY_STRING <- value'
    val mutable oNE_EMPTY_STRING_ARRAY : string array = (Obj.magic 0)
    method oNE_EMPTY_STRING_ARRAY = oNE_EMPTY_STRING_ARRAY
    method set_oNE_EMPTY_STRING_ARRAY value' = oNE_EMPTY_STRING_ARRAY <- value'
    val mutable oNE_EMPTY_STRING_ARRAY_OF_ARRAYS : string array array = (Obj.magic 0)
    method oNE_EMPTY_STRING_ARRAY_OF_ARRAYS = oNE_EMPTY_STRING_ARRAY_OF_ARRAYS
    method set_oNE_EMPTY_STRING_ARRAY_OF_ARRAYS value' = oNE_EMPTY_STRING_ARRAY_OF_ARRAYS <- value'
    val mutable stringArray : string array = (Obj.magic 0)
    method stringArray = stringArray
    method set_stringArray value' = stringArray <- value'
    
    

    method getNonNull ((string : string)) : string =
        begin
        string
        end
    

    method getArrayInstance () : string array =
        begin
        stringArray
        end
    

    method count ((string : string), (aChar : char)) : int =
        begin
        let count : int ref = ref (0) in ();
        let size : int ref = ref ((String.length string)) in ();
        for index = 0 to !size - 1 do
            if ((String.get string (index)) == aChar) then begin
                count := !count + 1
            end
        done;
        !count
        end
    

    method toString : 'any1. 'any1 -> string = fun (anyType) ->
        let anyType = Obj.repr anyType in
        try
        begin
        if ((Obj.repr (anyType)) != (Obj.repr ((Obj.magic 0)))) then begin
            raise (Java_return (Obj.repr ((java_string_of (Obj.repr anyType)))))
        end else begin
            raise (Java_return (Obj.repr (nULL_STRING)))
        end
        end
        with Java_return value -> Obj.obj value

    initializer
      begin
        iNIT_STRING <- (java_string_of (Obj.repr ("")));
        nULL_STRING <- "null";
        eMPTY_STRING <- "";
        oNE_EMPTY_STRING_ARRAY <- [| eMPTY_STRING |];
        oNE_EMPTY_STRING_ARRAY_OF_ARRAYS <- (Array.make_matrix (0) (0) (Obj.magic 0));
        stringArray <- (Array.make (0) (Obj.magic 0));
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.string.StringUtil"
  end
let () = java_register_constructor "StringUtil" (fun arguments -> Obj.repr (new stringUtil (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "StringUtil.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new stringUtil ())))


