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
(* package org.allbinary.string *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import jsinterop.annotations.JsType *)
(* import jsinterop.annotations.JsMethod *)
(* import jsinterop.annotations.JsProperty *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "CommonStrings.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "CommonStrings.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class commonStrings () =
  object
    val mutable eMPTY : string = ""
    method eMPTY = eMPTY
    method set_eMPTY value' = eMPTY <- value'
    val mutable cREATE_IMAGE : string = ""
    method cREATE_IMAGE = cREATE_IMAGE
    method set_cREATE_IMAGE value' = cREATE_IMAGE <- value'
    val mutable pLEASE_WAIT : string = ""
    method pLEASE_WAIT = pLEASE_WAIT
    method set_pLEASE_WAIT value' = pLEASE_WAIT <- value'
    val mutable pLEASE_WAIT_FOR_SERVER : string = ""
    method pLEASE_WAIT_FOR_SERVER = pLEASE_WAIT_FOR_SERVER
    method set_pLEASE_WAIT_FOR_SERVER value' = pLEASE_WAIT_FOR_SERVER <- value'
    val mutable pERIODS : string = ""
    method pERIODS = pERIODS
    method set_pERIODS value' = pERIODS <- value'
    val mutable lOADING : string = ""
    method lOADING = lOADING
    method set_lOADING value' = lOADING <- value'
    val mutable cONSTRUCTOR : string = ""
    method cONSTRUCTOR = cONSTRUCTOR
    method set_cONSTRUCTOR value' = cONSTRUCTOR <- value'
    val mutable sTART : string = ""
    method sTART = sTART
    method set_sTART value' = sTART <- value'
    val mutable eND : string = ""
    method eND = eND
    method set_eND value' = eND <- value'
    val mutable eXCEPTION : string = ""
    method eXCEPTION = eXCEPTION
    method set_eXCEPTION value' = eXCEPTION <- value'
    val mutable eXCEPTION_LABEL : string = ""
    method eXCEPTION_LABEL = eXCEPTION_LABEL
    method set_eXCEPTION_LABEL value' = eXCEPTION_LABEL <- value'
    val mutable cLEANUP : string = ""
    method cLEANUP = cLEANUP
    method set_cLEANUP value' = cLEANUP <- value'
    val mutable iNIT : string = ""
    method iNIT = iNIT
    method set_iNIT value' = iNIT <- value'
    val mutable cLOSE : string = ""
    method cLOSE = cLOSE
    method set_cLOSE value' = cLOSE <- value'
    val mutable uP : string = ""
    method uP = uP
    method set_uP value' = uP <- value'
    val mutable dOWN : string = ""
    method dOWN = dOWN
    method set_dOWN value' = dOWN <- value'
    val mutable lEFT : string = ""
    method lEFT = lEFT
    method set_lEFT value' = lEFT <- value'
    val mutable rIGHT : string = ""
    method rIGHT = rIGHT
    method set_rIGHT value' = rIGHT <- value'
    val mutable dIRECTION_NAME : string array = (Obj.magic 0)
    method dIRECTION_NAME = dIRECTION_NAME
    method set_dIRECTION_NAME value' = dIRECTION_NAME <- value'
    val mutable cREATE : string = ""
    method cREATE = cREATE
    method set_cREATE value' = cREATE <- value'
    val mutable rEMOVE : string = ""
    method rEMOVE = rEMOVE
    method set_rEMOVE value' = rEMOVE <- value'
    val mutable uPDATE : string = ""
    method uPDATE = uPDATE
    method set_uPDATE value' = uPDATE <- value'
    val mutable dELETE : string = ""
    method dELETE = dELETE
    method set_dELETE value' = dELETE <- value'
    val mutable delete : string = ""
    method delete = delete
    method set_delete value' = delete <- value'
    val mutable lOAD : string = ""
    method lOAD = lOAD
    method set_lOAD value' = lOAD <- value'
    val mutable sAVE : string = ""
    method sAVE = sAVE
    method set_sAVE value' = sAVE <- value'
    val mutable aDD : string = ""
    method aDD = aDD
    method set_aDD value' = aDD <- value'
    val mutable dROP : string = ""
    method dROP = dROP
    method set_dROP value' = dROP <- value'
    val mutable iNSERT : string = ""
    method iNSERT = iNSERT
    method set_iNSERT value' = iNSERT <- value'
    val mutable vISIT : string = ""
    method vISIT = vISIT
    method set_vISIT value' = vISIT <- value'
    val mutable sTART_METHOD_NAME : string = ""
    method sTART_METHOD_NAME = sTART_METHOD_NAME
    method set_sTART_METHOD_NAME value' = sTART_METHOD_NAME <- value'
    val mutable eND_METHOD_NAME : string = ""
    method eND_METHOD_NAME = eND_METHOD_NAME
    method set_eND_METHOD_NAME value' = eND_METHOD_NAME <- value'
    val mutable gET : string = ""
    method gET = gET
    method set_gET value' = gET <- value'
    val mutable pROCESS : string = ""
    method pROCESS = pROCESS
    method set_pROCESS value' = pROCESS <- value'
    val mutable gET_INSTANCE : string = ""
    method gET_INSTANCE = gET_INSTANCE
    method set_gET_INSTANCE value' = gET_INSTANCE <- value'
    val mutable gET_LIST : string = ""
    method gET_LIST = gET_LIST
    method set_gET_LIST value' = gET_LIST <- value'
    val mutable rUN : string = ""
    method rUN = rUN
    method set_rUN value' = rUN <- value'
    val mutable sTART_RUNNABLE : string = ""
    method sTART_RUNNABLE = sTART_RUNNABLE
    method set_sTART_RUNNABLE value' = sTART_RUNNABLE <- value'
    val mutable rUNNING : string = ""
    method rUNNING = rUNNING
    method set_rUNNING value' = rUNNING <- value'
    val mutable eND_RUNNABLE : string = ""
    method eND_RUNNABLE = eND_RUNNABLE
    method set_eND_RUNNABLE value' = eND_RUNNABLE <- value'
    val mutable dISABLE : string = ""
    method dISABLE = dISABLE
    method set_dISABLE value' = dISABLE <- value'
    val mutable eNABLE : string = ""
    method eNABLE = eNABLE
    method set_eNABLE value' = eNABLE <- value'
    val mutable sUCCESS : string = ""
    method sUCCESS = sUCCESS
    method set_sUCCESS value' = sUCCESS <- value'
    val mutable fAILURE : string = ""
    method fAILURE = fAILURE
    method set_fAILURE value' = fAILURE <- value'
    val mutable nOT_IMPLEMENTED : string = ""
    method nOT_IMPLEMENTED = nOT_IMPLEMENTED
    method set_nOT_IMPLEMENTED value' = nOT_IMPLEMENTED <- value'
    val mutable uNKNOWN : string = ""
    method uNKNOWN = uNKNOWN
    method set_uNKNOWN value' = uNKNOWN <- value'
    val mutable oN_EVENT : string = ""
    method oN_EVENT = oN_EVENT
    method set_oN_EVENT value' = oN_EVENT <- value'
    val mutable iS_VALID : string = ""
    method iS_VALID = iS_VALID
    method set_iS_VALID value' = iS_VALID <- value'
    val mutable tOSTRING : string = ""
    method tOSTRING = tOSTRING
    method set_tOSTRING value' = tOSTRING <- value'
    val mutable aDD_LISTENER : string = ""
    method aDD_LISTENER = aDD_LISTENER
    method set_aDD_LISTENER value' = aDD_LISTENER <- value'
    val mutable rEMOVE_LISTENER : string = ""
    method rEMOVE_LISTENER = rEMOVE_LISTENER
    method set_rEMOVE_LISTENER value' = rEMOVE_LISTENER <- value'
    val mutable sIZE : string = ""
    method sIZE = sIZE
    method set_sIZE value' = sIZE <- value'

    initializer
      begin
        eMPTY <- "Empty";
        cREATE_IMAGE <- "createImage";
        pLEASE_WAIT <- "Please Wait";
        pLEASE_WAIT_FOR_SERVER <- "Please Wait Getting Data From Server...";
        pERIODS <- "...";
        lOADING <- "Loading...";
        cONSTRUCTOR <- "Constructor";
        sTART <- "Start";
        eND <- "End";
        eXCEPTION <- "Exception";
        eXCEPTION_LABEL <- "Exception: ";
        cLEANUP <- "cleanup";
        iNIT <- "init";
        cLOSE <- "close";
        uP <- "up";
        dOWN <- "down";
        lEFT <- "left";
        rIGHT <- "right";
        dIRECTION_NAME <- [| dOWN; lEFT; rIGHT; uP |];
        cREATE <- "Create";
        rEMOVE <- "Remove";
        uPDATE <- "Update";
        dELETE <- "Delete";
        delete <- "delete";
        lOAD <- "load";
        sAVE <- "save";
        aDD <- "Add";
        dROP <- "Drop";
        iNSERT <- "Insert";
        vISIT <- "visit";
        sTART_METHOD_NAME <- sTART;
        eND_METHOD_NAME <- "end";
        gET <- "get";
        pROCESS <- "process";
        gET_INSTANCE <- "getInstance";
        gET_LIST <- "getList";
        rUN <- "run";
        sTART_RUNNABLE <- "Start Runnable";
        rUNNING <- "Running";
        eND_RUNNABLE <- "End Runnable";
        dISABLE <- "disable";
        eNABLE <- "enable";
        sUCCESS <- "Command Success";
        fAILURE <- "Command Failed";
        nOT_IMPLEMENTED <- "Not Implemented";
        uNKNOWN <- "Unknown";
        oN_EVENT <- "onEvent";
        iS_VALID <- "isValid";
        tOSTRING <- "toString";
        aDD_LISTENER <- "addListener";
        rEMOVE_LISTENER <- "removeListener";
        sIZE <- "size";
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.string.CommonStrings"
  end
let () = java_register_constructor "CommonStrings" (fun arguments -> Obj.repr (new commonStrings (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "CommonStrings.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new commonStrings ())))


