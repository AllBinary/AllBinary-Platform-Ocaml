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
(* package org.allbinary.business.user.commerce.inventory.item.download *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.util.Calendar *)
(* import java.util.HashMap *)
(* import org.allbinary.util.BasicArrayList *)
(* import org.allbinary.util.BasicArrayListD *)
(* import org.allbinary.business.entry.EntryData *)
(* import org.allbinary.business.user.commerce.inventory.item.BasicItemData *)
(* import org.allbinary.data.generator.ProductIdGenerator *)
(* import org.allbinary.logic.StdUtil *)
(* import org.allbinary.logic.string.StringUtil *)
(* import org.allbinary.logic.string.StringValidationUtil *)
(* import org.allbinary.time.TimeUtil *)

let jskip_downloadableItem : bool ref = ref false
class downloadableItem () =
  object (self)
    val mutable id : string = ""
    method id = id
    method set_id value' = id <- value'
    val mutable basicItemId : string = ""
    method basicItemId = basicItemId
    method set_basicItemId value' = basicItemId <- value'
    val mutable enabled : string = ""
    method enabled = enabled
    method set_enabled value' = enabled <- value'
    val mutable system : string = ""
    method system = system
    method set_system value' = system <- value'
    val mutable platform : string = ""
    method platform = platform
    method set_platform value' = platform <- value'
    val mutable specialName : string = ""
    method specialName = specialName
    method set_specialName value' = specialName <- value'
    val mutable version : string = ""
    method version = version
    method set_version value' = version <- value'
    val mutable changes : string = ""
    method changes = changes
    method set_changes value' = changes <- value'
    val mutable licenseFile : string = ""
    method licenseFile = licenseFile
    method set_licenseFile value' = licenseFile <- value'
    val mutable file : string = ""
    method file = file
    method set_file value' = file <- value'
    val mutable size : int = (Obj.magic 0)
    method size = size
    method set_size value' = size <- value'
    val mutable validTime : int = (Obj.magic 0)
    method validTime = validTime
    method set_validTime value' = validTime <- value'
    val mutable retries : string = ""
    method retries = retries
    method set_retries value' = retries <- value'
    
    
    

    method toVector : 'return. unit -> 'return = fun () ->
        begin
        let calendar : java_calendar ref = ref (((java_calendar_get_instance ()) :> java_calendar)) in ();
        let time : string ref = ref ((string_of_int (Obj.obj (java_new "Long" (Obj.repr (((!calendar)#getTimeInMillis ()))))))) in ();
        let values : BasicArrayList.basicArrayList ref = ref (((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList)) in ();
        ignore ((!values)#add ((self#getId ())));
        ignore ((!values)#add (basicItemId));
        ignore ((!values)#add (enabled));
        ignore ((!values)#add ((self#getSpecialName ())));
        ignore ((!values)#add ((self#getVersion ())));
        ignore ((!values)#add ((self#getChanges ())));
        ignore ((!values)#add ((self#getSystem ())));
        ignore ((!values)#add ((self#getPlatform ())));
        ignore ((!values)#add ((self#getLicenseFile ())));
        ignore ((!values)#add ((self#getFile ())));
        ignore ((!values)#add ((string_of_int (self#getSize ()))));
        ignore ((!values)#add ((string_of_int (self#getValidTime ()))));
        ignore ((!values)#add ((self#getRetries ())));
        ignore ((!values)#add (!time));
        ignore ((!values)#add (!time));
        (Obj.magic (!values))
        end
    

    method toHashMap () : java_hash_map =
        begin
        let values : java_hash_map ref = ref ((((Obj.magic (java_call_static "StdUtil.getInstance" (Obj.repr ())))#createHashMap ()) :> java_hash_map)) in ();
        ignore ((!values)#put ((DownloadItemData.get_iD ()), (self#getId ())));
        ignore ((!values)#put ((BasicItemData.getInstance ())#iD, basicItemId));
        ignore ((!values)#put ((EntryData.getInstance ())#eNABLE, enabled));
        ignore ((!values)#put ((DownloadItemData.get_sYSTEM ()), (self#getSystem ())));
        ignore ((!values)#put ((DownloadItemData.get_pLATFORM ()), (self#getPlatform ())));
        ignore ((!values)#put ((DownloadItemData.get_sPECIAL_NAME ()), (self#getSpecialName ())));
        ignore ((!values)#put ((DownloadItemData.get_vERSION ()), (self#getVersion ())));
        ignore ((!values)#put ((DownloadItemData.get_cHANGES ()), (self#getChanges ())));
        ignore ((!values)#put ((DownloadItemData.get_lICENSE_FILE ()), (self#getLicenseFile ())));
        ignore ((!values)#put ((DownloadItemData.get_fILE ()), (self#getFile ())));
        ignore ((!values)#put ((DownloadItemData.get_sIZE ()), (string_of_int (self#getSize ()))));
        ignore ((!values)#put ((DownloadItemData.get_vALID_TIME ()), (string_of_int (self#getValidTime ()))));
        ignore ((!values)#put ((DownloadItemData.get_rETRIES ()), (self#getRetries ())));
        let calendar : java_calendar ref = ref (((java_calendar_get_instance ()) :> java_calendar)) in ();
        let time : string ref = ref ((Obj.obj (java_new "String" (Obj.repr ((string_of_int (Obj.obj (java_new "Long" (Obj.repr (((!calendar)#getTimeInMillis ()))))))))))) in ();
        ignore ((!values)#put ((EntryData.getInstance ())#lASTMODIFIED, !time));
        (!values :> java_hash_map)
        end
    

    method getId () : string =
        begin
        id
        end
    

    method getSystem () : string =
        begin
        system
        end
    

    method getPlatform () : string =
        begin
        platform
        end
    

    method getSpecialName () : string =
        begin
        specialName
        end
    

    method getVersion () : string =
        begin
        version
        end
    

    method getChanges () : string =
        begin
        changes
        end
    

    method getLicenseFile () : string =
        begin
        licenseFile
        end
    

    method getFile () : string =
        begin
        file
        end
    

    method getSize () : int =
        begin
        size
        end
    

    method getValidTime () : int =
        begin
        validTime
        end
    

    method getRetries () : string =
        begin
        retries
        end

    initializer
      begin
        let jskip = !jskip_downloadableItem in jskip_downloadableItem := false;
        ();
        ();
        ();
        ();
        ();
        ();
        ();
        ();
        ();
        ();
        ();
        ();
        ();
        ();
        if not jskip then begin ()
        end
      end
  end
(* Java overloaded constructors: an OCaml class has one constructor *)
let jinit_downloadableItem_1_String (jself : Obj.t) ((id_arg : string)) : unit =
  let self : downloadableItem = Obj.magic jself in
        let eMPTY_STRING : string ref = ref ((StringUtil.getInstance ())#eMPTY_STRING) in ();
        self#set_id (((new ProductIdGenerator.productIdGenerator ())#getNext ()));
        self#set_basicItemId (id_arg);
        self#set_enabled ((EntryData.getInstance ())#yES);
        self#set_system ("Java");
        self#set_platform ("Android");
        self#set_specialName (!eMPTY_STRING);
        self#set_version (!eMPTY_STRING);
        self#set_changes (!eMPTY_STRING);
        self#set_licenseFile (!eMPTY_STRING);
        self#set_file (!eMPTY_STRING);
        self#set_size ((0));
        self#set_validTime ((0));
        self#set_retries (!eMPTY_STRING);
  ignore self [@@warning "-26-27-32"]
let jinit_downloadableItem_1_HashMap (jself : Obj.t) ((hashMap : java_hash_map)) : unit =
  let self : downloadableItem = Obj.magic jself in
        self#set_id ((Obj.magic (hashMap#get ((DownloadItemData.get_iD ())))));
        self#set_basicItemId ((Obj.magic (hashMap#get ((BasicItemData.getInstance ())#iD))));
        self#set_enabled ((Obj.magic (hashMap#get ((EntryData.getInstance ())#eNABLE))));
        self#set_system ((Obj.magic (hashMap#get ((DownloadItemData.get_sYSTEM ())))));
        self#set_platform ((Obj.magic (hashMap#get ((DownloadItemData.get_pLATFORM ())))));
        self#set_specialName ((Obj.magic (hashMap#get ((DownloadItemData.get_sPECIAL_NAME ())))));
        self#set_version ((Obj.magic (hashMap#get ((DownloadItemData.get_vERSION ())))));
        self#set_changes ((Obj.magic (hashMap#get ((DownloadItemData.get_cHANGES ())))));
        self#set_licenseFile ((Obj.magic (hashMap#get ((DownloadItemData.get_lICENSE_FILE ())))));
        self#set_file ((Obj.magic (hashMap#get ((DownloadItemData.get_fILE ())))));
        let value : string ref = ref ((Obj.magic (hashMap#get ((DownloadItemData.get_sIZE ()))))) in ();
        if (not ((StringValidationUtil.getInstance ())#isEmpty (!value))) then begin
            self#set_size ((int_of_string (Stdlib.String.trim (!value))))
        end else begin
            self#set_size ((Obj.obj (java_new "Long" (Obj.repr (0)))))
        end;
        let validTime_arg : string ref = ref ((Obj.magic (hashMap#get ((DownloadItemData.get_vALID_TIME ()))))) in ();
        if (not ((StringValidationUtil.getInstance ())#isEmpty (!validTime_arg))) then begin
            self#set_validTime ((int_of_string (Stdlib.String.trim (!validTime_arg))))
        end else begin
            let totalYears : string ref = ref ((Obj.magic (hashMap#get ((DownloadItemData.get_vALID_TIME_YEARS ()))))) in ();
            let totalMonths : string ref = ref ((Obj.magic (hashMap#get ((DownloadItemData.get_vALID_TIME_MONTHS ()))))) in ();
            let totalDays : string ref = ref ((Obj.magic (hashMap#get ((DownloadItemData.get_vALID_TIME_DAYS ()))))) in ();
            let totalHours : string ref = ref ((Obj.magic (hashMap#get ((DownloadItemData.get_vALID_TIME_HOURS ()))))) in ();
            let totalMinutes : string ref = ref ((Obj.magic (hashMap#get ((DownloadItemData.get_vALID_TIME_MINUTES ()))))) in ();
            let totalSeconds : string ref = ref ((Obj.magic (hashMap#get ((DownloadItemData.get_vALID_TIME_SECONDS ()))))) in ();
            let totalTime : int ref = ref (((TimeUtil.getInstance ())#getTotalTime (!totalYears, !totalMonths, !totalDays, !totalHours, !totalMinutes, !totalSeconds))) in ();
            self#set_validTime ((Obj.obj (java_new "Long" (Obj.repr (!totalTime)))))
        end;
        self#set_retries ((Obj.magic (hashMap#get ((DownloadItemData.get_rETRIES ())))));
  ignore self [@@warning "-26-27-32"]
let () = java_register_constructor "DownloadableItem" (fun arguments -> Obj.repr (new downloadableItem (Obj.obj arguments)))
let new_downloadableItem_1_String ((id_arg : string)) =
  let self = new downloadableItem () in
        let eMPTY_STRING : string ref = ref ((StringUtil.getInstance ())#eMPTY_STRING) in ();
        self#set_id (((new ProductIdGenerator.productIdGenerator ())#getNext ()));
        self#set_basicItemId (id_arg);
        self#set_enabled ((EntryData.getInstance ())#yES);
        self#set_system ("Java");
        self#set_platform ("Android");
        self#set_specialName (!eMPTY_STRING);
        self#set_version (!eMPTY_STRING);
        self#set_changes (!eMPTY_STRING);
        self#set_licenseFile (!eMPTY_STRING);
        self#set_file (!eMPTY_STRING);
        self#set_size ((0));
        self#set_validTime ((0));
        self#set_retries (!eMPTY_STRING);
  self [@@warning "-26-27"]
let new_downloadableItem_1_HashMap ((hashMap : java_hash_map)) =
  let self = new downloadableItem () in
        self#set_id ((Obj.magic (hashMap#get ((DownloadItemData.get_iD ())))));
        self#set_basicItemId ((Obj.magic (hashMap#get ((BasicItemData.getInstance ())#iD))));
        self#set_enabled ((Obj.magic (hashMap#get ((EntryData.getInstance ())#eNABLE))));
        self#set_system ((Obj.magic (hashMap#get ((DownloadItemData.get_sYSTEM ())))));
        self#set_platform ((Obj.magic (hashMap#get ((DownloadItemData.get_pLATFORM ())))));
        self#set_specialName ((Obj.magic (hashMap#get ((DownloadItemData.get_sPECIAL_NAME ())))));
        self#set_version ((Obj.magic (hashMap#get ((DownloadItemData.get_vERSION ())))));
        self#set_changes ((Obj.magic (hashMap#get ((DownloadItemData.get_cHANGES ())))));
        self#set_licenseFile ((Obj.magic (hashMap#get ((DownloadItemData.get_lICENSE_FILE ())))));
        self#set_file ((Obj.magic (hashMap#get ((DownloadItemData.get_fILE ())))));
        let value : string ref = ref ((Obj.magic (hashMap#get ((DownloadItemData.get_sIZE ()))))) in ();
        if (not ((StringValidationUtil.getInstance ())#isEmpty (!value))) then begin
            self#set_size ((int_of_string (Stdlib.String.trim (!value))))
        end else begin
            self#set_size ((Obj.obj (java_new "Long" (Obj.repr (0)))))
        end;
        let validTime_arg : string ref = ref ((Obj.magic (hashMap#get ((DownloadItemData.get_vALID_TIME ()))))) in ();
        if (not ((StringValidationUtil.getInstance ())#isEmpty (!validTime_arg))) then begin
            self#set_validTime ((int_of_string (Stdlib.String.trim (!validTime_arg))))
        end else begin
            let totalYears : string ref = ref ((Obj.magic (hashMap#get ((DownloadItemData.get_vALID_TIME_YEARS ()))))) in ();
            let totalMonths : string ref = ref ((Obj.magic (hashMap#get ((DownloadItemData.get_vALID_TIME_MONTHS ()))))) in ();
            let totalDays : string ref = ref ((Obj.magic (hashMap#get ((DownloadItemData.get_vALID_TIME_DAYS ()))))) in ();
            let totalHours : string ref = ref ((Obj.magic (hashMap#get ((DownloadItemData.get_vALID_TIME_HOURS ()))))) in ();
            let totalMinutes : string ref = ref ((Obj.magic (hashMap#get ((DownloadItemData.get_vALID_TIME_MINUTES ()))))) in ();
            let totalSeconds : string ref = ref ((Obj.magic (hashMap#get ((DownloadItemData.get_vALID_TIME_SECONDS ()))))) in ();
            let totalTime : int ref = ref (((TimeUtil.getInstance ())#getTotalTime (!totalYears, !totalMonths, !totalDays, !totalHours, !totalMinutes, !totalSeconds))) in ();
            self#set_validTime ((Obj.obj (java_new "Long" (Obj.repr (!totalTime)))))
        end;
        self#set_retries ((Obj.magic (hashMap#get ((DownloadItemData.get_rETRIES ())))));
  self [@@warning "-26-27"]


