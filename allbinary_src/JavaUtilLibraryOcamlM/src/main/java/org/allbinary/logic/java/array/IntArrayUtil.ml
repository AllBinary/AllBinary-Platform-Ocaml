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
(* package org.allbinary.logic.java.array *)

open Allbinary_java [@@warning "-33"]
(* import org.allbinary.logic.string.StringMaker *)


let toString ((array : int array)) : string =
        begin
        let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
        for index = 0 to (Array.length array) - 1 do
            ignore ((!stringBuffer)#appendint (array.(index)));
            if (index < (Array.length array)) then begin
                ignore ((!stringBuffer)#append (", "))
            end
        done;
        (java_string_of (Obj.repr (!stringBuffer)))
        end
and toString_j1_intArr ((array : int array)) : string =
        begin
        let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
        for index = 0 to (Array.length array) - 1 do
            ignore ((!stringBuffer)#appendint (array.(index)));
            if (index < (Array.length array)) then begin
                ignore ((!stringBuffer)#append (", "))
            end
        done;
        (java_string_of (Obj.repr (!stringBuffer)))
        end

and toString_j1_intArrArr ((array : int array array)) : string =
        begin
        let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
        for index = 0 to (Array.length array) - 1 do
            ignore ((!stringBuffer)#append ("{"));
            for index2 = 0 to (Array.length array.(index)) - 1 do
                ignore ((!stringBuffer)#appendint ((java_to_int (Obj.repr (array.(index).(index2))))));
                if (index2 < ((Array.length array.(index)) - 1)) then begin
                    ignore ((!stringBuffer)#append (", "))
                end
            done;
            ignore ((!stringBuffer)#append ("}"));
            if (index < ((Array.length array) - 1)) then begin
                ignore ((!stringBuffer)#append (", \n"))
            end
        done;
        (java_string_of (Obj.repr (!stringBuffer)))
        end

and toString_j1_intArrArrArr ((array : int array array array)) : string =
        begin
        let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
        for index = 0 to (Array.length array) - 1 do
            ignore ((!stringBuffer)#append ("{"));
            for index2 = 0 to (Array.length array.(index)) - 1 do
                ignore ((!stringBuffer)#append ("{"));
                for index3 = 0 to (Array.length array.(index).(index2)) - 1 do
                    ignore ((!stringBuffer)#appendint ((java_to_int (Obj.repr (array.(index).(index2).(index3))))));
                    if (index3 < ((Array.length array.(index).(index2)) - 1)) then begin
                        ignore ((!stringBuffer)#append (", "))
                    end
                done;
                ignore ((!stringBuffer)#append ("}"));
                if (index2 < ((Array.length array.(index)) - 1)) then begin
                    ignore ((!stringBuffer)#append (", "))
                end
            done;
            ignore ((!stringBuffer)#append ("}"));
            if (index < ((Array.length array) - 1)) then begin
                ignore ((!stringBuffer)#append (", \n"))
            end
        done;
        (java_string_of (Obj.repr (!stringBuffer)))
        end

let () = java_register_static "IntArrayUtil.toString" (fun arguments -> Obj.repr (toString (Obj.obj arguments)))
let () = java_register_static "IntArrayUtil.toString_j1_intArr" (fun arguments -> Obj.repr (toString_j1_intArr (Obj.obj arguments)))
let () = java_register_static "IntArrayUtil.toString_j1_intArrArr" (fun arguments -> Obj.repr (toString_j1_intArrArr (Obj.obj arguments)))
let () = java_register_static "IntArrayUtil.toString_j1_intArrArrArr" (fun arguments -> Obj.repr (toString_j1_intArrArrArr (Obj.obj arguments)))
class intArrayUtil () =
  object
    

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.java.array.IntArrayUtil"
  end
let () = java_register_constructor "IntArrayUtil" (fun arguments -> Obj.repr (new intArrayUtil (Obj.obj arguments)))


