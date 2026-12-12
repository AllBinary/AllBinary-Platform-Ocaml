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
(* package org.allbinary.game.layer.resources *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.game.configuration.GameConfigurationCentral *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.string.StringMaker *)
(* import org.allbinary.logic.string.StringUtil *)
(* import org.allbinary.string.CommonStrings *)

let stringBuffer_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_stringBuffer : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !stringBuffer_cell with Lazy.Undefined -> java_null)
let set_stringBuffer value' = stringBuffer_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "BasicGameResources.get_stringBuffer" (fun _ -> Obj.repr (get_stringBuffer ()))
let () = java_register_static "BasicGameResources.set_stringBuffer" (fun value' -> set_stringBuffer value'; Obj.repr ())
class basicGameResources () =
  object (self)
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable rESOURCE : string = ""
    method rESOURCE = rESOURCE
    method set_rESOURCE value' = rESOURCE <- value'
    val mutable rESOURCE_DESTROY : string = ""
    method rESOURCE_DESTROY = rESOURCE_DESTROY
    method set_rESOURCE_DESTROY value' = rESOURCE_DESTROY <- value'
    
    

    method init ((rOOT : string), (sIZE : string array)) : unit =
        begin
        (try
            let scale : int ref = ref ((java_int_value (Obj.repr ((GameConfigurationCentral.getInstance ())#sCALE#getValue ())))) in ();
            if ((!scale > 1) && ((!scale - 1) < (Array.length sIZE))) then begin
                (self#append (rOOT, sIZE.((!scale - 1))))
            end else begin
                raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr ((java_string_of (Obj.repr (((new StringMaker.stringMaker ())#append ("Invalid Value: "))#appendint (!scale)))))))
            end
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            let commonStrings : CommonStrings.commonStrings ref = ref (((CommonStrings.getInstance ()) :> CommonStrings.commonStrings)) in ();
            ignore ((Obj.magic logUtil)#put ((!commonStrings)#eXCEPTION, (Obj.magic self), (!commonStrings)#iNIT, e))
        end)
        end
    

    method append ((rOOT : string), (sizeString : string)) : unit =
        begin
        let dESTROY : string ref = ref ("_destroy") in ();
        let string : string ref = ref ((self#getString ())) in ();
        ignore ((Obj.obj (get_stringBuffer ()) : StringMaker.stringMaker)#delete (0, ((Obj.obj (get_stringBuffer ()) : StringMaker.stringMaker)#length ())));
        ignore ((Obj.obj (get_stringBuffer ()) : StringMaker.stringMaker)#append (rOOT));
        ignore ((Obj.obj (get_stringBuffer ()) : StringMaker.stringMaker)#append (!string));
        ignore ((Obj.obj (get_stringBuffer ()) : StringMaker.stringMaker)#append (sizeString));
        rESOURCE <- (java_string_of (Obj.repr (Obj.obj (get_stringBuffer ()) : StringMaker.stringMaker)));
        ignore ((Obj.obj (get_stringBuffer ()) : StringMaker.stringMaker)#delete (0, ((Obj.obj (get_stringBuffer ()) : StringMaker.stringMaker)#length ())));
        ignore ((Obj.obj (get_stringBuffer ()) : StringMaker.stringMaker)#append (rOOT));
        ignore ((Obj.obj (get_stringBuffer ()) : StringMaker.stringMaker)#append (!dESTROY));
        ignore ((Obj.obj (get_stringBuffer ()) : StringMaker.stringMaker)#append (!string));
        ignore ((Obj.obj (get_stringBuffer ()) : StringMaker.stringMaker)#append (sizeString));
        rESOURCE_DESTROY <- (java_string_of (Obj.repr (Obj.obj (get_stringBuffer ()) : StringMaker.stringMaker)))
        end
    

    method getString () : string =
        begin
        ((GameGraphicsResourceUtil.getInstance ())#getName ())
        end

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        rESOURCE <- (StringUtil.getInstance ())#eMPTY_STRING;
        rESOURCE_DESTROY <- (StringUtil.getInstance ())#eMPTY_STRING;
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.game.layer.resources.BasicGameResources"
  end [@@warning "-20"]
let () = java_register_constructor "BasicGameResources" (fun arguments -> Obj.repr (new basicGameResources (Obj.obj arguments)))

let () = stringBuffer_cell := lazy (Obj.repr ((new StringMaker.stringMaker ())))


