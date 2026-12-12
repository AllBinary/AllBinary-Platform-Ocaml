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
(* package org.allbinary.logic.communication.log *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.awt *)
(* import javax.swing *)
(* import org.allbinary.string.CommonStrings *)
(* import javax.swing.JLabel *)
(* import javax.swing.JScrollPane *)
(* import javax.swing.JTextArea *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "GuiLog.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "GuiLog.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class guiLog () =
  object (self)
    val mutable logFormatUtil : Obj.t = Obj.repr 0
    method logFormatUtil : 'r. 'r = Obj.magic logFormatUtil
    method set_logFormatUtil : 'v. 'v -> unit = fun value' -> logFormatUtil <- Obj.repr value'
    val mutable commonStrings : CommonStrings.commonStrings = (Obj.magic 0)
    method commonStrings = commonStrings
    method set_commonStrings value' = commonStrings <- value'
    
    

    method showDialog ((msg : string)) : unit =
        begin
        let error : Obj.t ref = ref ((Obj.repr (new JDialog.jDialog ()))) in ();
        let size : int ref = ref (((String.length msg) * 9)) in ();
        let x : int ref = ref (!size) in ();
        if (!x > 550) then begin
            x := 550
        end;
        ignore (((Obj.magic (!error))#getContentPane ())#setLayout ((new GridLayout.gridLayout (1, 1))));
        if (!size > 255) then begin
            let y : int ref = ref (550) in ();
            ignore ((Obj.magic (!error))#setSize (!x, !y));
            ignore (((Obj.magic (!error))#getContentPane ())#add ((new JScrollPane.jScrollPane ((new JTextArea.jTextArea (msg))))))
        end else if (!size > 0) then begin
            let y : int ref = ref (50) in ();
            ignore ((Obj.magic (!error))#setSize (!x, !y));
            ignore (((Obj.magic (!error))#getContentPane ())#add ((new JScrollPane.jScrollPane ((new JLabel.jLabel (msg))))))
        end;
        ignore ((Obj.magic (!error))#show ())
        end
    

    method put_j3 : 'any2. string * 'any2 * string -> string = fun ((specialMessage : string), anyType, (functionName : string)) ->
        let anyType = Obj.repr anyType in
        begin
        (self#put_j4 (specialMessage, anyType, functionName, (Obj.magic 0)))
        end

    method put_j3_String_Object_String : 'any2. string * 'any2 * string -> string = fun ((specialMessage : string), anyType, (functionName : string)) ->
        let anyType = Obj.repr anyType in
        begin
        (self#put_j4 (specialMessage, anyType, functionName, (Obj.magic 0)))
        end
    

    method put : 'any2. string * 'any2 * string * exn -> string = fun ((specialMessage : string), anyType, (functionName : string), (exception_ : exn)) ->
        let anyType = Obj.repr anyType in
        begin
        (try
            let data : string ref = ref (((Obj.magic logFormatUtil)#get (specialMessage, (java_get_class (Obj.repr anyType)), functionName, exception_))) in ();
            (self#showDialog (!data));
            (print_endline (java_string_of (Obj.repr (!data))));
            !data
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            ignore (Obj.magic (java_call_static "PreLogUtil.putOE" (Obj.repr (commonStrings#eXCEPTION, (Obj.magic self), "put", e))));
            "Logging Error"
        end)
        end

    method put_j4 : 'any2. string * 'any2 * string * exn -> string = fun ((specialMessage : string), anyType, (functionName : string), (exception_ : exn)) ->
        let anyType = Obj.repr anyType in
        begin
        (try
            let data : string ref = ref (((Obj.magic logFormatUtil)#get (specialMessage, (java_get_class (Obj.repr anyType)), functionName, exception_))) in ();
            (self#showDialog (!data));
            (print_endline (java_string_of (Obj.repr (!data))));
            !data
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            ignore (Obj.magic (java_call_static "PreLogUtil.putOE" (Obj.repr (commonStrings#eXCEPTION, (Obj.magic self), "put", e))));
            "Logging Error"
        end)
        end

    method put_j4_String_Object_String_Exception : 'any2. string * 'any2 * string * exn -> string = fun ((specialMessage : string), anyType, (functionName : string), (exception_ : exn)) ->
        let anyType = Obj.repr anyType in
        begin
        (try
            let data : string ref = ref (((Obj.magic logFormatUtil)#get (specialMessage, (java_get_class (Obj.repr anyType)), functionName, exception_))) in ();
            (self#showDialog (!data));
            (print_endline (java_string_of (Obj.repr (!data))));
            !data
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            ignore (Obj.magic (java_call_static "PreLogUtil.putOE" (Obj.repr (commonStrings#eXCEPTION, (Obj.magic self), "put", e))));
            "Logging Error"
        end)
        end
    

    method put_j3_String_String_String ((specialMessage : string), (className : string), (functionName : string)) : string =
        begin
        (self#put_j4_String_String_String_Exception (specialMessage, className, functionName, (Obj.magic 0)))
        end
    

    method put_j4_String_String_String_Exception ((specialMessage : string), (className : string), (functionName : string), (exception_ : exn)) : string =
        begin
        (try
            let data : string ref = ref (((Obj.magic logFormatUtil)#get (specialMessage, className, functionName, exception_))) in ();
            (self#showDialog (!data));
            (print_endline (java_string_of (Obj.repr (!data))));
            !data
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            ignore (Obj.magic (java_call_static "PreLogUtil.putOE" (Obj.repr (commonStrings#eXCEPTION, (Obj.magic self), "put", e))));
            "Logging Error"
        end)
        end

    initializer
      begin
        logFormatUtil <- (Obj.repr (Obj.magic (java_call_static "LogFormatUtil.getInstance" (Obj.repr ()))));
        commonStrings <- ((CommonStrings.getInstance ()) :> CommonStrings.commonStrings);
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.communication.log.GuiLog"
  end [@@warning "-20"]
let () = java_register_constructor "GuiLog" (fun arguments -> Obj.repr (new guiLog (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "GuiLog.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new guiLog ())))


