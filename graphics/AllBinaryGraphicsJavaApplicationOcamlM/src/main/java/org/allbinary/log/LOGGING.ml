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
(* package org.allbinary.log *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.util.BasicArrayList *)
(* import org.allbinary.util.BasicArrayListD *)
(* import org.allbinary.logic.StdUtil *)

let logging_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_logging : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !logging_cell with Lazy.Undefined -> java_null)
let set_logging value' = logging_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "LOGGING.get_logging" (fun _ -> Obj.repr (get_logging ()))
let () = java_register_static "LOGGING.set_logging" (fun value' -> set_logging value'; Obj.repr ())
let gRAPHICSPAINT_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_gRAPHICSPAINT : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !gRAPHICSPAINT_cell with Lazy.Undefined -> java_null)
let set_gRAPHICSPAINT value' = gRAPHICSPAINT_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "LOGGING.get_gRAPHICSPAINT" (fun _ -> Obj.repr (get_gRAPHICSPAINT ()))
let () = java_register_static "LOGGING.set_gRAPHICSPAINT" (fun value' -> set_gRAPHICSPAINT value'; Obj.repr ())
let gRAPHICSCREATION_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_gRAPHICSCREATION : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !gRAPHICSCREATION_cell with Lazy.Undefined -> java_null)
let set_gRAPHICSCREATION value' = gRAPHICSCREATION_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "LOGGING.get_gRAPHICSCREATION" (fun _ -> Obj.repr (get_gRAPHICSCREATION ()))
let () = java_register_static "LOGGING.set_gRAPHICSCREATION" (fun value' -> set_gRAPHICSCREATION value'; Obj.repr ())
let gRAPHICSDELETION_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_gRAPHICSDELETION : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !gRAPHICSDELETION_cell with Lazy.Undefined -> java_null)
let set_gRAPHICSDELETION value' = gRAPHICSDELETION_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "LOGGING.get_gRAPHICSDELETION" (fun _ -> Obj.repr (get_gRAPHICSDELETION ()))
let () = java_register_static "LOGGING.set_gRAPHICSDELETION" (fun value' -> set_gRAPHICSDELETION value'; Obj.repr ())
let lOADINGERROR_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_lOADINGERROR : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !lOADINGERROR_cell with Lazy.Undefined -> java_null)
let set_lOADINGERROR value' = lOADINGERROR_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "LOGGING.get_lOADINGERROR" (fun _ -> Obj.repr (get_lOADINGERROR ()))
let () = java_register_static "LOGGING.set_lOADINGERROR" (fun value' -> set_lOADINGERROR value'; Obj.repr ())
let mENUEVENT_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_mENUEVENT : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !mENUEVENT_cell with Lazy.Undefined -> java_null)
let set_mENUEVENT value' = mENUEVENT_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "LOGGING.get_mENUEVENT" (fun _ -> Obj.repr (get_mENUEVENT ()))
let () = java_register_static "LOGGING.set_mENUEVENT" (fun value' -> set_mENUEVENT value'; Obj.repr ())
let mOUSEEVENT_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_mOUSEEVENT : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !mOUSEEVENT_cell with Lazy.Undefined -> java_null)
let set_mOUSEEVENT value' = mOUSEEVENT_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "LOGGING.get_mOUSEEVENT" (fun _ -> Obj.repr (get_mOUSEEVENT ()))
let () = java_register_static "LOGGING.set_mOUSEEVENT" (fun value' -> set_mOUSEEVENT value'; Obj.repr ())
let kEYEVENT_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_kEYEVENT : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !kEYEVENT_cell with Lazy.Undefined -> java_null)
let set_kEYEVENT value' = kEYEVENT_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "LOGGING.get_kEYEVENT" (fun _ -> Obj.repr (get_kEYEVENT ()))
let () = java_register_static "LOGGING.set_kEYEVENT" (fun value' -> set_kEYEVENT value'; Obj.repr ())
let aCTIONEVENT_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_aCTIONEVENT : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !aCTIONEVENT_cell with Lazy.Undefined -> java_null)
let set_aCTIONEVENT value' = aCTIONEVENT_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "LOGGING.get_aCTIONEVENT" (fun _ -> Obj.repr (get_aCTIONEVENT ()))
let () = java_register_static "LOGGING.set_aCTIONEVENT" (fun value' -> set_aCTIONEVENT value'; Obj.repr ())
let aDJUSTMENTEVENT_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_aDJUSTMENTEVENT : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !aDJUSTMENTEVENT_cell with Lazy.Undefined -> java_null)
let set_aDJUSTMENTEVENT value' = aDJUSTMENTEVENT_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "LOGGING.get_aDJUSTMENTEVENT" (fun _ -> Obj.repr (get_aDJUSTMENTEVENT ()))
let () = java_register_static "LOGGING.set_aDJUSTMENTEVENT" (fun value' -> set_aDJUSTMENTEVENT value'; Obj.repr ())
let cOMPONENTEVENT_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_cOMPONENTEVENT : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !cOMPONENTEVENT_cell with Lazy.Undefined -> java_null)
let set_cOMPONENTEVENT value' = cOMPONENTEVENT_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "LOGGING.get_cOMPONENTEVENT" (fun _ -> Obj.repr (get_cOMPONENTEVENT ()))
let () = java_register_static "LOGGING.set_cOMPONENTEVENT" (fun value' -> set_cOMPONENTEVENT value'; Obj.repr ())
let cONTAINEREVENT_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_cONTAINEREVENT : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !cONTAINEREVENT_cell with Lazy.Undefined -> java_null)
let set_cONTAINEREVENT value' = cONTAINEREVENT_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "LOGGING.get_cONTAINEREVENT" (fun _ -> Obj.repr (get_cONTAINEREVENT ()))
let () = java_register_static "LOGGING.set_cONTAINEREVENT" (fun value' -> set_cONTAINEREVENT value'; Obj.repr ())
let fOCUSEVENT_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_fOCUSEVENT : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !fOCUSEVENT_cell with Lazy.Undefined -> java_null)
let set_fOCUSEVENT value' = fOCUSEVENT_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "LOGGING.get_fOCUSEVENT" (fun _ -> Obj.repr (get_fOCUSEVENT ()))
let () = java_register_static "LOGGING.set_fOCUSEVENT" (fun value' -> set_fOCUSEVENT value'; Obj.repr ())
let hIERARCHYEVENT_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_hIERARCHYEVENT : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !hIERARCHYEVENT_cell with Lazy.Undefined -> java_null)
let set_hIERARCHYEVENT value' = hIERARCHYEVENT_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "LOGGING.get_hIERARCHYEVENT" (fun _ -> Obj.repr (get_hIERARCHYEVENT ()))
let () = java_register_static "LOGGING.set_hIERARCHYEVENT" (fun value' -> set_hIERARCHYEVENT value'; Obj.repr ())
let iNPUTEVENT_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_iNPUTEVENT : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !iNPUTEVENT_cell with Lazy.Undefined -> java_null)
let set_iNPUTEVENT value' = iNPUTEVENT_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "LOGGING.get_iNPUTEVENT" (fun _ -> Obj.repr (get_iNPUTEVENT ()))
let () = java_register_static "LOGGING.set_iNPUTEVENT" (fun value' -> set_iNPUTEVENT value'; Obj.repr ())
let iNVOCATIONEVENT_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_iNVOCATIONEVENT : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !iNVOCATIONEVENT_cell with Lazy.Undefined -> java_null)
let set_iNVOCATIONEVENT value' = iNVOCATIONEVENT_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "LOGGING.get_iNVOCATIONEVENT" (fun _ -> Obj.repr (get_iNVOCATIONEVENT ()))
let () = java_register_static "LOGGING.set_iNVOCATIONEVENT" (fun value' -> set_iNVOCATIONEVENT value'; Obj.repr ())
let iTEMEVENT_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_iTEMEVENT : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !iTEMEVENT_cell with Lazy.Undefined -> java_null)
let set_iTEMEVENT value' = iTEMEVENT_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "LOGGING.get_iTEMEVENT" (fun _ -> Obj.repr (get_iTEMEVENT ()))
let () = java_register_static "LOGGING.set_iTEMEVENT" (fun value' -> set_iTEMEVENT value'; Obj.repr ())
let pAINTEVENT_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_pAINTEVENT : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !pAINTEVENT_cell with Lazy.Undefined -> java_null)
let set_pAINTEVENT value' = pAINTEVENT_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "LOGGING.get_pAINTEVENT" (fun _ -> Obj.repr (get_pAINTEVENT ()))
let () = java_register_static "LOGGING.set_pAINTEVENT" (fun value' -> set_pAINTEVENT value'; Obj.repr ())
let tEXTEVENT_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_tEXTEVENT : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !tEXTEVENT_cell with Lazy.Undefined -> java_null)
let set_tEXTEVENT value' = tEXTEVENT_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "LOGGING.get_tEXTEVENT" (fun _ -> Obj.repr (get_tEXTEVENT ()))
let () = java_register_static "LOGGING.set_tEXTEVENT" (fun value' -> set_tEXTEVENT value'; Obj.repr ())
let wINDOWEVENT_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_wINDOWEVENT : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !wINDOWEVENT_cell with Lazy.Undefined -> java_null)
let set_wINDOWEVENT value' = wINDOWEVENT_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "LOGGING.get_wINDOWEVENT" (fun _ -> Obj.repr (get_wINDOWEVENT ()))
let () = java_register_static "LOGGING.set_wINDOWEVENT" (fun value' -> set_wINDOWEVENT value'; Obj.repr ())
class lOGGING ((value : string)) =
  object
    val mutable name : string = ""
    method name = name
    method set_name value' = name <- value'
    
    

    method toString () : string =
        begin
        name
        end

    initializer
      begin
        ();
        name <- value;
        ignore ((Obj.obj (get_logging ()) : BasicArrayList.basicArrayList)#add (value))
      end
    method jvmBinaryClassName () = "org.allbinary.log.LOGGING"
  end
let () = java_register_constructor "LOGGING" (fun arguments -> Obj.repr (new lOGGING (Obj.obj arguments)))

let contains : 'any1. 'any1 -> bool = fun (logType) ->
        let logType = Obj.repr logType in
        begin
        ((Obj.obj (get_logging ()) : BasicArrayList.basicArrayList)#contains ((java_string_of (Obj.repr (Obj.magic logType)))))
        end [@@warning "-20"]
let () = java_register_static "LOGGING.contains" (fun arguments -> Obj.repr (contains (Obj.obj arguments)))

let () = logging_cell := lazy (Obj.repr ((new BasicArrayListD.basicArrayListD ())))

let () = gRAPHICSPAINT_cell := lazy (Obj.repr ((new lOGGING ("Graphics Paint"))))

let () = gRAPHICSCREATION_cell := lazy (Obj.repr ((new lOGGING ("Graphics Creation"))))

let () = gRAPHICSDELETION_cell := lazy (Obj.repr ((new lOGGING ("Graphics Deletion"))))

let () = lOADINGERROR_cell := lazy (Obj.repr ((new lOGGING ("Loading Error"))))

let () = mENUEVENT_cell := lazy (Obj.repr ((new lOGGING ("Menu Action Event"))))

let () = mOUSEEVENT_cell := lazy (Obj.repr ((new lOGGING ("Mouse Action Event"))))

let () = kEYEVENT_cell := lazy (Obj.repr ((new lOGGING ("Keyboard Action Event"))))

let () = aCTIONEVENT_cell := lazy (Obj.repr ((new lOGGING ("Action Event"))))

let () = aDJUSTMENTEVENT_cell := lazy (Obj.repr ((new lOGGING ("Adjustment Action Event"))))

let () = cOMPONENTEVENT_cell := lazy (Obj.repr ((new lOGGING ("Component Action Event"))))

let () = cONTAINEREVENT_cell := lazy (Obj.repr ((new lOGGING ("Container Action Event"))))

let () = fOCUSEVENT_cell := lazy (Obj.repr ((new lOGGING ("Focus Action Event"))))

let () = hIERARCHYEVENT_cell := lazy (Obj.repr ((new lOGGING ("Hierarchy Action Event"))))

let () = iNPUTEVENT_cell := lazy (Obj.repr ((new lOGGING ("Input Action Event"))))

let () = iNVOCATIONEVENT_cell := lazy (Obj.repr ((new lOGGING ("Invocation Action Event"))))

let () = iTEMEVENT_cell := lazy (Obj.repr ((new lOGGING ("Item Action Event"))))

let () = pAINTEVENT_cell := lazy (Obj.repr ((new lOGGING ("Paint Action Event"))))

let () = tEXTEVENT_cell := lazy (Obj.repr ((new lOGGING ("Text Action Event"))))

let () = wINDOWEVENT_cell := lazy (Obj.repr ((new lOGGING ("Window Action Event"))))


