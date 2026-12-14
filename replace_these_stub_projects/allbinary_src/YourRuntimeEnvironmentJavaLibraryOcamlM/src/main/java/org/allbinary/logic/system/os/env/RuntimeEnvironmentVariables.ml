(* Generated Code Do Not Modify *)
(* package org.allbinary.logic.system.os.env *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.io.BufferedReader *)
(* import java.io.InputStreamReader *)
(* import java.util.Properties *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.system.os.GenericOperatingSystem *)
(* import org.allbinary.logic.system.os.OperatingSystemFactory *)
(* import org.allbinary.logic.system.os.OperatingSystems *)
(* import org.allbinary.string.CommonStrings *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

class runtimeEnvironmentVariables () =
  object (self)
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable commonStrings : CommonStrings.commonStrings = (Obj.magic 0)
    method commonStrings = commonStrings
    method set_commonStrings value' = commonStrings <- value'
    
    

    method getTest1 () : string =
        begin
        (java_system_get_property ("java.java.home"))
        end
    

    method getVariable ((var : string)) : string =
        begin
        let environmentVariables : Allbinary_java_util.java_properties ref = ref (((self#get ()) :> Allbinary_java_util.java_properties)) in ();
        ((!environmentVariables)#getProperty (var))
        end
    

    method get : 'return. unit -> 'return = fun () ->
        begin
        (try
            let process : Obj.t ref = ref ((Obj.repr (Obj.magic 0))) in ();
            let environmentVariables : Allbinary_java_util.java_properties ref = ref (((new Allbinary_java_util.java_properties ()) :> Allbinary_java_util.java_properties)) in ();
            let operatingSystemInterface : GenericOperatingSystem.genericOperatingSystem ref = ref ((((Obj.magic (Allbinary_java_null.java_non_null "OperatingSystemFactory.getInstance" (java_call_static "OperatingSystemFactory.getInstance" (Obj.repr ()))))#getOperatingSystemInstance ()) :> GenericOperatingSystem.genericOperatingSystem)) in ();
            let osName : string ref = ref (((!operatingSystemInterface)#getName ())) in ();
            let linuxCommand : string ref = ref ("env") in ();
            let windowsCommand : string ref = ref ("cmd.exe /c set") in ();
            let solarisCommand : string ref = ref (!linuxCommand) in ();
            let operatingSystems : OperatingSystems.operatingSystems ref = ref (((OperatingSystems.getInstance ()) :> OperatingSystems.operatingSystems)) in ();
            if ((String.compare (!osName) ((!operatingSystems)#lINUX)) == 0) then begin
                process := Obj.repr ((let jcommand = Obj.repr (!linuxCommand) in let jargs = if Obj.is_block jcommand && Obj.tag jcommand = Obj.string_tag then Stdlib.Array.of_list (Stdlib.List.filter (fun jpart -> jpart <> "") (Stdlib.String.split_on_char ' ' (Obj.obj jcommand : string))) else (Obj.obj jcommand : string array) in Obj.magic (Unix.create_process jargs.(0) jargs Unix.stdin Unix.stdout Unix.stderr)))
            end else if ((java_string_index_of (!osName) (Obj.repr ((!operatingSystems)#wINDOWS))) >= 0) then begin
                process := Obj.repr ((let jcommand = Obj.repr (!windowsCommand) in let jargs = if Obj.is_block jcommand && Obj.tag jcommand = Obj.string_tag then Stdlib.Array.of_list (Stdlib.List.filter (fun jpart -> jpart <> "") (Stdlib.String.split_on_char ' ' (Obj.obj jcommand : string))) else (Obj.obj jcommand : string array) in Obj.magic (Unix.create_process jargs.(0) jargs Unix.stdin Unix.stdout Unix.stderr)))
            end else if ((String.compare (!osName) ((!operatingSystems)#sOLARIS)) == 0) then begin
                process := Obj.repr ((let jcommand = Obj.repr (!solarisCommand) in let jargs = if Obj.is_block jcommand && Obj.tag jcommand = Obj.string_tag then Stdlib.Array.of_list (Stdlib.List.filter (fun jpart -> jpart <> "") (Stdlib.String.split_on_char ' ' (Obj.obj jcommand : string))) else (Obj.obj jcommand : string array) in Obj.magic (Unix.create_process jargs.(0) jargs Unix.stdin Unix.stdout Unix.stderr)))
            end else begin
                raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr (())))
            end;
            let processInputStreamReader : java_input_stream_reader ref = ref (((new java_input_stream_reader (Obj.repr (((Obj.magic (!process))#getInputStream ())))) :> java_input_stream_reader)) in ();
            let bufferedReader : java_buffered_reader ref = ref (((new java_buffered_reader (Obj.repr (!processInputStreamReader))) :> java_buffered_reader)) in ();
            let keyValuePair : string ref = ref ("") in ();
            while ((Obj.repr (((keyValuePair := ((!bufferedReader)#readLine ()); !keyValuePair)))) != (Obj.repr ((Obj.magic 0)))) do
                let index : int ref = ref ((java_string_index_of (!keyValuePair) (Obj.repr ('=')))) in ();
                let key : string ref = ref ((String.sub (!keyValuePair) (0) ((!index) - (0)))) in ();
                let value : string ref = ref ((String.sub (!keyValuePair) ((!index + 1)) (String.length (!keyValuePair) - ((!index + 1))))) in ();
                ignore ((!environmentVariables)#put (!key, !value))
            done;
            (Obj.magic (!environmentVariables))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#oSERROR)) then begin
                ignore ((Obj.magic logUtil)#put (commonStrings#eXCEPTION, (Obj.magic self), "get()", e))
            end;
            (Obj.magic ((Obj.magic 0)))
        end)
        end
    

    method getTempDir () : string =
        begin
        (try
            (java_system_get_property ("java.io.tmpdir"))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#oSERROR)) then begin
                ignore ((Obj.magic logUtil)#put (commonStrings#eXCEPTION, (Obj.magic self), "getTempDir()", e))
            end;
            (Obj.magic 0)
        end)
        end
    

    method getLibraryPath () : string =
        begin
        (try
            (java_system_get_property ("java.library.path"))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#oSERROR)) then begin
                ignore ((Obj.magic logUtil)#put (commonStrings#eXCEPTION, (Obj.magic self), "getLibraryPath()", e))
            end;
            (Obj.magic 0)
        end)
        end
    

    method getClassPath () : string =
        begin
        (try
            (java_system_get_property ("java.class.path"))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#oSERROR)) then begin
                ignore ((Obj.magic logUtil)#put (commonStrings#eXCEPTION, (Obj.magic self), "getClassPath()", e))
            end;
            (Obj.magic 0)
        end)
        end
    

    method updateLibraryPath ((libPath : string)) : unit =
        begin
        (try
            let existingPath : string ref = ref ((self#getLibraryPath ())) in ();
            ignore (Obj.magic (java_call_static "System.setProperty" (Obj.repr ("java.library.path", ((libPath ^ ":") ^ !existingPath)))))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#oSERROR)) then begin
                ignore ((Obj.magic logUtil)#put (commonStrings#eXCEPTION, (Obj.magic self), "updateLibraryPath()", e))
            end
        end)
        end
    

    method getUserHome () : string =
        begin
        (try
            (java_system_get_property ("user.home"))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#oSERROR)) then begin
                ignore ((Obj.magic logUtil)#put (commonStrings#eXCEPTION, (Obj.magic self), "getUserHome()", e))
            end;
            (Obj.magic 0)
        end)
        end
    

    method getUserDir () : string =
        begin
        (try
            (java_system_get_property ("user.dir"))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#oSERROR)) then begin
                ignore ((Obj.magic logUtil)#put (commonStrings#eXCEPTION, (Obj.magic self), "getUserDir()", e))
            end;
            (Obj.magic 0)
        end)
        end
    

    method set () : unit =
        begin
        (try
            ()
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#oSERROR)) then begin
                ignore ((Obj.magic logUtil)#put (commonStrings#eXCEPTION, (Obj.magic self), "get()", e))
            end
        end)
        end
    

    method setVariable ((var : string), (val_ : string)) : unit =
        begin
        (try
            let process : Obj.t ref = ref ((Obj.repr (Obj.magic 0))) in ();
            let operatingSystemInterface : GenericOperatingSystem.genericOperatingSystem ref = ref ((((Obj.magic (Allbinary_java_null.java_non_null "OperatingSystemFactory.getInstance" (java_call_static "OperatingSystemFactory.getInstance" (Obj.repr ()))))#getOperatingSystemInstance ()) :> GenericOperatingSystem.genericOperatingSystem)) in ();
            let operatingSystems : OperatingSystems.operatingSystems ref = ref (((OperatingSystems.getInstance ()) :> OperatingSystems.operatingSystems)) in ();
            let osName : string ref = ref (((!operatingSystemInterface)#getName ())) in ();
            let windowsCommand : string ref = ref (((("cmd.exe /c set" ^ var) ^ "=") ^ val_)) in ();
            if ((String.compare (!osName) ((!operatingSystems)#lINUX)) == 0) then begin
                raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr (())))
            end else if ((java_string_index_of (!osName) (Obj.repr ((!operatingSystems)#wINDOWS))) >= 0) then begin
                process := Obj.repr ((let jcommand = Obj.repr (!windowsCommand) in let jargs = if Obj.is_block jcommand && Obj.tag jcommand = Obj.string_tag then Stdlib.Array.of_list (Stdlib.List.filter (fun jpart -> jpart <> "") (Stdlib.String.split_on_char ' ' (Obj.obj jcommand : string))) else (Obj.obj jcommand : string array) in Obj.magic (Unix.create_process jargs.(0) jargs Unix.stdin Unix.stdout Unix.stderr)))
            end else if ((String.compare (!osName) ((!operatingSystems)#sOLARIS)) == 0) then begin
                raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr (())))
            end else begin
                raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr (())))
            end
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#oSERROR)) then begin
                ignore ((Obj.magic logUtil)#put (commonStrings#eXCEPTION, (Obj.magic self), "setVariable()", e))
            end
        end)
        end

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        commonStrings <- ((CommonStrings.getInstance ()) :> CommonStrings.commonStrings);
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.system.os.env.RuntimeEnvironmentVariables"
  end [@@warning "-20"]
let () = java_register_constructor "RuntimeEnvironmentVariables" (fun arguments -> Obj.repr (new runtimeEnvironmentVariables (Obj.obj arguments)))


