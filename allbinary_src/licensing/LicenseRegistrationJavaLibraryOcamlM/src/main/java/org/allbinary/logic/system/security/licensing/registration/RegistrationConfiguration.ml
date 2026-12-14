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
(* package org.allbinary.logic.system.security.licensing.registration *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.io.DataInputStream *)
(* import java.io.InputStream *)
(* import java.io.OutputStream *)
(* import org.allbinary.logic.io.AbDataOutputStream *)
(* import org.allbinary.logic.io.FileStreamFactory *)
(* import org.allbinary.logic.io.StreamUtil *)
(* import org.allbinary.logic.io.file.FileFactory *)
(* import org.allbinary.string.CommonStrings *)
(* import org.allbinary.logic.string.StringMaker *)
(* import org.allbinary.logic.string.StringUtil *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.communication.log.PreLogUtil *)

let sINGLETON_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_sINGLETON : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !sINGLETON_cell with Lazy.Undefined -> java_null)
let set_sINGLETON value' = sINGLETON_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "RegistrationConfiguration.get_sINGLETON" (fun _ -> Obj.repr (get_sINGLETON ()))
let () = java_register_static "RegistrationConfiguration.set_sINGLETON" (fun value' -> set_sINGLETON value'; Obj.repr ())
class registrationConfiguration () =
  object (self)
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable registrationCode : string = ""
    method registrationCode = registrationCode
    method set_registrationCode value' = registrationCode <- value'
    val mutable nAME : string = ""
    method nAME = nAME
    method set_nAME value' = nAME <- value'
    val mutable fILE : string = ""
    method fILE = fILE
    method set_fILE value' = fILE <- value'
    
    

    method read () : unit =
        begin
        let fileInputStreamFactory : Obj.t ref = ref ((Obj.repr (Obj.magic (java_call_static "FileStreamFactory.getInstance" (Obj.repr ()))))) in ();
        let fileInputStream : Obj.t ref = ref ((Obj.repr ((Obj.magic (!fileInputStreamFactory))#getFileInputStreamInstance ((StringUtil.getInstance ())#eMPTY_STRING, fILE)))) in ();
        let dataInputStream : java_data_input_stream ref = ref (((Obj.obj (java_new "DataInputStream" (Obj.repr ((Obj.magic !fileInputStream))))) :> java_data_input_stream)) in ();
        (self#setRegistrationCode (((!dataInputStream)#readUTF ())));
        ignore (Obj.magic (java_call_static "PreLogUtil.put" (Obj.repr ((java_string_of (Obj.repr (((new StringMaker.stringMaker ())#append ("Read Configuration: "))#append ((java_string_of (Obj.repr self)))))), (Obj.magic self), "read"))))
        end
    

    method write () : unit =
        begin
        let dataOutputStream : AbDataOutputStream.abDataOutputStream ref = ref (((Obj.magic 0) :> AbDataOutputStream.abDataOutputStream)) in ();
        Fun.protect ~finally:(fun () -> 
            ignore ((StreamUtil.getInstance ())#close (!dataOutputStream))
        ) (fun () -> (try
            ignore ((Obj.magic logUtil)#putF ((java_string_of (Obj.repr (((new StringMaker.stringMaker ())#append ("Write Configuration: "))#append ((java_string_of (Obj.repr self)))))), (Obj.magic self), "write"));
            let fileInputStreamFactory : Obj.t ref = ref ((Obj.repr (Obj.magic (java_call_static "FileStreamFactory.getInstance" (Obj.repr ()))))) in ();
            let fileOutputStream : Obj.t ref = ref ((Obj.repr ((Obj.magic (!fileInputStreamFactory))#getFileOutputStreamInstance ((StringUtil.getInstance ())#eMPTY_STRING, fILE)))) in ();
            dataOutputStream := (new AbDataOutputStream.abDataOutputStream ((Obj.magic !fileOutputStream)));
            ignore ((!dataOutputStream)#writeUTF ((self#getRegistrationCode ())));
            ignore ((!dataOutputStream)#flush ())
        with exception_value -> raise exception_value))
        end
    

    method toString () : string =
        begin
        (java_string_of (Obj.repr (((new StringMaker.stringMaker ())#append ("Registration Code: "))#append ((self#getRegistrationCode ())))))
        end
    

    method setRegistrationCode ((registrationCode_arg : string)) : unit =
        begin
        registrationCode <- registrationCode_arg
        end
    

    method getRegistrationCode () : string =
        begin
        registrationCode
        end

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        registrationCode <- "No Registration Code";
        nAME <- "registrationid";
        fILE <- "Registration.dat";
        ();
        (try
            if ((Obj.magic (Allbinary_java_null.java_non_null "FileFactory.getInstance" (java_call_static "FileFactory.getInstance" (Obj.repr ()))))#isFile (fILE)) then begin
                (self#read ())
            end else begin
                (self#write ())
            end
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            let commonStrings : CommonStrings.commonStrings ref = ref (((CommonStrings.getInstance ()) :> CommonStrings.commonStrings)) in ();
            ignore ((Obj.magic logUtil)#put ((!commonStrings)#eXCEPTION, (Obj.magic self), (!commonStrings)#cONSTRUCTOR, e))
        end)
      end
    method jvmBinaryClassName () = "org.allbinary.logic.system.security.licensing.registration.RegistrationConfiguration"
  end [@@warning "-20"]
let () = java_register_constructor "RegistrationConfiguration" (fun arguments -> Obj.repr (new registrationConfiguration (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_sINGLETON ()))))
        end
let () = java_register_static "RegistrationConfiguration.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = sINGLETON_cell := lazy (Obj.repr ((new registrationConfiguration ())))


