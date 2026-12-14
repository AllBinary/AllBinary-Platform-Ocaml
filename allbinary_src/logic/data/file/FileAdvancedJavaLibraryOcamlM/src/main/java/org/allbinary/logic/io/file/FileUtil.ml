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
(* package org.allbinary.logic.io.file *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.io.InputStream *)
(* import java.io.OutputStream *)
(* import org.allbinary.globals.URLGLOBALS *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.communication.log.PreLogUtil *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.io.AbDataOutputStream *)
(* import org.allbinary.logic.io.AbFileInputStream *)
(* import org.allbinary.logic.io.AbFileLocalInputStream *)
(* import org.allbinary.logic.io.AbIOSystem *)
(* import org.allbinary.logic.io.DataOutputStreamFactory *)
(* import org.allbinary.logic.io.FileStreamFactory *)
(* import org.allbinary.logic.io.StreamUtil *)
(* import org.allbinary.logic.io.file.directory.Directory *)
(* import org.allbinary.logic.io.path.AbPath *)
(* import org.allbinary.logic.io.path.AbPathData *)
(* import org.allbinary.logic.string.StringMaker *)
(* import org.allbinary.logic.string.StringUtil *)
(* import org.allbinary.string.CommonLabels *)
(* import org.allbinary.string.CommonStrings *)
(* import org.allbinary.util.BasicArrayList *)
(* import java.io.File *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "FileUtil.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "FileUtil.set_instance" (fun value' -> set_instance value'; Obj.repr ())

let getNewDirectory : 'any1. 'any1 -> string = fun (fromFile) ->
        let fromFile = Obj.repr fromFile in
        begin
        let newDirectory : string ref = ref (((Obj.magic fromFile)#getPath ())) in ();
        let separatorChar : string ref = ref ((Obj.magic (java_call_static "FilePathData.getInstance" (Obj.repr ())))#pATH_START) in ();
        if ((Obj.magic (Allbinary_java_null.java_non_null "AbIOSystem.getInstance" (java_call_static "AbIOSystem.getInstance" (Obj.repr ()))))#isType ("com.vobject.appengine.java.io")) then begin
            separatorChar := (Obj.magic (java_call_static "AbPathData.getInstance" (Obj.repr ())))#sEPARATOR
        end;
        let lastIndex : int ref = ref ((java_string_last_index_of (!newDirectory) (Obj.repr (!separatorChar)))) in ();
        if (!lastIndex >= (String.length (!newDirectory))) then begin
            newDirectory := (String.sub (!newDirectory) (0) ((((String.length (!newDirectory)) - 1)) - (0)));
            lastIndex := (java_string_last_index_of (!newDirectory) (Obj.repr (!separatorChar)))
        end;
        (String.sub (!newDirectory) (!lastIndex) (((String.length (!newDirectory))) - (!lastIndex)))
        end [@@warning "-20"]

let () = java_register_static "FileUtil.getNewDirectory" (fun arguments -> Obj.repr (getNewDirectory (Obj.obj arguments)))
class fileUtil () =
  object (self)
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable directory : Directory.directory = (Obj.magic 0)
    method directory = directory
    method set_directory value' = directory <- value'
    val mutable logConfigTypeFactory : Obj.t = Obj.repr 0
    method logConfigTypeFactory : 'r. 'r = Obj.magic logConfigTypeFactory
    method set_logConfigTypeFactory : 'v. 'v -> unit = fun value' -> logConfigTypeFactory <- Obj.repr value'
    val mutable commonStrings : CommonStrings.commonStrings = (Obj.magic 0)
    method commonStrings = commonStrings
    method set_commonStrings value' = commonStrings <- value'
    val mutable streamUtil : StreamUtil.streamUtil = (Obj.magic 0)
    method streamUtil = streamUtil
    method set_streamUtil value' = streamUtil <- value'
    val mutable wRITE_LABEL : string = ""
    method wRITE_LABEL = wRITE_LABEL
    method set_wRITE_LABEL value' = wRITE_LABEL <- value'
    val mutable dATA_LABEL : string = ""
    method dATA_LABEL = dATA_LABEL
    method set_dATA_LABEL value' = dATA_LABEL <- value'
    val mutable wRITE_METHOD : string = ""
    method wRITE_METHOD = wRITE_METHOD
    method set_wRITE_METHOD value' = wRITE_METHOD <- value'
    
    

    method write_j2 : 'any1 'any2. 'any1 * 'any2 -> unit = fun (inputStream, file) ->
        let inputStream = Obj.repr inputStream in
        let file = Obj.repr file in
        begin
        let dataOutputStream : AbDataOutputStream.abDataOutputStream ref = ref ((((Obj.magic (Allbinary_java_null.java_non_null "DataOutputStreamFactory.getInstance" (java_call_static "DataOutputStreamFactory.getInstance" (Obj.repr ()))))#getInstanceForAbFile ((Obj.magic file))) :> AbDataOutputStream.abDataOutputStream)) in ();
        (self#write_j2_InputStream_AbDataOutputStream ((Obj.magic inputStream), !dataOutputStream))
        end [@@warning "-20"]

    method write_j2_InputStream_AbFile : 'any1 'any2. 'any1 * 'any2 -> unit = fun (inputStream, file) ->
        let inputStream = Obj.repr inputStream in
        let file = Obj.repr file in
        begin
        let dataOutputStream : AbDataOutputStream.abDataOutputStream ref = ref ((((Obj.magic (Allbinary_java_null.java_non_null "DataOutputStreamFactory.getInstance" (java_call_static "DataOutputStreamFactory.getInstance" (Obj.repr ()))))#getInstanceForAbFile ((Obj.magic file))) :> AbDataOutputStream.abDataOutputStream)) in ();
        (self#write_j2_InputStream_AbDataOutputStream ((Obj.magic inputStream), !dataOutputStream))
        end [@@warning "-20"]
    

    method write : 'any1 'any2. 'any1 * 'any2 -> unit = fun (inputStream, dataOutputStream) ->
        let inputStream = Obj.repr inputStream in
        let dataOutputStream = Obj.repr dataOutputStream in
        let dataOutputStream = ref dataOutputStream in
        begin
        Fun.protect ~finally:(fun () -> 
            ignore ((StreamUtil.getInstance ())#close ((Obj.magic !dataOutputStream)))
        ) (fun () -> (try
            dataOutputStream := Obj.repr ((Obj.magic ((StreamUtil.getInstance ())#get ((Obj.magic inputStream), (Obj.magic !dataOutputStream), (Array.make (16384) 0)))));
            ignore ((Obj.magic (!dataOutputStream))#flush ())
        with exception_value -> raise exception_value))
        end [@@warning "-20"]

    method write_j2_InputStream_AbDataOutputStream : 'any1 'any2. 'any1 * 'any2 -> unit = fun (inputStream, dataOutputStream) ->
        let inputStream = Obj.repr inputStream in
        let dataOutputStream = Obj.repr dataOutputStream in
        let dataOutputStream = ref dataOutputStream in
        begin
        Fun.protect ~finally:(fun () -> 
            ignore ((StreamUtil.getInstance ())#close ((Obj.magic !dataOutputStream)))
        ) (fun () -> (try
            dataOutputStream := Obj.repr ((Obj.magic ((StreamUtil.getInstance ())#get ((Obj.magic inputStream), (Obj.magic !dataOutputStream), (Array.make (16384) 0)))));
            ignore ((Obj.magic (!dataOutputStream))#flush ())
        with exception_value -> raise exception_value))
        end [@@warning "-20"]
    

    method write_j3 : 'any1 'any2. 'any1 * 'any2 * int array -> unit = fun (inputStream, dataOutputStream, (buffer : int array)) ->
        let inputStream = Obj.repr inputStream in
        let dataOutputStream = Obj.repr dataOutputStream in
        let dataOutputStream = ref dataOutputStream in
        begin
        Fun.protect ~finally:(fun () -> 
            ignore ((StreamUtil.getInstance ())#close ((Obj.magic !dataOutputStream)))
        ) (fun () -> (try
            dataOutputStream := Obj.repr ((Obj.magic ((StreamUtil.getInstance ())#get ((Obj.magic inputStream), (Obj.magic !dataOutputStream), buffer))));
            ignore ((Obj.magic (!dataOutputStream))#flush ())
        with exception_value -> raise exception_value))
        end [@@warning "-20"]
    

    method copy : 'any1 'any2. 'any1 * 'any2 -> unit = fun (dataInputStream, dataOutputStream) ->
        let dataInputStream = Obj.repr dataInputStream in
        let dataOutputStream = Obj.repr dataOutputStream in
        let dataOutputStream = ref dataOutputStream in
        begin
        Fun.protect ~finally:(fun () -> 
            ignore ((StreamUtil.getInstance ())#close ((Obj.magic !dataOutputStream)));
            ignore ((StreamUtil.getInstance ())#close ((Obj.magic dataInputStream)))
        ) (fun () -> (try
            dataOutputStream := Obj.repr ((Obj.magic ((StreamUtil.getInstance ())#get ((Obj.magic dataInputStream), (Obj.magic !dataOutputStream), (Array.make (16384) 0)))));
            ignore ((Obj.magic (!dataOutputStream))#flush ())
        with exception_value -> raise exception_value))
        end [@@warning "-20"]

    method copy_j2_AbFileInputStream_AbDataOutputStream : 'any1 'any2. 'any1 * 'any2 -> unit = fun (dataInputStream, dataOutputStream) ->
        let dataInputStream = Obj.repr dataInputStream in
        let dataOutputStream = Obj.repr dataOutputStream in
        let dataOutputStream = ref dataOutputStream in
        begin
        Fun.protect ~finally:(fun () -> 
            ignore ((StreamUtil.getInstance ())#close ((Obj.magic !dataOutputStream)));
            ignore ((StreamUtil.getInstance ())#close ((Obj.magic dataInputStream)))
        ) (fun () -> (try
            dataOutputStream := Obj.repr ((Obj.magic ((StreamUtil.getInstance ())#get ((Obj.magic dataInputStream), (Obj.magic !dataOutputStream), (Array.make (16384) 0)))));
            ignore ((Obj.magic (!dataOutputStream))#flush ())
        with exception_value -> raise exception_value))
        end [@@warning "-20"]
    

    method fixPath : 'any1 'any2 'any3 'return. 'any1 * 'any2 * 'any3 * string -> 'return = fun (file, _path, realPath, (cloud : string)) ->
        let file = Obj.repr file in
        let realPath = Obj.repr realPath in
        begin
        let beginIndex : int ref = ref (((java_string_index_of ((Obj.magic file)#getPath ()) (Obj.repr (cloud))) + (String.length cloud))) in ();
        let endIndex : int ref = ref ((java_string_index_of ((Obj.magic file)#getPath ()) (Obj.repr (((Obj.magic file)#getName ()))))) in ();
        let fixedPathString : string ref = ref ((((Obj.magic realPath)#toFileSystemString ()) ^ (String.sub ((Obj.magic file)#getPath ()) (!beginIndex) ((!endIndex) - (!beginIndex))))) in ();
        let fixedPath : AbPath.abPath ref = ref (((new AbPath.abPath (!fixedPathString, (StringUtil.getInstance ())#eMPTY_STRING)) :> AbPath.abPath)) in ();
        ignore (directory#create_j1_AbPath (!fixedPath));
        let string : string ref = ref (((!fixedPath)#toFileSystemString ())) in ();
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic logConfigTypeFactory)#fILE)) then begin
            ignore ((Obj.magic logUtil)#putF (!string, (Obj.magic self), "fixPath"))
        end;
        let outPath : AbPath.abPath ref = ref (((new AbPath.abPath (!string, ((Obj.magic file)#getName ()))) :> AbPath.abPath)) in ();
        (Obj.magic (!outPath))
        end [@@warning "-20"]
    

    method copyToCloud_j4 : 'any1 'any2 'any3. 'any1 * 'any2 * 'any3 * string -> unit = fun (file, path, realPath, (cloud : string)) ->
        let file = Obj.repr file in
        let path = Obj.repr path in
        let realPath = Obj.repr realPath in
        begin
        (self#copyToCloud_j6 ((Obj.magic file), (Obj.magic path), (Obj.magic realPath), cloud, false, false))
        end [@@warning "-20"]

    method copyToCloud_j4_AbFile_AbPath_AbPath_String : 'any1 'any2 'any3. 'any1 * 'any2 * 'any3 * string -> unit = fun (file, path, realPath, (cloud : string)) ->
        let file = Obj.repr file in
        let path = Obj.repr path in
        let realPath = Obj.repr realPath in
        begin
        (self#copyToCloud_j6 ((Obj.magic file), (Obj.magic path), (Obj.magic realPath), cloud, false, false))
        end [@@warning "-20"]
    

    method copyToCloud : 'any1 'any2 'any3. 'any1 * 'any2 * 'any3 * string * bool * bool -> unit = fun (file, path, realPath, (cloud : string), (overwriteNewer : bool), (overwriteAll : bool)) ->
        let file = Obj.repr file in
        let path = Obj.repr path in
        let realPath = Obj.repr realPath in
        try
        begin
        (try
            let outPath : AbPath.abPath ref = ref (((self#fixPath ((Obj.magic file), (Obj.magic path), (Obj.magic realPath), cloud)) :> AbPath.abPath)) in ();
            let outFile : Obj.t ref = ref ((Obj.repr (Obj.magic (java_call_static "AbFile.createAbFileFromAbPath" (Obj.repr (!outPath)))))) in ();
            if (not (self#copyPrepare ((Obj.magic file), (Obj.magic !outFile), overwriteNewer, overwriteAll))) then begin
                raise (Java_return (Obj.repr (())))
            end else begin
                if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic logConfigTypeFactory)#fILE)) then begin
                    let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
                    ignore ((!stringBuffer)#append ("Out File: "));
                    ignore ((!stringBuffer)#append (((Obj.magic (!outFile))#getPath ())));
                    ignore ((!stringBuffer)#append (" In File: "));
                    ignore ((!stringBuffer)#append (((Obj.magic file)#getPath ())));
                    ignore ((!stringBuffer)#append (" to cloud."));
                    ignore ((Obj.magic logUtil)#putF ((java_string_of (Obj.repr (!stringBuffer))), (Obj.magic (java_call_static "FileUtil.getInstance" (Obj.repr ()))), "copyToCloud"))
                end
            end;
            let dataOutputStream : AbDataOutputStream.abDataOutputStream ref = ref ((((Obj.magic (Allbinary_java_null.java_non_null "DataOutputStreamFactory.getInstance" (java_call_static "DataOutputStreamFactory.getInstance" (Obj.repr ()))))#getInstanceForAbFile ((Obj.magic !outFile))) :> AbDataOutputStream.abDataOutputStream)) in ();
            let fileInputStream : Obj.t ref = ref ((Obj.repr (Obj.obj (java_new "AbFileLocalInputStream" (Obj.repr ((Obj.magic file))))))) in ();
            ignore (self#copy_j2_AbFileInputStream_AbDataOutputStream ((Obj.magic !fileInputStream), !dataOutputStream))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic logConfigTypeFactory)#fILEERROR)) then begin
                let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
                ignore ((!stringBuffer)#append ("Error Copying File File: "));
                ignore ((!stringBuffer)#append ((java_string_of (Obj.repr (Obj.magic file)))));
                ignore ((!stringBuffer)#append (" to cloud."));
                ignore ((Obj.magic logUtil)#put ((java_string_of (Obj.repr (!stringBuffer))), (Obj.magic (java_call_static "FileUtil.getInstance" (Obj.repr ()))), "copyToCloud", e))
            end;
            raise e
        end)
        end
        with Java_return value -> Obj.obj value [@@warning "-20"]

    method copyToCloud_j6 : 'any1 'any2 'any3. 'any1 * 'any2 * 'any3 * string * bool * bool -> unit = fun (file, path, realPath, (cloud : string), (overwriteNewer : bool), (overwriteAll : bool)) ->
        let file = Obj.repr file in
        let path = Obj.repr path in
        let realPath = Obj.repr realPath in
        try
        begin
        (try
            let outPath : AbPath.abPath ref = ref (((self#fixPath ((Obj.magic file), (Obj.magic path), (Obj.magic realPath), cloud)) :> AbPath.abPath)) in ();
            let outFile : Obj.t ref = ref ((Obj.repr (Obj.magic (java_call_static "AbFile.createAbFileFromAbPath" (Obj.repr (!outPath)))))) in ();
            if (not (self#copyPrepare ((Obj.magic file), (Obj.magic !outFile), overwriteNewer, overwriteAll))) then begin
                raise (Java_return (Obj.repr (())))
            end else begin
                if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic logConfigTypeFactory)#fILE)) then begin
                    let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
                    ignore ((!stringBuffer)#append ("Out File: "));
                    ignore ((!stringBuffer)#append (((Obj.magic (!outFile))#getPath ())));
                    ignore ((!stringBuffer)#append (" In File: "));
                    ignore ((!stringBuffer)#append (((Obj.magic file)#getPath ())));
                    ignore ((!stringBuffer)#append (" to cloud."));
                    ignore ((Obj.magic logUtil)#putF ((java_string_of (Obj.repr (!stringBuffer))), (Obj.magic (java_call_static "FileUtil.getInstance" (Obj.repr ()))), "copyToCloud"))
                end
            end;
            let dataOutputStream : AbDataOutputStream.abDataOutputStream ref = ref ((((Obj.magic (Allbinary_java_null.java_non_null "DataOutputStreamFactory.getInstance" (java_call_static "DataOutputStreamFactory.getInstance" (Obj.repr ()))))#getInstanceForAbFile ((Obj.magic !outFile))) :> AbDataOutputStream.abDataOutputStream)) in ();
            let fileInputStream : Obj.t ref = ref ((Obj.repr (Obj.obj (java_new "AbFileLocalInputStream" (Obj.repr ((Obj.magic file))))))) in ();
            ignore (self#copy_j2_AbFileInputStream_AbDataOutputStream ((Obj.magic !fileInputStream), !dataOutputStream))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic logConfigTypeFactory)#fILEERROR)) then begin
                let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
                ignore ((!stringBuffer)#append ("Error Copying File File: "));
                ignore ((!stringBuffer)#append ((java_string_of (Obj.repr (Obj.magic file)))));
                ignore ((!stringBuffer)#append (" to cloud."));
                ignore ((Obj.magic logUtil)#put ((java_string_of (Obj.repr (!stringBuffer))), (Obj.magic (java_call_static "FileUtil.getInstance" (Obj.repr ()))), "copyToCloud", e))
            end;
            raise e
        end)
        end
        with Java_return value -> Obj.obj value [@@warning "-20"]
    

    method copyToCloud_j2 : 'any1 'any2. 'any1 * 'any2 -> unit = fun (file, outFile) ->
        let file = Obj.repr file in
        let outFile = Obj.repr outFile in
        begin
        (self#copyToCloud_j6 ((Obj.magic file), (Obj.magic outFile), false, false, false, false))
        end [@@warning "-20"]
    

    method copyToCloud_j4_AbFile_AbFile_boolean_boolean : 'any1 'any2. 'any1 * 'any2 * bool * bool -> unit = fun (file, outFile, (overwriteNewer : bool), (overwriteAll : bool)) ->
        let file = Obj.repr file in
        let outFile = Obj.repr outFile in
        try
        begin
        (try
            let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
            if (not (self#copyPrepare ((Obj.magic file), (Obj.magic outFile), overwriteNewer, overwriteAll))) then begin
                raise (Java_return (Obj.repr (())))
            end else begin
                if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic logConfigTypeFactory)#fILE)) then begin
                    ignore ((!stringBuffer)#delete (0, ((!stringBuffer)#length ())));
                    ignore ((!stringBuffer)#append ("Out File: "));
                    ignore ((!stringBuffer)#append (((Obj.magic outFile)#getPath ())));
                    ignore ((!stringBuffer)#append (" In File: "));
                    ignore ((!stringBuffer)#append (((Obj.magic file)#getPath ())));
                    ignore ((!stringBuffer)#append (" to cloud."));
                    ignore ((Obj.magic logUtil)#putF ((java_string_of (Obj.repr (!stringBuffer))), (Obj.magic (java_call_static "FileUtil.getInstance" (Obj.repr ()))), "copyToCloud"))
                end
            end;
            let dataOutputStream : AbDataOutputStream.abDataOutputStream ref = ref ((((Obj.magic (Allbinary_java_null.java_non_null "DataOutputStreamFactory.getInstance" (java_call_static "DataOutputStreamFactory.getInstance" (Obj.repr ()))))#getInstanceForAbFile ((Obj.magic outFile))) :> AbDataOutputStream.abDataOutputStream)) in ();
            let fileInputStream : Obj.t ref = ref ((Obj.repr (Obj.obj (java_new "AbFileLocalInputStream" (Obj.repr ((Obj.magic file))))))) in ();
            ignore (self#copy_j2_AbFileInputStream_AbDataOutputStream ((Obj.magic !fileInputStream), !dataOutputStream))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic logConfigTypeFactory)#fILEERROR)) then begin
                let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
                ignore ((!stringBuffer)#append ("Error Copying File File: "));
                ignore ((!stringBuffer)#append ((java_string_of (Obj.repr (Obj.magic file)))));
                ignore ((!stringBuffer)#append (" to cloud."));
                ignore ((Obj.magic logUtil)#put ((java_string_of (Obj.repr (!stringBuffer))), (Obj.magic (java_call_static "FileUtil.getInstance" (Obj.repr ()))), "copyToCloud", e))
            end;
            raise e
        end)
        end
        with Java_return value -> Obj.obj value [@@warning "-20"]
    

    method copyPrepare : 'any1 'any2. 'any1 * 'any2 * bool * bool -> bool = fun (fromFile, toFile, (overwriteNewer : bool), (overwriteAll : bool)) ->
        let fromFile = Obj.repr fromFile in
        let toFile = Obj.repr toFile in
        try
        begin
        if ((Obj.magic toFile)#exists ()) then begin
            let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
            if overwriteAll then begin
                if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic logConfigTypeFactory)#fILE)) then begin
                    ignore ((!stringBuffer)#delete (0, ((!stringBuffer)#length ())));
                    ignore ((!stringBuffer)#append ("Overwriting File: "));
                    ignore ((!stringBuffer)#append (((Obj.magic toFile)#getPath ())));
                    ignore ((Obj.magic logUtil)#putF ((java_string_of (Obj.repr (!stringBuffer))), (Obj.magic (java_call_static "FileUtil.getInstance" (Obj.repr ()))), "copyFile"))
                end;
                ignore ((Obj.magic toFile)#delete ());
                ignore ((Obj.magic toFile)#createNewFile ())
            end else if ((((Obj.magic toFile)#lastModified ()) < ((Obj.magic fromFile)#lastModified ())) && overwriteNewer) then begin
                if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic logConfigTypeFactory)#fILE)) then begin
                    ignore ((!stringBuffer)#delete (0, ((!stringBuffer)#length ())));
                    ignore ((!stringBuffer)#append ("Newer by: "));
                    ignore ((!stringBuffer)#appendlong ((((Obj.magic fromFile)#lastModified ()) - ((Obj.magic toFile)#lastModified ()))));
                    ignore ((!stringBuffer)#append ("ms "));
                    ignore ((!stringBuffer)#append ("Copying File: "));
                    ignore ((!stringBuffer)#append (((Obj.magic toFile)#getPath ())));
                    ignore ((Obj.magic logUtil)#putF ((java_string_of (Obj.repr (!stringBuffer))), (Obj.magic (java_call_static "FileUtil.getInstance" (Obj.repr ()))), "copyFile"))
                end;
                ignore ((Obj.magic toFile)#delete ());
                ignore ((Obj.magic toFile)#createNewFile ())
            end else begin
                if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic logConfigTypeFactory)#fILE)) then begin
                    ignore ((!stringBuffer)#delete (0, ((!stringBuffer)#length ())));
                    ignore ((!stringBuffer)#append ("File Already Exists"));
                    if overwriteNewer then begin
                        ignore ((!stringBuffer)#append (" And Is Not Older"))
                    end else begin
                        ignore ((!stringBuffer)#append (" And Not A In Overwrite Mode"))
                    end;
                    ignore ((!stringBuffer)#append ((CommonLabels.getInstance ())#cOLON_SEP));
                    ignore ((!stringBuffer)#append (((Obj.magic toFile)#getPath ())));
                    ignore ((Obj.magic logUtil)#putF ((java_string_of (Obj.repr (!stringBuffer))), (Obj.magic (java_call_static "FileUtil.getInstance" (Obj.repr ()))), "copyFile"))
                end;
                raise (Java_return (Obj.repr (false)))
            end
        end else begin
            ignore ((Obj.magic toFile)#createNewFile ())
        end;
        true
        end
        with Java_return value -> Obj.obj value [@@warning "-20"]
    

    method copyFile_j2 : 'any1 'any2. 'any1 * 'any2 -> unit = fun (fromFile, toFile) ->
        let fromFile = Obj.repr fromFile in
        let toFile = Obj.repr toFile in
        begin
        (self#copyFile_j4 ((Obj.magic fromFile), (Obj.magic toFile), false, false))
        end [@@warning "-20"]
    

    method copyFile : 'any1 'any2. 'any1 * 'any2 * bool * bool -> unit = fun (fromFile, toFile, (overwriteNewer : bool), (overwriteAll : bool)) ->
        let fromFile = Obj.repr fromFile in
        let toFile = Obj.repr toFile in
        try
        begin
        (try
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic logConfigTypeFactory)#fILE)) then begin
                let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
                ignore ((!stringBuffer)#append ("Copying "));
                ignore ((!stringBuffer)#appendlong (((Obj.magic fromFile)#length ())));
                ignore ((!stringBuffer)#append (" bytes from File: "));
                ignore ((!stringBuffer)#append (((Obj.magic fromFile)#getPath ())));
                ignore ((!stringBuffer)#append (" to: "));
                ignore ((!stringBuffer)#append (((Obj.magic toFile)#getPath ())));
                ignore ((Obj.magic logUtil)#putF ((java_string_of (Obj.repr (!stringBuffer))), (Obj.magic (java_call_static "FileUtil.getInstance" (Obj.repr ()))), "copyFile"))
            end;
            if (not (self#copyPrepare ((Obj.magic fromFile), (Obj.magic toFile), overwriteNewer, overwriteAll))) then begin
                raise (Java_return (Obj.repr (())))
            end;
            let dataOutputStream : AbDataOutputStream.abDataOutputStream ref = ref ((((Obj.magic (Allbinary_java_null.java_non_null "DataOutputStreamFactory.getInstance" (java_call_static "DataOutputStreamFactory.getInstance" (Obj.repr ()))))#getInstanceForAbFile ((Obj.magic toFile))) :> AbDataOutputStream.abDataOutputStream)) in ();
            let fileInputStream : Obj.t ref = ref ((Obj.repr (Obj.magic (java_call_static "AbFileInputStream.createFromAbFile" (Obj.repr ((Obj.magic fromFile))))))) in ();
            ignore (self#copy_j2_AbFileInputStream_AbDataOutputStream ((Obj.magic !fileInputStream), !dataOutputStream))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic logConfigTypeFactory)#fILEERROR)) then begin
                let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
                ignore ((!stringBuffer)#append ("Error Copying File fromFile: "));
                ignore ((!stringBuffer)#append ((java_string_of (Obj.repr (Obj.magic fromFile)))));
                ignore ((!stringBuffer)#append (" to: "));
                ignore ((!stringBuffer)#append ((java_string_of (Obj.repr (Obj.magic toFile)))));
                ignore ((Obj.magic logUtil)#put ((java_string_of (Obj.repr (!stringBuffer))), (Obj.magic (java_call_static "FileUtil.getInstance" (Obj.repr ()))), "copyFile", e))
            end;
            raise e
        end)
        end
        with Java_return value -> Obj.obj value [@@warning "-20"]

    method copyFile_j4 : 'any1 'any2. 'any1 * 'any2 * bool * bool -> unit = fun (fromFile, toFile, (overwriteNewer : bool), (overwriteAll : bool)) ->
        let fromFile = Obj.repr fromFile in
        let toFile = Obj.repr toFile in
        try
        begin
        (try
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic logConfigTypeFactory)#fILE)) then begin
                let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
                ignore ((!stringBuffer)#append ("Copying "));
                ignore ((!stringBuffer)#appendlong (((Obj.magic fromFile)#length ())));
                ignore ((!stringBuffer)#append (" bytes from File: "));
                ignore ((!stringBuffer)#append (((Obj.magic fromFile)#getPath ())));
                ignore ((!stringBuffer)#append (" to: "));
                ignore ((!stringBuffer)#append (((Obj.magic toFile)#getPath ())));
                ignore ((Obj.magic logUtil)#putF ((java_string_of (Obj.repr (!stringBuffer))), (Obj.magic (java_call_static "FileUtil.getInstance" (Obj.repr ()))), "copyFile"))
            end;
            if (not (self#copyPrepare ((Obj.magic fromFile), (Obj.magic toFile), overwriteNewer, overwriteAll))) then begin
                raise (Java_return (Obj.repr (())))
            end;
            let dataOutputStream : AbDataOutputStream.abDataOutputStream ref = ref ((((Obj.magic (Allbinary_java_null.java_non_null "DataOutputStreamFactory.getInstance" (java_call_static "DataOutputStreamFactory.getInstance" (Obj.repr ()))))#getInstanceForAbFile ((Obj.magic toFile))) :> AbDataOutputStream.abDataOutputStream)) in ();
            let fileInputStream : Obj.t ref = ref ((Obj.repr (Obj.magic (java_call_static "AbFileInputStream.createFromAbFile" (Obj.repr ((Obj.magic fromFile))))))) in ();
            ignore (self#copy_j2_AbFileInputStream_AbDataOutputStream ((Obj.magic !fileInputStream), !dataOutputStream))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic logConfigTypeFactory)#fILEERROR)) then begin
                let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
                ignore ((!stringBuffer)#append ("Error Copying File fromFile: "));
                ignore ((!stringBuffer)#append ((java_string_of (Obj.repr (Obj.magic fromFile)))));
                ignore ((!stringBuffer)#append (" to: "));
                ignore ((!stringBuffer)#append ((java_string_of (Obj.repr (Obj.magic toFile)))));
                ignore ((Obj.magic logUtil)#put ((java_string_of (Obj.repr (!stringBuffer))), (Obj.magic (java_call_static "FileUtil.getInstance" (Obj.repr ()))), "copyFile", e))
            end;
            raise e
        end)
        end
        with Java_return value -> Obj.obj value [@@warning "-20"]
    

    method copyDirectoryPortion : 'any1 'any2. 'any1 * 'any2 * bool * bool * int * int -> unit = fun (fromDirectoryAbPath, toDirectoryAbPath, (overwriteNewer : bool), (overwriteAll : bool), (current : int), (total : int)) ->
        let fromDirectoryAbPath = Obj.repr fromDirectoryAbPath in
        let toDirectoryAbPath = Obj.repr toDirectoryAbPath in
        begin
        let file : Obj.t ref = ref ((Obj.repr (Obj.magic (java_call_static "AbFile.createAbFileFromAbPath" (Obj.repr ((Obj.magic fromDirectoryAbPath))))))) in ();
        if (not ((Obj.magic (!file))#isDirectory ())) then begin
            raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr (("Not a directory: " ^ ((Obj.magic (!file))#getPath ())))))
        end;
        let fileList : BasicArrayList.basicArrayList ref = ref (((directory#search_j2_AbFile_boolean ((Obj.magic !file), true)) :> BasicArrayList.basicArrayList)) in ();
        let size : int ref = ref (((!fileList)#size ())) in ();
        let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
        ignore ((!stringBuffer)#append ("Searched: "));
        ignore ((!stringBuffer)#append (((Obj.magic (!file))#getPath ())));
        ignore ((!stringBuffer)#append (" Total: "));
        ignore ((!stringBuffer)#appendint (!size));
        let portion : int ref = ref (((!size / total) + 1)) in ();
        let start : int ref = ref ((!portion * current)) in ();
        let end_ : int ref = ref ((!start + !portion)) in ();
        if (!end_ > !size) then begin
            end_ := !size
        end;
        ignore ((!stringBuffer)#append (" Section: "));
        ignore ((!stringBuffer)#appendint (!start));
        ignore ((!stringBuffer)#append (" - "));
        ignore ((!stringBuffer)#appendint (!end_));
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic logConfigTypeFactory)#fILE)) then begin
            ignore ((Obj.magic logUtil)#putF ((java_string_of (Obj.repr (!stringBuffer))), (Obj.magic (java_call_static "FileUtil.getInstance" (Obj.repr ()))), "copySomeFilesToDirectory()"))
        end;
        let nextFile : Obj.t ref = ref ((Obj.repr (Obj.magic 0))) in ();
        for index = !start to !end_ - 1 do
            nextFile := Obj.repr ((Obj.magic ((!fileList)#get (index))));
            if ((Obj.magic (!nextFile))#isDirectory ()) then begin
                ()
            end else begin
                let path : string ref = ref (((new AbPath.abPath (((Obj.magic (!nextFile))#getPath ()), (StringUtil.getInstance ())#eMPTY_STRING))#getPath ())) in ();
                let beginIndex : int ref = ref ((String.length ((Obj.magic fromDirectoryAbPath)#getPath ()))) in ();
                if ((java_string_index_of (!path) (Obj.repr ((URLGLOBALS.getWebappPath ())))) < 0) then begin
                    beginIndex := (!beginIndex - (String.length ((new AbPath.abPath ((URLGLOBALS.getWebappPath ()), (StringUtil.getInstance ())#eMPTY_STRING))#getPath ())))
                end;
                let newPath : string ref = ref ((((Obj.magic toDirectoryAbPath)#toFileSystemString ()) ^ (String.sub (!path) (!beginIndex) (String.length (!path) - (!beginIndex))))) in ();
                let toFile : Obj.t ref = ref ((Obj.repr (Obj.magic (java_call_static "AbFile.createAbFileFromAbPath" (Obj.repr ((new AbPath.abPath (!newPath, (StringUtil.getInstance ())#eMPTY_STRING)))))))) in ();
                (self#copyFile_j4 ((Obj.magic !nextFile), (Obj.magic !toFile), overwriteNewer, overwriteAll))
            end
        done
        end [@@warning "-20"]
    

    method copyDirectory : 'any1 'any2. 'any1 * 'any2 -> unit = fun (fromFile, to_) ->
        let fromFile = Obj.repr fromFile in
        let to_ = Obj.repr to_ in
        begin
        (try
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic logConfigTypeFactory)#fILE)) then begin
                let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
                ignore ((!stringBuffer)#append ("Copying Directory from: "));
                ignore ((!stringBuffer)#append (((Obj.magic fromFile)#getPath ())));
                ignore ((!stringBuffer)#append (" to: "));
                ignore ((!stringBuffer)#append (((Obj.magic to_)#getPath ())));
                ignore ((Obj.magic logUtil)#putF ((java_string_of (Obj.repr (!stringBuffer))), (Obj.magic (java_call_static "FileUtil.getInstance" (Obj.repr ()))), "copyDirectory"))
            end;
            let newDirectory : string ref = ref ((getNewDirectory ((Obj.magic fromFile)))) in ();
            let newDirectoryAbPath : AbPath.abPath ref = ref (((new AbPath.abPath (((((Obj.magic to_)#getPath ()) ^ (Obj.magic (java_call_static "AbPathData.getInstance" (Obj.repr ())))#sEPARATOR) ^ !newDirectory), (StringUtil.getInstance ())#eMPTY_STRING)) :> AbPath.abPath)) in ();
            if (not (directory#create_j1_AbPath (!newDirectoryAbPath))) then begin
                raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr (("Failed to create directory: " ^ java_string_of (Obj.repr (!newDirectoryAbPath))))))
            end;
            let fileArray : Obj.t ref = ref ((Obj.repr (Obj.magic (java_call_static "FileWrapperUtil.wrapFiles" (Obj.repr (((Obj.magic fromFile)#listFiles ()))))))) in ();
            let size : int ref = ref ((Array.length (Obj.magic (!fileArray)))) in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic logConfigTypeFactory)#fILE)) then begin
                let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
                ignore ((!stringBuffer)#append ("Copying "));
                ignore ((!stringBuffer)#appendint (!size));
                ignore ((!stringBuffer)#append (" files from: "));
                ignore ((!stringBuffer)#append (((Obj.magic fromFile)#getPath ())));
                ignore ((!stringBuffer)#append (" to: "));
                ignore ((!stringBuffer)#append (((Obj.magic to_)#getPath ())));
                ignore ((Obj.magic logUtil)#putF ((java_string_of (Obj.repr (!stringBuffer))), (Obj.magic (java_call_static "FileUtil.getInstance" (Obj.repr ()))), "copyDirectory"))
            end;
            let file : Obj.t ref = ref ((Obj.repr (Obj.magic 0))) in ();
            for index = 0 to !size - 1 do
                file := Obj.repr ((Obj.magic !fileArray).(index));
                if ((Obj.magic (!file))#isFile ()) then begin
                    (self#copyFile_j4 ((Obj.magic !file), (Obj.magic (java_call_static "AbFile.createAbFilePathAndName" (Obj.repr ((java_string_of (Obj.repr (!newDirectoryAbPath))), ((Obj.magic (!file))#getName ()))))), false, false))
                end else if ((Obj.magic (!file))#isDirectory ()) then begin
                    (self#copyDirectory ((Obj.magic !file), (Obj.magic (java_call_static "AbFile.createAbFileFromAbPath" (Obj.repr (!newDirectoryAbPath))))))
                end else begin
                    raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr ("File Copy Error")))
                end
            done
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic logConfigTypeFactory)#fILEERROR)) then begin
                let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
                ignore ((!stringBuffer)#append ("Error Copying Directory fromFile: "));
                ignore ((!stringBuffer)#append ((java_string_of (Obj.repr (Obj.magic fromFile)))));
                ignore ((!stringBuffer)#append (" to: "));
                ignore ((!stringBuffer)#append ((java_string_of (Obj.repr (Obj.magic to_)))));
                ignore ((Obj.magic logUtil)#put ((java_string_of (Obj.repr (!stringBuffer))), (Obj.magic (java_call_static "FileUtil.getInstance" (Obj.repr ()))), "copyDirectory", e))
            end;
            raise e
        end)
        end [@@warning "-20"]
    

    method copy_j2_AbPath_AbPath : 'any1 'any2. 'any1 * 'any2 -> bool = fun (fromAbPath, to_) ->
        let fromAbPath = Obj.repr fromAbPath in
        let to_ = Obj.repr to_ in
        begin
        let cOPY : string ref = ref ("copy") in ();
        (try
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic logConfigTypeFactory)#fILE)) then begin
                let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
                ignore ((!stringBuffer)#append ("Copying AbPaths from: "));
                ignore ((!stringBuffer)#append ((java_string_of (Obj.repr (Obj.magic fromAbPath)))));
                ignore ((!stringBuffer)#append (" to: "));
                ignore ((!stringBuffer)#append ((java_string_of (Obj.repr (Obj.magic to_)))));
                ignore ((Obj.magic logUtil)#putF ((java_string_of (Obj.repr (!stringBuffer))), (Obj.magic (java_call_static "FileUtil.getInstance" (Obj.repr ()))), !cOPY))
            end;
            if ((Obj.repr ((Obj.magic fromAbPath))) == (Obj.repr ((Obj.magic 0)))) then begin
                raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr ("Cannot Copy From A Null Location")))
            end;
            if ((Obj.repr ((Obj.magic to_))) == (Obj.repr ((Obj.magic 0)))) then begin
                raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr ("Cannot Copy To A Null Location")))
            end;
            let fromLocationFile : Obj.t ref = ref ((Obj.repr (Obj.magic (java_call_static "AbFile.createAbFileFromAbPath" (Obj.repr ((Obj.magic fromAbPath))))))) in ();
            let toLocationFile : Obj.t ref = ref ((Obj.repr (Obj.magic (java_call_static "AbFile.createAbFileFromAbPath" (Obj.repr ((Obj.magic to_))))))) in ();
            if ((Obj.magic (!fromLocationFile))#isFile ()) then begin
                if ((Obj.magic (!toLocationFile))#isDirectory ()) then begin
                    let file : Obj.t ref = ref ((Obj.repr (Obj.magic (java_call_static "AbFile.createAbFileWithChild" (Obj.repr ((Obj.magic !toLocationFile), ((Obj.magic (!fromLocationFile))#getName ()))))))) in ();
                    (self#copyFile_j4 ((Obj.magic !fromLocationFile), (Obj.magic !file), false, false));
                    if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic logConfigTypeFactory)#fILE)) then begin
                        let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
                        ignore ((!stringBuffer)#append ("Copied file="));
                        ignore ((!stringBuffer)#append (((Obj.magic (!fromLocationFile))#getName ())));
                        ignore ((!stringBuffer)#append (" from: "));
                        ignore ((!stringBuffer)#append (((Obj.magic (!fromLocationFile))#getPath ())));
                        ignore ((!stringBuffer)#append (" to: "));
                        ignore ((!stringBuffer)#append (((Obj.magic (!toLocationFile))#getPath ())));
                        ignore ((Obj.magic logUtil)#putF ((java_string_of (Obj.repr (!stringBuffer))), (Obj.magic (java_call_static "FileUtil.getInstance" (Obj.repr ()))), !cOPY))
                    end
                end else begin
                    (self#copyFile_j4 ((Obj.magic !fromLocationFile), (Obj.magic !toLocationFile), false, false));
                    if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic logConfigTypeFactory)#fILE)) then begin
                        let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
                        ignore ((!stringBuffer)#append ("Copied file with new name "));
                        ignore ((!stringBuffer)#append (" from: "));
                        ignore ((!stringBuffer)#append (((Obj.magic (!fromLocationFile))#getPath ())));
                        ignore ((!stringBuffer)#append (" to: "));
                        ignore ((!stringBuffer)#append (((Obj.magic (!toLocationFile))#getPath ())));
                        ignore ((Obj.magic logUtil)#putF ((java_string_of (Obj.repr (!stringBuffer))), (Obj.magic (java_call_static "FileUtil.getInstance" (Obj.repr ()))), !cOPY))
                    end
                end
            end else if (((Obj.magic (!fromLocationFile))#isDirectory ()) && ((Obj.magic (!toLocationFile))#isDirectory ())) then begin
                if ((Obj.repr (String.get ((Obj.magic fromAbPath)#toFileSystemString ()) (((String.length ((Obj.magic fromAbPath)#toFileSystemString ())) - 1)))) == (Obj.repr (String.get Filename.dir_sep 0))) then begin
                    if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic logConfigTypeFactory)#fILE)) then begin
                        ignore ((Obj.magic logUtil)#putF ("Copying subdirectories", (Obj.magic (java_call_static "FileUtil.getInstance" (Obj.repr ()))), !cOPY))
                    end;
                    let fileArray : Obj.t ref = ref ((Obj.repr (Obj.magic (java_call_static "FileWrapperUtil.wrapFiles" (Obj.repr (((Obj.magic (!fromLocationFile))#listFiles ()))))))) in ();
                    for index = 0 to (Array.length (Obj.magic (!fileArray))) - 1 do
                        let file : Obj.t ref = ref ((Obj.repr (Obj.magic !fileArray).(index))) in ();
                        if ((Obj.magic (!file))#isFile ()) then begin
                            let aFile : Obj.t ref = ref ((Obj.repr (Obj.magic (java_call_static "AbFile.createAbFileWithChild" (Obj.repr ((Obj.magic !toLocationFile), ((Obj.magic (!file))#getName ()))))))) in ();
                            (self#copyFile_j4 ((Obj.magic !file), (Obj.magic !aFile), false, false))
                        end else if ((Obj.magic (!file))#isDirectory ()) then begin
                            (self#copyDirectory ((Obj.magic !file), (Obj.magic !toLocationFile)))
                        end else begin
                            raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr ("File Copy Error")))
                        end
                    done;
                    if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic logConfigTypeFactory)#fILE)) then begin
                        ignore ((Obj.magic logUtil)#putF ("Copied subdirectories", (Obj.magic (java_call_static "FileUtil.getInstance" (Obj.repr ()))), !cOPY))
                    end
                end else begin
                    if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic logConfigTypeFactory)#fILE)) then begin
                        ignore ((Obj.magic logUtil)#putF ("Copyinhg directory", (Obj.magic (java_call_static "FileUtil.getInstance" (Obj.repr ()))), !cOPY))
                    end;
                    (self#copyDirectory ((Obj.magic !fromLocationFile), (Obj.magic !toLocationFile)));
                    if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic logConfigTypeFactory)#fILE)) then begin
                        ignore ((Obj.magic logUtil)#putF ("Copied directory", (Obj.magic (java_call_static "FileUtil.getInstance" (Obj.repr ()))), !cOPY))
                    end
                end
            end;
            true
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic logConfigTypeFactory)#fILEERROR)) then begin
                let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
                ignore ((!stringBuffer)#append ("Error Copying fromAbPath: "));
                ignore ((!stringBuffer)#append ((java_string_of (Obj.repr (Obj.magic fromAbPath)))));
                ignore ((!stringBuffer)#append (" to: "));
                ignore ((!stringBuffer)#append ((java_string_of (Obj.repr (Obj.magic to_)))));
                ignore ((Obj.magic logUtil)#put ((java_string_of (Obj.repr (!stringBuffer))), (Obj.magic (java_call_static "FileUtil.getInstance" (Obj.repr ()))), !cOPY, e))
            end;
            raise e
        end)
        end [@@warning "-20"]
    

    method shouldSkip : 'any1. 'any1 * string array -> bool = fun (file, (skipFiles : string array)) ->
        let file = Obj.repr file in
        try
        begin
        let size : int ref = ref ((Array.length skipFiles)) in ();
        let skipFile : string ref = ref ("") in ();
        for index = 0 to !size - 1 do
            skipFile := skipFiles.(index);
            if ((String.compare ((Obj.magic file)#getPath ()) (!skipFile)) == 0) then begin
                raise (Java_return (Obj.repr (true)))
            end
        done;
        false
        end
        with Java_return value -> Obj.obj value [@@warning "-20"]
    

    method write_j2_String_String ((filePath : string), (string : string)) : unit =
        begin
        let dataOutputStream : AbDataOutputStream.abDataOutputStream ref = ref (((Obj.magic 0) :> AbDataOutputStream.abDataOutputStream)) in ();
        Fun.protect ~finally:(fun () -> 
            ignore ((StreamUtil.getInstance ())#close (!dataOutputStream))
        ) (fun () -> (try
            ignore (Obj.magic (java_call_static "PreLogUtil.put" (Obj.repr ((java_string_of (Obj.repr (((((new StringMaker.stringMaker ())#append (wRITE_LABEL))#append (filePath))#append (dATA_LABEL))#append (string)))), (Obj.magic self), wRITE_METHOD))));
            let fileInputStreamFactory : Obj.t ref = ref ((Obj.repr (Obj.magic (java_call_static "FileStreamFactory.getInstance" (Obj.repr ()))))) in ();
            let fileOutputStream : Obj.t ref = ref ((Obj.repr ((Obj.magic (!fileInputStreamFactory))#getFileOutputStreamInstance ((StringUtil.getInstance ())#eMPTY_STRING, filePath)))) in ();
            dataOutputStream := (new AbDataOutputStream.abDataOutputStream ((Obj.magic !fileOutputStream)));
            ignore ((!dataOutputStream)#write_j3 ((java_string_get_bytes string), 0, (String.length string)));
            ignore ((!dataOutputStream)#flush ())
        with exception_value -> raise exception_value))
        end
    

    method loadFileAsList : 'any1 'return. 'any1 * int * int array -> 'return = fun (file, (max : int), (byteArray1 : int array)) ->
        let file = Obj.repr file in
        begin
        (Obj.magic (((FileUtil2.getInstance ())#loadFileAsList ((Obj.magic file), max, byteArray1))))
        end [@@warning "-20"]

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        directory <- ((Directory.getInstance ()) :> Directory.directory);
        logConfigTypeFactory <- (Obj.repr (Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ()))));
        commonStrings <- ((CommonStrings.getInstance ()) :> CommonStrings.commonStrings);
        streamUtil <- ((StreamUtil.getInstance ()) :> StreamUtil.streamUtil);
        wRITE_LABEL <- "Write file: ";
        dATA_LABEL <- " data: ";
        wRITE_METHOD <- "write";
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.io.file.FileUtil"
  end [@@warning "-20"]
let () = java_register_constructor "FileUtil" (fun arguments -> Obj.repr (new fileUtil (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "FileUtil.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new fileUtil ())))


