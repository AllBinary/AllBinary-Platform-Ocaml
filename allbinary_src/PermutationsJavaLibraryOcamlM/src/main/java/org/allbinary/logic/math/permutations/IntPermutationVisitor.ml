(* Generated Code Do Not Modify *)
(* package org.allbinary.logic.math.permutations *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.logic.NullUtil *)
(* import org.allbinary.logic.string.StringMaker *)
(* import org.allbinary.logic.util.visitor.Visitor *)
(* import org.allbinary.string.CommonSeps *)

class intPermutationVisitor ((data_arg : int array)) =
  object (self)
    inherit Visitor.visitor ()
    val mutable data : int array = (Obj.magic 0)
    method data = data
    method set_data value' = data <- value'
    val mutable stringBuilder : StringMaker.stringMaker = (Obj.magic 0)
    method stringBuilder = stringBuilder
    method set_stringBuilder value' = stringBuilder <- value'
    
    

    method visit : 'any1. 'any1 -> Obj.t = fun (_anyType) ->
        begin
        ignore (stringBuilder#delete (0, (stringBuilder#length ())));
        (self#print_j2 (data, stringBuilder));
        (Obj.repr ((NullUtil.getInstance ())#nULL_OBJECT))
        end [@@warning "-7"]
    

    method print_j1 ((data_arg : int array)) : unit =
        begin
        let stringBuilder_arg : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
        (self#print_j2 (data_arg, !stringBuilder_arg))
        end [@@warning "-7"]
    

    method print : 'any2. int array * 'any2 -> unit = fun ((data_arg : int array), stringBuilder_arg) ->
        let stringBuilder_arg = Obj.repr stringBuilder_arg in
        begin
        let commonSeps : CommonSeps.commonSeps ref = ref (((CommonSeps.getInstance ()) :> CommonSeps.commonSeps)) in ();
        let size : int ref = ref ((Array.length data_arg)) in ();
        for i = 0 to !size - 1 do
            ignore ((Obj.magic stringBuilder_arg)#appendint (data_arg.(i)));
            ignore ((Obj.magic stringBuilder_arg)#append ((!commonSeps)#sPACE))
        done;
        (print_endline (java_string_of (Obj.repr ((java_string_of (Obj.repr (Obj.magic stringBuilder_arg)))))))
        end [@@warning "-7-20"]

    method print_j2 : 'any2. int array * 'any2 -> unit = fun ((data_arg : int array), stringBuilder_arg) ->
        let stringBuilder_arg = Obj.repr stringBuilder_arg in
        begin
        let commonSeps : CommonSeps.commonSeps ref = ref (((CommonSeps.getInstance ()) :> CommonSeps.commonSeps)) in ();
        let size : int ref = ref ((Array.length data_arg)) in ();
        for i = 0 to !size - 1 do
            ignore ((Obj.magic stringBuilder_arg)#appendint (data_arg.(i)));
            ignore ((Obj.magic stringBuilder_arg)#append ((!commonSeps)#sPACE))
        done;
        (print_endline (java_string_of (Obj.repr ((java_string_of (Obj.repr (Obj.magic stringBuilder_arg)))))))
        end [@@warning "-7-20"]

    initializer
      begin
        stringBuilder <- ((new StringMaker.stringMaker ()) :> StringMaker.stringMaker);
        ();
        data <- data_arg
      end
    method jvmBinaryClassName () = "org.allbinary.logic.math.permutations.IntPermutationVisitor"
  end
let () = java_register_constructor "IntPermutationVisitor" (fun arguments -> Obj.repr (new intPermutationVisitor (Obj.obj arguments)))


