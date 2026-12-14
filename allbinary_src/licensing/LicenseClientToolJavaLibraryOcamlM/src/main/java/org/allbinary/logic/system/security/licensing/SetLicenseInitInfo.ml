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
(* package org.allbinary.logic.system.security.licensing *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.io.BufferedReader *)
(* import java.io.InputStreamReader *)
(* import org.allbinary.business.init.LicenseInitInfo *)
(* import org.allbinary.business.init.LicenseInitInfoUtil *)
(* import org.allbinary.logic.io.file.FileFactory *)
(* import org.allbinary.globals.PATH_GLOBALS *)
(* import java.io.File *)
(* import java.io.FileReader *)
(* import java.io.LineNumberReader *)
(* import org.allbinary.util.BasicArrayList *)

let stdinput_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_stdinput : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !stdinput_cell with Lazy.Undefined -> java_null)
let set_stdinput value' = stdinput_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "SetLicenseInitInfo.get_stdinput" (fun _ -> Obj.repr (get_stdinput ()))
let () = java_register_static "SetLicenseInitInfo.set_stdinput" (fun value' -> set_stdinput value'; Obj.repr ())
class setLicenseInitInfo ((options : string array)) =
  object (self)
    val mutable vector : BasicArrayList.basicArrayList = (Obj.magic 0)
    method vector = vector
    method set_vector value' = vector <- value'
    
    

    method getLicenseInitInfo : 'return. unit -> 'return = fun () ->
        try
        begin
        let licenseInitInfoUtil : Obj.t ref = ref ((Obj.repr (Obj.magic (java_call_static "LicenseInitInfoUtil.getInstance" (Obj.repr ()))))) in ();
        if ((Obj.magic (Allbinary_java_null.java_non_null "FileFactory.getInstance" (java_call_static "FileFactory.getInstance" (Obj.repr ()))))#isFile ((Obj.magic (Obj.magic (!licenseInitInfoUtil)))#iNITFILENAME)) then begin
            raise (Java_return (Obj.repr (((Obj.magic (!licenseInitInfoUtil))#read ()))))
        end else begin
            raise (Java_return (Obj.repr ((Obj.obj (java_new "LicenseInitInfo" (Obj.repr ()))))))
        end
        end
        with Java_return value -> Obj.obj value
    

    method createNewLicenseInitInfo : 'any1. 'any1 -> unit = fun (licenceServerVector) ->
        let licenceServerVector = Obj.repr licenceServerVector in
        begin
        (try
            if ((Obj.repr ((Obj.magic licenceServerVector))) == (Obj.repr ((Obj.magic 0)))) then begin
                raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr ("null BasicArrayList Passed - Just Make Empty if you want")))
            end;
            let licenseInitInfo : Obj.t ref = ref ((Obj.repr (self#getLicenseInitInfo ()))) in ();
            (print_endline (java_string_of (Obj.repr ("License Serv Example: http://www.dartstatistics.com/LicServ/serverssl.php"))));
            ignore ((Obj.magic (!licenseInitInfo))#clearServers ());
            let file : java_file ref = ref (((new java_file (Obj.repr (((PrintLicenseInitInfo.get_pATH ()) ^ "licenseservers.txt")))) :> java_file)) in ();
            let reader : java_file_reader ref = ref (((new java_file_reader (Obj.repr (!file))) :> java_file_reader)) in ();
            let lineNumberReader : Obj.t ref = ref ((Obj.repr (new LineNumberReader.lineNumberReader (!reader)))) in ();
            while ((Obj.magic (!lineNumberReader))#ready ()) do
                ignore ((Obj.magic (!licenseInitInfo))#addServer (((Obj.magic (!lineNumberReader))#readLine ())))
            done;
            ignore ((Obj.magic (Allbinary_java_null.java_non_null "LicenseInitInfoUtil.getInstance" (java_call_static "LicenseInitInfoUtil.getInstance" (Obj.repr ()))))#write ((Obj.magic !licenseInitInfo)));
            ignore ((Obj.magic (Allbinary_java_null.java_non_null "LicenseInitInfoUtil.getInstance" (java_call_static "LicenseInitInfoUtil.getInstance" (Obj.repr ()))))#read ())
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            (print_string (java_string_of (Obj.repr (("Error: " ^ java_string_of (Obj.repr (e)))))));
            ignore (prerr_endline (Allbinary_java_exception.java_exception_string e))
        end)
        end [@@warning "-20"]

    initializer
      begin
        vector <- ((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList);
        ();
        ignore ((Obj.magic (Allbinary_java_null.java_non_null "LicenseInitInfoUtil.getInstance" (java_call_static "LicenseInitInfoUtil.getInstance" (Obj.repr ()))))#setFilePath (((PrintLicenseInitInfo.get_pATH ()) ^ java_string_of (Obj.repr ((PATH_GLOBALS.getInstance ())#iNIT_PATH)))));
        for index = 1 to (Array.length options) - 1 do
            ignore (vector#add (options.(index)))
        done
      end
    method jvmBinaryClassName () = "org.allbinary.logic.system.security.licensing.SetLicenseInitInfo"
  end
let () = java_register_constructor "SetLicenseInitInfo" (fun arguments -> Obj.repr (new setLicenseInitInfo (Obj.obj arguments)))

let main ((args : string array)) : unit =
        begin
        let initInfo : Obj.t ref = ref ((Obj.repr (new setLicenseInitInfo (args)))) in ();
        ignore ((Obj.magic (!initInfo))#createNewLicenseInitInfo ((new BasicArrayListD.basicArrayListD ())))
        end
let () = java_register_static "SetLicenseInitInfo.main" (fun arguments -> Obj.repr (main (Obj.obj arguments)))

let () = stdinput_cell := lazy (Obj.repr ((new java_buffered_reader (Obj.repr ((new java_input_stream_reader (Obj.repr ((Obj.magic (java_call_static "System.get_in_" (Obj.repr ())))))))))))


