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
(* package org.allbinary.data *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.logic.string.StringMaker *)
(* import org.allbinary.logic.string.StringUtil *)
(* import org.allbinary.logic.string.StringValidationUtil *)
(* import org.allbinary.logic.string.tokens.Tokenizer *)
(* import org.allbinary.string.CommonSeps *)
(* import org.allbinary.util.BasicArrayList *)
(* import org.allbinary.util.BasicArrayListD *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "CamelCaseUtil.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "CamelCaseUtil.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class camelCaseUtil () =
  object
    val mutable commonSeps : CommonSeps.commonSeps = (Obj.magic 0)
    method commonSeps = commonSeps
    method set_commonSeps value' = commonSeps <- value'
    

    method getAsCamelCase : 'any2. string * 'any2 -> string = fun ((string : string), stringBuilder) ->
        let stringBuilder = Obj.repr stringBuilder in
        begin
        let stringValidationUtil : StringValidationUtil.stringValidationUtil ref = ref (((StringValidationUtil.getInstance ()) :> StringValidationUtil.stringValidationUtil)) in ();
        ignore ((Obj.magic stringBuilder)#delete (0, ((Obj.magic stringBuilder)#length ())));
        let list : BasicArrayList.basicArrayList ref = ref (((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList)) in ();
        let tokenizer : Tokenizer.tokenizer ref = ref (((new Tokenizer.tokenizer (commonSeps#uNDERSCORE)) :> Tokenizer.tokenizer)) in ();
        ignore ((!tokenizer)#getTokensFromString (string, !list));
        let size : int ref = ref (((!list)#size ())) in ();
        let word : string ref = ref ("") in ();
        for i = 0 to !size - 1 do
            word := (Obj.magic ((!list)#get (i)));
            word := (if ((!stringValidationUtil)#isEmpty (!word)) then !word else (java_string_of (Obj.repr (((new StringMaker.stringMaker ())#appendchar ((Char.uppercase_ascii ((String.get (!word) (0))))))#append ((String.lowercase_ascii (String.sub (!word) (1) (String.length (!word) - (1)))))))));
            ignore ((Obj.magic stringBuilder)#append (!word))
        done;
        (java_string_of (Obj.repr (Obj.magic stringBuilder)))
        end [@@warning "-20"]

    initializer
      begin
        commonSeps <- ((CommonSeps.getInstance ()) :> CommonSeps.commonSeps);
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.data.CamelCaseUtil"
  end
let () = java_register_constructor "CamelCaseUtil" (fun arguments -> Obj.repr (new camelCaseUtil (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "CamelCaseUtil.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new camelCaseUtil ())))


