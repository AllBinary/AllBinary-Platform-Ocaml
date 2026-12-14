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
(* package org.allbinary.logic.system.hardware.components.linux *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.io.FileReader *)
(* import java.io.LineNumberReader *)
(* import java.util.HashMap *)
(* import org.allbinary.logic.StdUtil *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)
(* import org.allbinary.logic.io.file.AbFile *)
(* import org.allbinary.logic.io.file.FilePathData *)
(* import org.allbinary.logic.io.file.directory.SubDirectory *)
(* import org.allbinary.logic.string.StringMaker *)
(* import org.allbinary.logic.system.hardware.components.interfaces.CpuInterface *)
(* import org.allbinary.logic.system.hardware.components.interfaces.HardwareComponentInterface *)
(* import org.allbinary.string.CommonLabels *)
(* import org.allbinary.string.CommonSeps *)
(* import org.allbinary.string.CommonStrings *)
(* import org.allbinary.util.BasicArrayList *)

class cpu () =
  object (self)
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable commonStrings : CommonStrings.commonStrings = (Obj.magic 0)
    method commonStrings = commonStrings
    method set_commonStrings value' = commonStrings <- value'
    val mutable cPUFILE : string = ""
    method cPUFILE = cPUFILE
    method set_cPUFILE value' = cPUFILE <- value'
    val mutable cpuHashMap : java_hash_map = (Obj.magic 0)
    method cpuHashMap = cpuHashMap
    method set_cpuHashMap value' = cpuHashMap <- value'
    
    
    

    method init_j1 ((filePath : string)) : unit =
        begin
        let lineNumberReader : Obj.t ref = ref ((Obj.repr (Obj.magic 0))) in ();
        (try
            (self#init_j2 ((Obj.magic !lineNumberReader), filePath))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#oS)) then begin
                ignore ((Obj.magic logUtil)#put ((java_string_of (Obj.repr (((new StringMaker.stringMaker ())#append ("Cpu Data: "))#append ((java_string_of (Obj.repr self)))))), (Obj.magic self), commonStrings#cONSTRUCTOR, e))
            end;
            raise e
        end)
        end
    

    method init : 'any1. 'any1 * string -> unit = fun (lineNumberReader, (filePath : string)) ->
        let lineNumberReader = Obj.repr lineNumberReader in
        let lineNumberReader = ref lineNumberReader in
        begin
        Fun.protect ~finally:(fun () -> 
            if ((Obj.repr ((Obj.magic !lineNumberReader))) != (Obj.repr ((Obj.magic 0)))) then begin
                ignore ((Obj.magic (!lineNumberReader))#close ())
            end
        ) (fun () -> (try
            let fileReader : java_file_reader ref = ref (((new java_file_reader (Obj.repr (filePath))) :> java_file_reader)) in ();
            lineNumberReader := Obj.repr ((new LineNumberReader.lineNumberReader (!fileReader)));
            cpuHashMap <- ((Obj.magic (Allbinary_java_null.java_non_null "StdUtil.getInstance" (java_call_static "StdUtil.getInstance" (Obj.repr ()))))#createHashMap ());
            if ((Obj.repr ((Obj.magic !lineNumberReader))) == (Obj.repr ((Obj.magic 0)))) then begin
                let fileVector : BasicArrayList.basicArrayList ref = ref ((((SubDirectory.getInstance ())#search_j2_String_AbFile (filePath, (Obj.magic (java_call_static "AbFile.createAbFile" (Obj.repr ((Obj.magic (java_call_static "FilePathData.getInstance" (Obj.repr ())))#pATH_START)))))) :> BasicArrayList.basicArrayList)) in ();
                if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#oS)) then begin
                    ignore ((Obj.magic logUtil)#putF ((java_string_of (Obj.repr (((new StringMaker.stringMaker ())#append ("Cpu File BasicArrayList Size: "))#appendint (((!fileVector)#size ()))))), (Obj.magic self), commonStrings#cONSTRUCTOR))
                end;
                if (not ((!fileVector)#isEmpty ())) then begin
                    let file : Obj.t ref = ref ((Obj.repr (Obj.magic ((!fileVector)#get (0))))) in ();
                    lineNumberReader := Obj.repr ((new LineNumberReader.lineNumberReader ((new java_file_reader (Obj.repr (((Obj.magic (!file))#getPath ())))))))
                end
            end;
            if ((Obj.repr ((Obj.magic !lineNumberReader))) != (Obj.repr ((Obj.magic 0)))) then begin
                let nextLine : string ref = ref (((Obj.magic (!lineNumberReader))#readLine ())) in ();
                while ((Obj.repr (!nextLine)) != (Obj.repr ((Obj.magic 0)))) do
                    let index : int ref = ref ((java_string_index_of (!nextLine) (Obj.repr (':')))) in ();
                    if (!index >= 0) then begin
                        let key : string ref = ref ((String.sub (!nextLine) (0) ((!index) - (0)))) in ();
                        let valueIndex : int ref = ref ((!index + 1)) in ();
                        let value : string ref = ref ((String.sub (!nextLine) (!valueIndex) (((String.length (!nextLine))) - (!valueIndex)))) in ();
                        if ((java_string_index_of (!key) (Obj.repr ((java_string_of (Obj.repr (CpuInfo.get_pROCESSOR ())))))) >= 0) then begin
                            ignore (cpuHashMap#put ((CpuInfo.get_pROCESSOR ()), !value))
                        end;
                        if ((java_string_index_of (!key) (Obj.repr ((java_string_of (Obj.repr (CpuInfo.get_vENDORID ())))))) >= 0) then begin
                            ignore (cpuHashMap#put ((CpuInfo.get_vENDORID ()), !value))
                        end;
                        if ((java_string_index_of (!key) (Obj.repr ((java_string_of (Obj.repr (CpuInfo.get_cPUFAMILY ())))))) >= 0) then begin
                            ignore (cpuHashMap#put ((CpuInfo.get_cPUFAMILY ()), !value))
                        end;
                        if ((java_string_index_of (!key) (Obj.repr ((java_string_of (Obj.repr (CpuInfo.get_mODEL ())))))) >= 0) then begin
                            ignore (cpuHashMap#put ((CpuInfo.get_mODEL ()), !value))
                        end;
                        if ((java_string_index_of (!key) (Obj.repr ((java_string_of (Obj.repr (CpuInfo.get_mODELNAME ())))))) >= 0) then begin
                            ignore (cpuHashMap#put ((CpuInfo.get_mODELNAME ()), !value))
                        end;
                        if ((java_string_index_of (!key) (Obj.repr ((java_string_of (Obj.repr (CpuInfo.get_sTEPPING ())))))) >= 0) then begin
                            ignore (cpuHashMap#put ((CpuInfo.get_sTEPPING ()), !value))
                        end;
                        if ((java_string_index_of (!key) (Obj.repr ((java_string_of (Obj.repr (CpuInfo.get_cPUMHZ ())))))) >= 0) then begin
                            ignore (cpuHashMap#put ((CpuInfo.get_cPUMHZ ()), !value))
                        end;
                        if ((java_string_index_of (!key) (Obj.repr ((java_string_of (Obj.repr (CpuInfo.get_cACHESIZE ())))))) >= 0) then begin
                            ignore (cpuHashMap#put ((CpuInfo.get_cACHESIZE ()), !value))
                        end
                    end;
                    nextLine := ((Obj.magic (!lineNumberReader))#readLine ())
                done
            end
        with exception_value -> raise exception_value))
        end [@@warning "-20"]

    method init_j2 : 'any1. 'any1 * string -> unit = fun (lineNumberReader, (filePath : string)) ->
        let lineNumberReader = Obj.repr lineNumberReader in
        let lineNumberReader = ref lineNumberReader in
        begin
        Fun.protect ~finally:(fun () -> 
            if ((Obj.repr ((Obj.magic !lineNumberReader))) != (Obj.repr ((Obj.magic 0)))) then begin
                ignore ((Obj.magic (!lineNumberReader))#close ())
            end
        ) (fun () -> (try
            let fileReader : java_file_reader ref = ref (((new java_file_reader (Obj.repr (filePath))) :> java_file_reader)) in ();
            lineNumberReader := Obj.repr ((new LineNumberReader.lineNumberReader (!fileReader)));
            cpuHashMap <- ((Obj.magic (Allbinary_java_null.java_non_null "StdUtil.getInstance" (java_call_static "StdUtil.getInstance" (Obj.repr ()))))#createHashMap ());
            if ((Obj.repr ((Obj.magic !lineNumberReader))) == (Obj.repr ((Obj.magic 0)))) then begin
                let fileVector : BasicArrayList.basicArrayList ref = ref ((((SubDirectory.getInstance ())#search_j2_String_AbFile (filePath, (Obj.magic (java_call_static "AbFile.createAbFile" (Obj.repr ((Obj.magic (java_call_static "FilePathData.getInstance" (Obj.repr ())))#pATH_START)))))) :> BasicArrayList.basicArrayList)) in ();
                if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#oS)) then begin
                    ignore ((Obj.magic logUtil)#putF ((java_string_of (Obj.repr (((new StringMaker.stringMaker ())#append ("Cpu File BasicArrayList Size: "))#appendint (((!fileVector)#size ()))))), (Obj.magic self), commonStrings#cONSTRUCTOR))
                end;
                if (not ((!fileVector)#isEmpty ())) then begin
                    let file : Obj.t ref = ref ((Obj.repr (Obj.magic ((!fileVector)#get (0))))) in ();
                    lineNumberReader := Obj.repr ((new LineNumberReader.lineNumberReader ((new java_file_reader (Obj.repr (((Obj.magic (!file))#getPath ())))))))
                end
            end;
            if ((Obj.repr ((Obj.magic !lineNumberReader))) != (Obj.repr ((Obj.magic 0)))) then begin
                let nextLine : string ref = ref (((Obj.magic (!lineNumberReader))#readLine ())) in ();
                while ((Obj.repr (!nextLine)) != (Obj.repr ((Obj.magic 0)))) do
                    let index : int ref = ref ((java_string_index_of (!nextLine) (Obj.repr (':')))) in ();
                    if (!index >= 0) then begin
                        let key : string ref = ref ((String.sub (!nextLine) (0) ((!index) - (0)))) in ();
                        let valueIndex : int ref = ref ((!index + 1)) in ();
                        let value : string ref = ref ((String.sub (!nextLine) (!valueIndex) (((String.length (!nextLine))) - (!valueIndex)))) in ();
                        if ((java_string_index_of (!key) (Obj.repr ((java_string_of (Obj.repr (CpuInfo.get_pROCESSOR ())))))) >= 0) then begin
                            ignore (cpuHashMap#put ((CpuInfo.get_pROCESSOR ()), !value))
                        end;
                        if ((java_string_index_of (!key) (Obj.repr ((java_string_of (Obj.repr (CpuInfo.get_vENDORID ())))))) >= 0) then begin
                            ignore (cpuHashMap#put ((CpuInfo.get_vENDORID ()), !value))
                        end;
                        if ((java_string_index_of (!key) (Obj.repr ((java_string_of (Obj.repr (CpuInfo.get_cPUFAMILY ())))))) >= 0) then begin
                            ignore (cpuHashMap#put ((CpuInfo.get_cPUFAMILY ()), !value))
                        end;
                        if ((java_string_index_of (!key) (Obj.repr ((java_string_of (Obj.repr (CpuInfo.get_mODEL ())))))) >= 0) then begin
                            ignore (cpuHashMap#put ((CpuInfo.get_mODEL ()), !value))
                        end;
                        if ((java_string_index_of (!key) (Obj.repr ((java_string_of (Obj.repr (CpuInfo.get_mODELNAME ())))))) >= 0) then begin
                            ignore (cpuHashMap#put ((CpuInfo.get_mODELNAME ()), !value))
                        end;
                        if ((java_string_index_of (!key) (Obj.repr ((java_string_of (Obj.repr (CpuInfo.get_sTEPPING ())))))) >= 0) then begin
                            ignore (cpuHashMap#put ((CpuInfo.get_sTEPPING ()), !value))
                        end;
                        if ((java_string_index_of (!key) (Obj.repr ((java_string_of (Obj.repr (CpuInfo.get_cPUMHZ ())))))) >= 0) then begin
                            ignore (cpuHashMap#put ((CpuInfo.get_cPUMHZ ()), !value))
                        end;
                        if ((java_string_index_of (!key) (Obj.repr ((java_string_of (Obj.repr (CpuInfo.get_cACHESIZE ())))))) >= 0) then begin
                            ignore (cpuHashMap#put ((CpuInfo.get_cACHESIZE ()), !value))
                        end
                    end;
                    nextLine := ((Obj.magic (!lineNumberReader))#readLine ())
                done
            end
        with exception_value -> raise exception_value))
        end [@@warning "-20"]
    

    method getProcessor () : string =
        begin
        (Obj.magic (cpuHashMap#get ((CpuInfo.get_pROCESSOR ()))))
        end
    

    method getVendorId () : string =
        begin
        (Obj.magic (cpuHashMap#get ((CpuInfo.get_vENDORID ()))))
        end
    

    method getCpuFamily () : string =
        begin
        (Obj.magic (cpuHashMap#get ((CpuInfo.get_cPUFAMILY ()))))
        end
    

    method getModel () : string =
        begin
        (Obj.magic (cpuHashMap#get ((CpuInfo.get_mODEL ()))))
        end
    

    method getModelName () : string =
        begin
        (Obj.magic (cpuHashMap#get ((CpuInfo.get_mODELNAME ()))))
        end
    

    method getStepping () : string =
        begin
        (Obj.magic (cpuHashMap#get ((CpuInfo.get_sTEPPING ()))))
        end
    

    method getCpuSpeed () : string =
        begin
        (Obj.magic (cpuHashMap#get ((CpuInfo.get_cPUMHZ ()))))
        end
    

    method getCacheSize () : string =
        begin
        (Obj.magic (cpuHashMap#get ((CpuInfo.get_cACHESIZE ()))))
        end
    

    method compareTo : 'any1. 'any1 -> bool = fun (_cpuInterface) ->
        begin
        true
        end [@@warning "-20"]

    method compareTo_j1_CpuInterface : 'any1. 'any1 -> bool = fun (_cpuInterface) ->
        begin
        true
        end [@@warning "-20"]
    

    method compareTo_j1_HardwareComponentInterface : 'any1. 'any1 -> bool = fun (_componentInterface) ->
        begin
        true
        end [@@warning "-20"]
    

    method toString () : string =
        begin
        let commonLabels : CommonLabels.commonLabels ref = ref (((CommonLabels.getInstance ()) :> CommonLabels.commonLabels)) in ();
        let commonSeps : CommonSeps.commonSeps ref = ref (((CommonSeps.getInstance ()) :> CommonSeps.commonSeps)) in ();
        let stringMaker : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
        ignore ((((!stringMaker)#append ((java_string_of (Obj.repr (CpuInfo.get_pROCESSOR ())))))#append ((!commonLabels)#cOLON_SEP))#append ((self#getProcessor ())));
        ignore ((!stringMaker)#append ((!commonSeps)#nEW_LINE));
        ignore ((((!stringMaker)#append ((java_string_of (Obj.repr (CpuInfo.get_vENDORID ())))))#append ((!commonLabels)#cOLON_SEP))#append ((self#getVendorId ())));
        ignore ((!stringMaker)#append ((!commonSeps)#nEW_LINE));
        ignore ((((!stringMaker)#append ((java_string_of (Obj.repr (CpuInfo.get_cPUFAMILY ())))))#append ((!commonLabels)#cOLON_SEP))#append ((self#getCpuFamily ())));
        ignore ((!stringMaker)#append ((!commonSeps)#nEW_LINE));
        ignore ((((!stringMaker)#append ((java_string_of (Obj.repr (CpuInfo.get_mODEL ())))))#append ((!commonLabels)#cOLON_SEP))#append ((self#getModel ())));
        ignore ((!stringMaker)#append ((!commonSeps)#nEW_LINE));
        ignore ((((!stringMaker)#append ((java_string_of (Obj.repr (CpuInfo.get_mODELNAME ())))))#append ((!commonLabels)#cOLON_SEP))#append ((self#getModelName ())));
        ignore ((!stringMaker)#append ((!commonSeps)#nEW_LINE));
        ignore ((((!stringMaker)#append ((java_string_of (Obj.repr (CpuInfo.get_sTEPPING ())))))#append ((!commonLabels)#cOLON_SEP))#append ((self#getStepping ())));
        ignore ((!stringMaker)#append ((!commonSeps)#nEW_LINE));
        ignore ((((!stringMaker)#append ((java_string_of (Obj.repr (CpuInfo.get_cPUMHZ ())))))#append ((!commonLabels)#cOLON_SEP))#append ((self#getCpuSpeed ())));
        ignore ((!stringMaker)#append ((!commonSeps)#nEW_LINE));
        ignore ((((!stringMaker)#append ((java_string_of (Obj.repr (CpuInfo.get_cACHESIZE ())))))#append ((!commonLabels)#cOLON_SEP))#append ((self#getCacheSize ())));
        (java_string_of (Obj.repr (!stringMaker)))
        end

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        commonStrings <- ((CommonStrings.getInstance ()) :> CommonStrings.commonStrings);
        cPUFILE <- "/proc/cpuinfo";
        ();
        (self#init_j1 (cPUFILE))
      end
    method jvmBinaryClassName () = "org.allbinary.logic.system.hardware.components.linux.Cpu"
  end [@@warning "-20"]
(* Java overloaded constructors: an OCaml class has one constructor *)
let jinit_cpu_1 (jself : Obj.t) ((filePath : string)) : unit =
  let self : cpu = Obj.magic jself in
        (self#init_j1 (filePath));
  ignore self [@@warning "-26-27"]
let () = java_register_constructor "Cpu" (fun arguments -> Obj.repr (new cpu (Obj.obj arguments)))
let rec new_cpu_1 ((filePath : string)) =
  let self = new cpu () in
        (self#init_j1 (filePath));
  self
let () = java_register_constructor "Cpu:1" (fun arguments -> Obj.repr (new_cpu_1 (Obj.obj arguments)))


