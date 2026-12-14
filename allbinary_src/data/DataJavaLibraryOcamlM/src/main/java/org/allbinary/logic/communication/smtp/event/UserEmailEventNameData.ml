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
(* package org.allbinary.logic.communication.smtp.event *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.util.HashMap *)
(* import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData *)
(* import org.allbinary.logic.StdUtil *)

let userNameEvenNameHashMap_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_userNameEvenNameHashMap : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !userNameEvenNameHashMap_cell with Lazy.Undefined -> java_null)
let set_userNameEvenNameHashMap value' = userNameEvenNameHashMap_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "UserEmailEventNameData.get_userNameEvenNameHashMap" (fun _ -> Obj.repr (get_userNameEvenNameHashMap ()))
let () = java_register_static "UserEmailEventNameData.set_userNameEvenNameHashMap" (fun value' -> set_userNameEvenNameHashMap value'; Obj.repr ())
let nextId : int ref = ref (0)
let get_nextId () = !nextId
let set_nextId value' = nextId := value'
let () = java_register_static "UserEmailEventNameData.get_nextId" (fun _ -> Obj.repr (get_nextId ()))
let () = java_register_static "UserEmailEventNameData.set_nextId" (fun value' -> set_nextId (Obj.obj value'); Obj.repr ())
let iNSTALLER_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_iNSTALLER : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !iNSTALLER_cell with Lazy.Undefined -> java_null)
let set_iNSTALLER value' = iNSTALLER_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "UserEmailEventNameData.get_iNSTALLER" (fun _ -> Obj.repr (get_iNSTALLER ()))
let () = java_register_static "UserEmailEventNameData.set_iNSTALLER" (fun value' -> set_iNSTALLER value'; Obj.repr ())
let eXCEPTION_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_eXCEPTION : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !eXCEPTION_cell with Lazy.Undefined -> java_null)
let set_eXCEPTION value' = eXCEPTION_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "UserEmailEventNameData.get_eXCEPTION" (fun _ -> Obj.repr (get_eXCEPTION ()))
let () = java_register_static "UserEmailEventNameData.set_eXCEPTION" (fun value' -> set_eXCEPTION value'; Obj.repr ())
let lOGGEDEXCEPTION_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_lOGGEDEXCEPTION : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !lOGGEDEXCEPTION_cell with Lazy.Undefined -> java_null)
let set_lOGGEDEXCEPTION value' = lOGGEDEXCEPTION_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "UserEmailEventNameData.get_lOGGEDEXCEPTION" (fun _ -> Obj.repr (get_lOGGEDEXCEPTION ()))
let () = java_register_static "UserEmailEventNameData.set_lOGGEDEXCEPTION" (fun value' -> set_lOGGEDEXCEPTION value'; Obj.repr ())
let eRROR_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_eRROR : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !eRROR_cell with Lazy.Undefined -> java_null)
let set_eRROR value' = eRROR_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "UserEmailEventNameData.get_eRROR" (fun _ -> Obj.repr (get_eRROR ()))
let () = java_register_static "UserEmailEventNameData.set_eRROR" (fun value' -> set_eRROR value'; Obj.repr ())
let oUTOFMEMORY_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_oUTOFMEMORY : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !oUTOFMEMORY_cell with Lazy.Undefined -> java_null)
let set_oUTOFMEMORY value' = oUTOFMEMORY_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "UserEmailEventNameData.get_oUTOFMEMORY" (fun _ -> Obj.repr (get_oUTOFMEMORY ()))
let () = java_register_static "UserEmailEventNameData.set_oUTOFMEMORY" (fun value' -> set_oUTOFMEMORY value'; Obj.repr ())
let aDMINGENERATINGSTATICPAGES_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_aDMINGENERATINGSTATICPAGES : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !aDMINGENERATINGSTATICPAGES_cell with Lazy.Undefined -> java_null)
let set_aDMINGENERATINGSTATICPAGES value' = aDMINGENERATINGSTATICPAGES_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "UserEmailEventNameData.get_aDMINGENERATINGSTATICPAGES" (fun _ -> Obj.repr (get_aDMINGENERATINGSTATICPAGES ()))
let () = java_register_static "UserEmailEventNameData.set_aDMINGENERATINGSTATICPAGES" (fun value' -> set_aDMINGENERATINGSTATICPAGES value'; Obj.repr ())
let sTOREERROROCCURRED_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_sTOREERROROCCURRED : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !sTOREERROROCCURRED_cell with Lazy.Undefined -> java_null)
let set_sTOREERROROCCURRED value' = sTOREERROROCCURRED_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "UserEmailEventNameData.get_sTOREERROROCCURRED" (fun _ -> Obj.repr (get_sTOREERROROCCURRED ()))
let () = java_register_static "UserEmailEventNameData.set_sTOREERROROCCURRED" (fun value' -> set_sTOREERROROCCURRED value'; Obj.repr ())
let sTOREOUTOFMEMORY_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_sTOREOUTOFMEMORY : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !sTOREOUTOFMEMORY_cell with Lazy.Undefined -> java_null)
let set_sTOREOUTOFMEMORY value' = sTOREOUTOFMEMORY_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "UserEmailEventNameData.get_sTOREOUTOFMEMORY" (fun _ -> Obj.repr (get_sTOREOUTOFMEMORY ()))
let () = java_register_static "UserEmailEventNameData.set_sTOREOUTOFMEMORY" (fun value' -> set_sTOREOUTOFMEMORY value'; Obj.repr ())
let sTORECREATED_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_sTORECREATED : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !sTORECREATED_cell with Lazy.Undefined -> java_null)
let set_sTORECREATED value' = sTORECREATED_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "UserEmailEventNameData.get_sTORECREATED" (fun _ -> Obj.repr (get_sTORECREATED ()))
let () = java_register_static "UserEmailEventNameData.set_sTORECREATED" (fun value' -> set_sTORECREATED value'; Obj.repr ())
let sTOREOPENED_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_sTOREOPENED : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !sTOREOPENED_cell with Lazy.Undefined -> java_null)
let set_sTOREOPENED value' = sTOREOPENED_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "UserEmailEventNameData.get_sTOREOPENED" (fun _ -> Obj.repr (get_sTOREOPENED ()))
let () = java_register_static "UserEmailEventNameData.set_sTOREOPENED" (fun value' -> set_sTOREOPENED value'; Obj.repr ())
let sTORECLOSED_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_sTORECLOSED : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !sTORECLOSED_cell with Lazy.Undefined -> java_null)
let set_sTORECLOSED value' = sTORECLOSED_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "UserEmailEventNameData.get_sTORECLOSED" (fun _ -> Obj.repr (get_sTORECLOSED ()))
let () = java_register_static "UserEmailEventNameData.set_sTORECLOSED" (fun value' -> set_sTORECLOSED value'; Obj.repr ())
let sTOREGENERATINGSTATICPAGES_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_sTOREGENERATINGSTATICPAGES : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !sTOREGENERATINGSTATICPAGES_cell with Lazy.Undefined -> java_null)
let set_sTOREGENERATINGSTATICPAGES value' = sTOREGENERATINGSTATICPAGES_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "UserEmailEventNameData.get_sTOREGENERATINGSTATICPAGES" (fun _ -> Obj.repr (get_sTOREGENERATINGSTATICPAGES ()))
let () = java_register_static "UserEmailEventNameData.set_sTOREGENERATINGSTATICPAGES" (fun value' -> set_sTOREGENERATINGSTATICPAGES value'; Obj.repr ())
let pRODUCTISOUT_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_pRODUCTISOUT : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !pRODUCTISOUT_cell with Lazy.Undefined -> java_null)
let set_pRODUCTISOUT value' = pRODUCTISOUT_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "UserEmailEventNameData.get_pRODUCTISOUT" (fun _ -> Obj.repr (get_pRODUCTISOUT ()))
let () = java_register_static "UserEmailEventNameData.set_pRODUCTISOUT" (fun value' -> set_pRODUCTISOUT value'; Obj.repr ())
let pRODUCTISAVAILABLE_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_pRODUCTISAVAILABLE : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !pRODUCTISAVAILABLE_cell with Lazy.Undefined -> java_null)
let set_pRODUCTISAVAILABLE value' = pRODUCTISAVAILABLE_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "UserEmailEventNameData.get_pRODUCTISAVAILABLE" (fun _ -> Obj.repr (get_pRODUCTISAVAILABLE ()))
let () = java_register_static "UserEmailEventNameData.set_pRODUCTISAVAILABLE" (fun value' -> set_pRODUCTISAVAILABLE value'; Obj.repr ())
let pRODUCTISOLD_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_pRODUCTISOLD : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !pRODUCTISOLD_cell with Lazy.Undefined -> java_null)
let set_pRODUCTISOLD value' = pRODUCTISOLD_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "UserEmailEventNameData.get_pRODUCTISOLD" (fun _ -> Obj.repr (get_pRODUCTISOLD ()))
let () = java_register_static "UserEmailEventNameData.set_pRODUCTISOLD" (fun value' -> set_pRODUCTISOLD value'; Obj.repr ())
let pRODUCTISONSALE_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_pRODUCTISONSALE : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !pRODUCTISONSALE_cell with Lazy.Undefined -> java_null)
let set_pRODUCTISONSALE value' = pRODUCTISONSALE_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "UserEmailEventNameData.get_pRODUCTISONSALE" (fun _ -> Obj.repr (get_pRODUCTISONSALE ()))
let () = java_register_static "UserEmailEventNameData.set_pRODUCTISONSALE" (fun value' -> set_pRODUCTISONSALE value'; Obj.repr ())
let pRODUCTSALEISOVER_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_pRODUCTSALEISOVER : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !pRODUCTSALEISOVER_cell with Lazy.Undefined -> java_null)
let set_pRODUCTSALEISOVER value' = pRODUCTSALEISOVER_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "UserEmailEventNameData.get_pRODUCTSALEISOVER" (fun _ -> Obj.repr (get_pRODUCTSALEISOVER ()))
let () = java_register_static "UserEmailEventNameData.set_pRODUCTSALEISOVER" (fun value' -> set_pRODUCTSALEISOVER value'; Obj.repr ())
let oRDERPREPROCESSING_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_oRDERPREPROCESSING : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !oRDERPREPROCESSING_cell with Lazy.Undefined -> java_null)
let set_oRDERPREPROCESSING value' = oRDERPREPROCESSING_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "UserEmailEventNameData.get_oRDERPREPROCESSING" (fun _ -> Obj.repr (get_oRDERPREPROCESSING ()))
let () = java_register_static "UserEmailEventNameData.set_oRDERPREPROCESSING" (fun value' -> set_oRDERPREPROCESSING value'; Obj.repr ())
let oRDERPROCESSING_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_oRDERPROCESSING : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !oRDERPROCESSING_cell with Lazy.Undefined -> java_null)
let set_oRDERPROCESSING value' = oRDERPROCESSING_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "UserEmailEventNameData.get_oRDERPROCESSING" (fun _ -> Obj.repr (get_oRDERPROCESSING ()))
let () = java_register_static "UserEmailEventNameData.set_oRDERPROCESSING" (fun value' -> set_oRDERPROCESSING value'; Obj.repr ())
let oRDERCANCELLED_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_oRDERCANCELLED : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !oRDERCANCELLED_cell with Lazy.Undefined -> java_null)
let set_oRDERCANCELLED value' = oRDERCANCELLED_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "UserEmailEventNameData.get_oRDERCANCELLED" (fun _ -> Obj.repr (get_oRDERCANCELLED ()))
let () = java_register_static "UserEmailEventNameData.set_oRDERCANCELLED" (fun value' -> set_oRDERCANCELLED value'; Obj.repr ())
let oRDERPARTIALLYSHIPPED_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_oRDERPARTIALLYSHIPPED : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !oRDERPARTIALLYSHIPPED_cell with Lazy.Undefined -> java_null)
let set_oRDERPARTIALLYSHIPPED value' = oRDERPARTIALLYSHIPPED_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "UserEmailEventNameData.get_oRDERPARTIALLYSHIPPED" (fun _ -> Obj.repr (get_oRDERPARTIALLYSHIPPED ()))
let () = java_register_static "UserEmailEventNameData.set_oRDERPARTIALLYSHIPPED" (fun value' -> set_oRDERPARTIALLYSHIPPED value'; Obj.repr ())
let oRDERSHIPPED_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_oRDERSHIPPED : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !oRDERSHIPPED_cell with Lazy.Undefined -> java_null)
let set_oRDERSHIPPED value' = oRDERSHIPPED_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "UserEmailEventNameData.get_oRDERSHIPPED" (fun _ -> Obj.repr (get_oRDERSHIPPED ()))
let () = java_register_static "UserEmailEventNameData.set_oRDERSHIPPED" (fun value' -> set_oRDERSHIPPED value'; Obj.repr ())
let qUOTEREQUEST_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_qUOTEREQUEST : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !qUOTEREQUEST_cell with Lazy.Undefined -> java_null)
let set_qUOTEREQUEST value' = qUOTEREQUEST_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "UserEmailEventNameData.get_qUOTEREQUEST" (fun _ -> Obj.repr (get_qUOTEREQUEST ()))
let () = java_register_static "UserEmailEventNameData.set_qUOTEREQUEST" (fun value' -> set_qUOTEREQUEST value'; Obj.repr ())
let nEWPASSWORD_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_nEWPASSWORD : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !nEWPASSWORD_cell with Lazy.Undefined -> java_null)
let set_nEWPASSWORD value' = nEWPASSWORD_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "UserEmailEventNameData.get_nEWPASSWORD" (fun _ -> Obj.repr (get_nEWPASSWORD ()))
let () = java_register_static "UserEmailEventNameData.set_nEWPASSWORD" (fun value' -> set_nEWPASSWORD value'; Obj.repr ())
class userEmailEventNameData ((eventHandlerName_arg : string)) =
  object (self)
    val mutable eventNameId : int = 0
    method eventNameId = eventNameId
    method set_eventNameId value' = eventNameId <- value'
    val mutable eventHandlerName : string = ""
    method eventHandlerName = eventHandlerName
    method set_eventHandlerName value' = eventHandlerName <- value'
    
    

    method initNextId () : unit =
        begin
        eventNameId <- !nextId;
        nextId := !nextId + 1
        end
    

    method isEvent ((userEmailEventNameString : string)) : bool =
        begin
        ((Obj.obj (get_userNameEvenNameHashMap ()) : java_hash_map)#containsKey (userEmailEventNameString))
        end
    

    method toString () : string =
        begin
        eventHandlerName
        end

    initializer
      begin
        ();
        eventHandlerName <- eventHandlerName_arg;
        (self#initNextId ());
        ignore ((Obj.obj (get_userNameEvenNameHashMap ()) : java_hash_map)#put (eventHandlerName, (Obj.magic self)))
      end
    method jvmBinaryClassName () = "org.allbinary.logic.communication.smtp.event.UserEmailEventNameData"
  end
let () = java_register_constructor "UserEmailEventNameData" (fun arguments -> Obj.repr (new userEmailEventNameData (Obj.obj arguments)))

let getInstance : 'return. string -> 'return = fun ((userEmailEventNameString : string)) ->
        try
        begin
        let userEmailEventNameData : Obj.t ref = ref ((Obj.repr (Obj.magic ((Obj.obj (get_userNameEvenNameHashMap ()) : java_hash_map)#get (userEmailEventNameString))))) in ();
        if ((Obj.repr ((Obj.magic !userEmailEventNameData))) == (Obj.repr ((Obj.magic 0)))) then begin
            raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr (())))
        end else begin
            raise (Java_return (Obj.repr ((Obj.magic !userEmailEventNameData))))
        end
        end
        with Java_return value -> Obj.obj value
let () = java_register_static "UserEmailEventNameData.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = userNameEvenNameHashMap_cell := lazy (Obj.repr (((Obj.magic (Allbinary_java_null.java_non_null "StdUtil.getInstance" (java_call_static "StdUtil.getInstance" (Obj.repr ()))))#createHashMap ())))

let () = iNSTALLER_cell := lazy (Obj.repr ((new userEmailEventNameData ("Installer"))))

let () = eXCEPTION_cell := lazy (Obj.repr ((new userEmailEventNameData ("Exception"))))

let () = lOGGEDEXCEPTION_cell := lazy (Obj.repr ((new userEmailEventNameData ("Logged Exception"))))

let () = eRROR_cell := lazy (Obj.repr ((new userEmailEventNameData ("Error"))))

let () = oUTOFMEMORY_cell := lazy (Obj.repr ((new userEmailEventNameData ("Out Of Memory Error"))))

let () = aDMINGENERATINGSTATICPAGES_cell := lazy (Obj.repr ((new userEmailEventNameData ("Admin Generating Static Pages"))))

let () = sTOREERROROCCURRED_cell := lazy (Obj.repr ((new userEmailEventNameData ("Store Error Occurred"))))

let () = sTOREOUTOFMEMORY_cell := lazy (Obj.repr ((new userEmailEventNameData ("Store Out Of Memory Error"))))

let () = sTORECREATED_cell := lazy (Obj.repr ((new userEmailEventNameData ("Store Created"))))

let () = sTOREOPENED_cell := lazy (Obj.repr ((new userEmailEventNameData ("Store Opened"))))

let () = sTORECLOSED_cell := lazy (Obj.repr ((new userEmailEventNameData ("Store Closed"))))

let () = sTOREGENERATINGSTATICPAGES_cell := lazy (Obj.repr ((new userEmailEventNameData ("Store Generating Static Pages"))))

let () = pRODUCTISOUT_cell := lazy (Obj.repr ((new userEmailEventNameData ("Product Is Out"))))

let () = pRODUCTISAVAILABLE_cell := lazy (Obj.repr ((new userEmailEventNameData ("Product Is Available"))))

let () = pRODUCTISOLD_cell := lazy (Obj.repr ((new userEmailEventNameData ("Product Is Old"))))

let () = pRODUCTISONSALE_cell := lazy (Obj.repr ((new userEmailEventNameData ("Product Is On Sale"))))

let () = pRODUCTSALEISOVER_cell := lazy (Obj.repr ((new userEmailEventNameData ("Product Sale Is Over"))))

let () = oRDERPREPROCESSING_cell := lazy (Obj.repr ((new userEmailEventNameData ((OrderHistoryData.get_pREPROCESSING ())))))

let () = oRDERPROCESSING_cell := lazy (Obj.repr ((new userEmailEventNameData ((OrderHistoryData.get_pROCESSING ())))))

let () = oRDERCANCELLED_cell := lazy (Obj.repr ((new userEmailEventNameData ((OrderHistoryData.get_cANCELLED ())))))

let () = oRDERPARTIALLYSHIPPED_cell := lazy (Obj.repr ((new userEmailEventNameData ((OrderHistoryData.get_pARTIALLYSHIPPED ())))))

let () = oRDERSHIPPED_cell := lazy (Obj.repr ((new userEmailEventNameData ((OrderHistoryData.get_sHIPPED ())))))

let () = qUOTEREQUEST_cell := lazy (Obj.repr ((new userEmailEventNameData ("Quote Request"))))

let () = nEWPASSWORD_cell := lazy (Obj.repr ((new userEmailEventNameData ("New Password"))))


