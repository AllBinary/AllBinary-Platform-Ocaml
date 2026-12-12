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
(* package org.allbinary.logic.java.anyType.clazz *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.logic.java.anyType.ConstructorUtil *)
(* import org.allbinary.logic.java.anyType.InterfaceUtil *)
(* import org.allbinary.logic.java.anyType.MethodUtil *)
(* import org.allbinary.logic.string.StringMaker *)


let viewAll_j2_Class_String ((myClass : string), (lineBreak : string)) : string =
        try
        begin
        if ((Obj.repr (myClass)) != (Obj.repr ((Obj.magic 0)))) then begin
            let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
            let classes : string array ref = ref ((myClass#getClasses ())) in ();
            ignore ((!stringBuffer)#append (lineBreak));
            ignore ((!stringBuffer)#append ("Class: "));
            ignore ((!stringBuffer)#append (myClass));
            ignore ((!stringBuffer)#append (" uses "));
            ignore ((!stringBuffer)#appendint ((Array.length (!classes))));
            ignore ((!stringBuffer)#append (" other classes"));
            ignore ((!stringBuffer)#append (lineBreak));
            ignore ((!stringBuffer)#append (lineBreak));
            ignore ((!stringBuffer)#append ("Classes: "));
            ignore ((!stringBuffer)#append (lineBreak));
            for index = 0 to (Array.length (!classes)) - 1 do
                ignore ((!stringBuffer)#append ("Class: "));
                ignore ((!stringBuffer)#append ((!classes.(index)#getName ())));
                ignore ((!stringBuffer)#append (lineBreak))
            done;
            ignore ((!stringBuffer)#append ((InterfaceUtil.viewAll (myClass, lineBreak))));
            ignore ((!stringBuffer)#append (lineBreak));
            ignore ((!stringBuffer)#append ((ConstructorUtil.viewAll (myClass, lineBreak))));
            ignore ((!stringBuffer)#append (lineBreak));
            ignore ((!stringBuffer)#append ((MethodUtil.viewAll (myClass, lineBreak))));
            raise (Java_return (Obj.repr ((java_string_of (Obj.repr (!stringBuffer))))))
        end else begin
            raise (Java_return (Obj.repr ("Class Null")))
        end
        end
        with Java_return value -> Obj.obj value

let () = java_register_static "ClassUtil.viewAll_j2_Class_String" (fun arguments -> Obj.repr (viewAll_j2_Class_String (Obj.obj arguments)))
class classUtil () =
  object
    

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.java.anyType.clazz.ClassUtil"
  end
let () = java_register_constructor "ClassUtil" (fun arguments -> Obj.repr (new classUtil (Obj.obj arguments)))

let rec viewAll : 'any1. 'any1 * string -> string = fun (anyType, (lineBreak : string)) ->
        let anyType = Obj.repr anyType in
        try
        begin
        if ((Obj.repr (anyType)) != (Obj.repr ((Obj.magic 0)))) then begin
            raise (Java_return (Obj.repr ((viewAll ((java_get_class (Obj.repr anyType)), lineBreak)))))
        end else begin
            raise (Java_return (Obj.repr ("Object Null")))
        end
        end
        with Java_return value -> Obj.obj value
and viewAll_j2_Object_String : 'any1. 'any1 * string -> string = fun (anyType, (lineBreak : string)) ->
        let anyType = Obj.repr anyType in
        try
        begin
        if ((Obj.repr (anyType)) != (Obj.repr ((Obj.magic 0)))) then begin
            raise (Java_return (Obj.repr ((viewAll ((java_get_class (Obj.repr anyType)), lineBreak)))))
        end else begin
            raise (Java_return (Obj.repr ("Object Null")))
        end
        end
        with Java_return value -> Obj.obj value
let () = java_register_static "ClassUtil.viewAll" (fun arguments -> Obj.repr (viewAll (Obj.obj arguments)))
let () = java_register_static "ClassUtil.viewAll_j2_Object_String" (fun arguments -> Obj.repr (viewAll_j2_Object_String (Obj.obj arguments)))


