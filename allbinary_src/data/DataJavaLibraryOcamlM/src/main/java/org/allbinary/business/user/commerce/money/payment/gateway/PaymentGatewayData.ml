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
(* package org.allbinary.business.user.commerce.money.payment.gateway *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]

let cRYPTNUM : int = 5
let get_cRYPTNUM () = cRYPTNUM
let () = java_register_static "PaymentGatewayData.get_cRYPTNUM" (fun _ -> Obj.repr (get_cRYPTNUM ()))
let iD_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_iD : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !iD_cell with Lazy.Undefined -> java_null)
let set_iD value' = iD_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "PaymentGatewayData.get_iD" (fun _ -> Obj.repr (get_iD ()))
let () = java_register_static "PaymentGatewayData.set_iD" (fun value' -> set_iD value'; Obj.repr ())
let nAME_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_nAME : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !nAME_cell with Lazy.Undefined -> java_null)
let set_nAME value' = nAME_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "PaymentGatewayData.get_nAME" (fun _ -> Obj.repr (get_nAME ()))
let () = java_register_static "PaymentGatewayData.set_nAME" (fun value' -> set_nAME value'; Obj.repr ())
let vALUE_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_vALUE : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !vALUE_cell with Lazy.Undefined -> java_null)
let set_vALUE value' = vALUE_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "PaymentGatewayData.get_vALUE" (fun _ -> Obj.repr (get_vALUE ()))
let () = java_register_static "PaymentGatewayData.set_vALUE" (fun value' -> set_vALUE value'; Obj.repr ())
let pAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_pAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !pAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE_cell with Lazy.Undefined -> java_null)
let set_pAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE value' = pAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "PaymentGatewayData.get_pAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE" (fun _ -> Obj.repr (get_pAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE ()))
let () = java_register_static "PaymentGatewayData.set_pAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE" (fun value' -> set_pAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE value'; Obj.repr ())
let pAYMENTPROCESSORINTERFACEFACTORYINTERFACE_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_pAYMENTPROCESSORINTERFACEFACTORYINTERFACE : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !pAYMENTPROCESSORINTERFACEFACTORYINTERFACE_cell with Lazy.Undefined -> java_null)
let set_pAYMENTPROCESSORINTERFACEFACTORYINTERFACE value' = pAYMENTPROCESSORINTERFACEFACTORYINTERFACE_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "PaymentGatewayData.get_pAYMENTPROCESSORINTERFACEFACTORYINTERFACE" (fun _ -> Obj.repr (get_pAYMENTPROCESSORINTERFACEFACTORYINTERFACE ()))
let () = java_register_static "PaymentGatewayData.set_pAYMENTPROCESSORINTERFACEFACTORYINTERFACE" (fun value' -> set_pAYMENTPROCESSORINTERFACEFACTORYINTERFACE value'; Obj.repr ())
let mODE_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_mODE : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !mODE_cell with Lazy.Undefined -> java_null)
let set_mODE value' = mODE_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "PaymentGatewayData.get_mODE" (fun _ -> Obj.repr (get_mODE ()))
let () = java_register_static "PaymentGatewayData.set_mODE" (fun value' -> set_mODE value'; Obj.repr ())
let sERVERPROTOCOL_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_sERVERPROTOCOL : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !sERVERPROTOCOL_cell with Lazy.Undefined -> java_null)
let set_sERVERPROTOCOL value' = sERVERPROTOCOL_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "PaymentGatewayData.get_sERVERPROTOCOL" (fun _ -> Obj.repr (get_sERVERPROTOCOL ()))
let () = java_register_static "PaymentGatewayData.set_sERVERPROTOCOL" (fun value' -> set_sERVERPROTOCOL value'; Obj.repr ())
let sERVER_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_sERVER : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !sERVER_cell with Lazy.Undefined -> java_null)
let set_sERVER value' = sERVER_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "PaymentGatewayData.get_sERVER" (fun _ -> Obj.repr (get_sERVER ()))
let () = java_register_static "PaymentGatewayData.set_sERVER" (fun value' -> set_sERVER value'; Obj.repr ())
let sERVERPORT_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_sERVERPORT : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !sERVERPORT_cell with Lazy.Undefined -> java_null)
let set_sERVERPORT value' = sERVERPORT_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "PaymentGatewayData.get_sERVERPORT" (fun _ -> Obj.repr (get_sERVERPORT ()))
let () = java_register_static "PaymentGatewayData.set_sERVERPORT" (fun value' -> set_sERVERPORT value'; Obj.repr ())
let sERVERPATH_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_sERVERPATH : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !sERVERPATH_cell with Lazy.Undefined -> java_null)
let set_sERVERPATH value' = sERVERPATH_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "PaymentGatewayData.get_sERVERPATH" (fun _ -> Obj.repr (get_sERVERPATH ()))
let () = java_register_static "PaymentGatewayData.set_sERVERPATH" (fun value' -> set_sERVERPATH value'; Obj.repr ())
let tESTPROTOCOL_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_tESTPROTOCOL : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !tESTPROTOCOL_cell with Lazy.Undefined -> java_null)
let set_tESTPROTOCOL value' = tESTPROTOCOL_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "PaymentGatewayData.get_tESTPROTOCOL" (fun _ -> Obj.repr (get_tESTPROTOCOL ()))
let () = java_register_static "PaymentGatewayData.set_tESTPROTOCOL" (fun value' -> set_tESTPROTOCOL value'; Obj.repr ())
let tESTSERVER_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_tESTSERVER : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !tESTSERVER_cell with Lazy.Undefined -> java_null)
let set_tESTSERVER value' = tESTSERVER_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "PaymentGatewayData.get_tESTSERVER" (fun _ -> Obj.repr (get_tESTSERVER ()))
let () = java_register_static "PaymentGatewayData.set_tESTSERVER" (fun value' -> set_tESTSERVER value'; Obj.repr ())
let tESTPORT_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_tESTPORT : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !tESTPORT_cell with Lazy.Undefined -> java_null)
let set_tESTPORT value' = tESTPORT_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "PaymentGatewayData.get_tESTPORT" (fun _ -> Obj.repr (get_tESTPORT ()))
let () = java_register_static "PaymentGatewayData.set_tESTPORT" (fun value' -> set_tESTPORT value'; Obj.repr ())
let tESTPATH_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_tESTPATH : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !tESTPATH_cell with Lazy.Undefined -> java_null)
let set_tESTPATH value' = tESTPATH_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "PaymentGatewayData.get_tESTPATH" (fun _ -> Obj.repr (get_tESTPATH ()))
let () = java_register_static "PaymentGatewayData.set_tESTPATH" (fun value' -> set_tESTPATH value'; Obj.repr ())
let tIMEOUT_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_tIMEOUT : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !tIMEOUT_cell with Lazy.Undefined -> java_null)
let set_tIMEOUT value' = tIMEOUT_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "PaymentGatewayData.get_tIMEOUT" (fun _ -> Obj.repr (get_tIMEOUT ()))
let () = java_register_static "PaymentGatewayData.set_tIMEOUT" (fun value' -> set_tIMEOUT value'; Obj.repr ())
let pROXYPROTOCOL_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_pROXYPROTOCOL : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !pROXYPROTOCOL_cell with Lazy.Undefined -> java_null)
let set_pROXYPROTOCOL value' = pROXYPROTOCOL_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "PaymentGatewayData.get_pROXYPROTOCOL" (fun _ -> Obj.repr (get_pROXYPROTOCOL ()))
let () = java_register_static "PaymentGatewayData.set_pROXYPROTOCOL" (fun value' -> set_pROXYPROTOCOL value'; Obj.repr ())
let pROXYSERVER_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_pROXYSERVER : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !pROXYSERVER_cell with Lazy.Undefined -> java_null)
let set_pROXYSERVER value' = pROXYSERVER_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "PaymentGatewayData.get_pROXYSERVER" (fun _ -> Obj.repr (get_pROXYSERVER ()))
let () = java_register_static "PaymentGatewayData.set_pROXYSERVER" (fun value' -> set_pROXYSERVER value'; Obj.repr ())
let pROXYPATH_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_pROXYPATH : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !pROXYPATH_cell with Lazy.Undefined -> java_null)
let set_pROXYPATH value' = pROXYPATH_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "PaymentGatewayData.get_pROXYPATH" (fun _ -> Obj.repr (get_pROXYPATH ()))
let () = java_register_static "PaymentGatewayData.set_pROXYPATH" (fun value' -> set_pROXYPATH value'; Obj.repr ())
let pROXYUSERNAME_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_pROXYUSERNAME : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !pROXYUSERNAME_cell with Lazy.Undefined -> java_null)
let set_pROXYUSERNAME value' = pROXYUSERNAME_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "PaymentGatewayData.get_pROXYUSERNAME" (fun _ -> Obj.repr (get_pROXYUSERNAME ()))
let () = java_register_static "PaymentGatewayData.set_pROXYUSERNAME" (fun value' -> set_pROXYUSERNAME value'; Obj.repr ())
let pROXYPASSWORD_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_pROXYPASSWORD : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !pROXYPASSWORD_cell with Lazy.Undefined -> java_null)
let set_pROXYPASSWORD value' = pROXYPASSWORD_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "PaymentGatewayData.get_pROXYPASSWORD" (fun _ -> Obj.repr (get_pROXYPASSWORD ()))
let () = java_register_static "PaymentGatewayData.set_pROXYPASSWORD" (fun value' -> set_pROXYPASSWORD value'; Obj.repr ())
let pROXYPORT_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_pROXYPORT : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !pROXYPORT_cell with Lazy.Undefined -> java_null)
let set_pROXYPORT value' = pROXYPORT_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "PaymentGatewayData.get_pROXYPORT" (fun _ -> Obj.repr (get_pROXYPORT ()))
let () = java_register_static "PaymentGatewayData.set_pROXYPORT" (fun value' -> set_pROXYPORT value'; Obj.repr ())
let pROXYTIMEOUT_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_pROXYTIMEOUT : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !pROXYTIMEOUT_cell with Lazy.Undefined -> java_null)
let set_pROXYTIMEOUT value' = pROXYTIMEOUT_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "PaymentGatewayData.get_pROXYTIMEOUT" (fun _ -> Obj.repr (get_pROXYTIMEOUT ()))
let () = java_register_static "PaymentGatewayData.set_pROXYTIMEOUT" (fun value' -> set_pROXYTIMEOUT value'; Obj.repr ())
let sPECIAL1_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_sPECIAL1 : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !sPECIAL1_cell with Lazy.Undefined -> java_null)
let set_sPECIAL1 value' = sPECIAL1_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "PaymentGatewayData.get_sPECIAL1" (fun _ -> Obj.repr (get_sPECIAL1 ()))
let () = java_register_static "PaymentGatewayData.set_sPECIAL1" (fun value' -> set_sPECIAL1 value'; Obj.repr ())
let sPECIAL2_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_sPECIAL2 : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !sPECIAL2_cell with Lazy.Undefined -> java_null)
let set_sPECIAL2 value' = sPECIAL2_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "PaymentGatewayData.get_sPECIAL2" (fun _ -> Obj.repr (get_sPECIAL2 ()))
let () = java_register_static "PaymentGatewayData.set_sPECIAL2" (fun value' -> set_sPECIAL2 value'; Obj.repr ())
let sPECIAL3_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_sPECIAL3 : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !sPECIAL3_cell with Lazy.Undefined -> java_null)
let set_sPECIAL3 value' = sPECIAL3_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "PaymentGatewayData.get_sPECIAL3" (fun _ -> Obj.repr (get_sPECIAL3 ()))
let () = java_register_static "PaymentGatewayData.set_sPECIAL3" (fun value' -> set_sPECIAL3 value'; Obj.repr ())
let sPECIAL4_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_sPECIAL4 : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !sPECIAL4_cell with Lazy.Undefined -> java_null)
let set_sPECIAL4 value' = sPECIAL4_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "PaymentGatewayData.get_sPECIAL4" (fun _ -> Obj.repr (get_sPECIAL4 ()))
let () = java_register_static "PaymentGatewayData.set_sPECIAL4" (fun value' -> set_sPECIAL4 value'; Obj.repr ())
let sPECIAL5_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_sPECIAL5 : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !sPECIAL5_cell with Lazy.Undefined -> java_null)
let set_sPECIAL5 value' = sPECIAL5_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "PaymentGatewayData.get_sPECIAL5" (fun _ -> Obj.repr (get_sPECIAL5 ()))
let () = java_register_static "PaymentGatewayData.set_sPECIAL5" (fun value' -> set_sPECIAL5 value'; Obj.repr ())
let sPECIAL6_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_sPECIAL6 : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !sPECIAL6_cell with Lazy.Undefined -> java_null)
let set_sPECIAL6 value' = sPECIAL6_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "PaymentGatewayData.get_sPECIAL6" (fun _ -> Obj.repr (get_sPECIAL6 ()))
let () = java_register_static "PaymentGatewayData.set_sPECIAL6" (fun value' -> set_sPECIAL6 value'; Obj.repr ())
let sPECIAL7_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_sPECIAL7 : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !sPECIAL7_cell with Lazy.Undefined -> java_null)
let set_sPECIAL7 value' = sPECIAL7_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "PaymentGatewayData.get_sPECIAL7" (fun _ -> Obj.repr (get_sPECIAL7 ()))
let () = java_register_static "PaymentGatewayData.set_sPECIAL7" (fun value' -> set_sPECIAL7 value'; Obj.repr ())
let sPECIAL8_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_sPECIAL8 : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !sPECIAL8_cell with Lazy.Undefined -> java_null)
let set_sPECIAL8 value' = sPECIAL8_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "PaymentGatewayData.get_sPECIAL8" (fun _ -> Obj.repr (get_sPECIAL8 ()))
let () = java_register_static "PaymentGatewayData.set_sPECIAL8" (fun value' -> set_sPECIAL8 value'; Obj.repr ())
let sPECIAL9_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_sPECIAL9 : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !sPECIAL9_cell with Lazy.Undefined -> java_null)
let set_sPECIAL9 value' = sPECIAL9_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "PaymentGatewayData.get_sPECIAL9" (fun _ -> Obj.repr (get_sPECIAL9 ()))
let () = java_register_static "PaymentGatewayData.set_sPECIAL9" (fun value' -> set_sPECIAL9 value'; Obj.repr ())
class paymentGatewayData ((value : string)) =
  object
    val mutable key : string = ""
    method key = key
    method set_key value' = key <- value'
    
    

    method toString () : string =
        begin
        key
        end

    initializer
      begin
        ();
        key <- value
      end
    method jvmBinaryClassName () = "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData"
  end
let () = java_register_constructor "PaymentGatewayData" (fun arguments -> Obj.repr (new paymentGatewayData (Obj.obj arguments)))

let () = iD_cell := lazy (Obj.repr ((new paymentGatewayData ("PAYMENTGATEWAY_ID"))))

let () = nAME_cell := lazy (Obj.repr ((new paymentGatewayData ("PAYMENTGATEWAY_NAME"))))

let () = vALUE_cell := lazy (Obj.repr ((new paymentGatewayData ("PAYMENTGATEWAY_VALUE"))))

let () = pAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE_cell := lazy (Obj.repr ((new paymentGatewayData ("PAYMENTGATEWAY_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE"))))

let () = pAYMENTPROCESSORINTERFACEFACTORYINTERFACE_cell := lazy (Obj.repr ((new paymentGatewayData ("PAYMENTGATEWAY_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE"))))

let () = mODE_cell := lazy (Obj.repr ((new paymentGatewayData ("MODE"))))

let () = sERVERPROTOCOL_cell := lazy (Obj.repr ((new paymentGatewayData ("SERVERPROTOCOL"))))

let () = sERVER_cell := lazy (Obj.repr ((new paymentGatewayData ("SERVER"))))

let () = sERVERPORT_cell := lazy (Obj.repr ((new paymentGatewayData ("SERVERPORT"))))

let () = sERVERPATH_cell := lazy (Obj.repr ((new paymentGatewayData ("SERVERPATH"))))

let () = tESTPROTOCOL_cell := lazy (Obj.repr ((new paymentGatewayData ("TESTSERVERPROTOCOL"))))

let () = tESTSERVER_cell := lazy (Obj.repr ((new paymentGatewayData ("TESTSERVER"))))

let () = tESTPORT_cell := lazy (Obj.repr ((new paymentGatewayData ("TESTPORT"))))

let () = tESTPATH_cell := lazy (Obj.repr ((new paymentGatewayData ("TESTSERVERPATH"))))

let () = tIMEOUT_cell := lazy (Obj.repr ((new paymentGatewayData ("TIMEOUT"))))

let () = pROXYPROTOCOL_cell := lazy (Obj.repr ((new paymentGatewayData ("PROXYPROTOCOL"))))

let () = pROXYSERVER_cell := lazy (Obj.repr ((new paymentGatewayData ("PROXYSERVER"))))

let () = pROXYPATH_cell := lazy (Obj.repr ((new paymentGatewayData ("PROXYPATH"))))

let () = pROXYUSERNAME_cell := lazy (Obj.repr ((new paymentGatewayData ("PROXYUSERNAME"))))

let () = pROXYPASSWORD_cell := lazy (Obj.repr ((new paymentGatewayData ("PROXYPASSWORD"))))

let () = pROXYPORT_cell := lazy (Obj.repr ((new paymentGatewayData ("PROXYPORT"))))

let () = pROXYTIMEOUT_cell := lazy (Obj.repr ((new paymentGatewayData ("PROXYTIMEOUT"))))

let () = sPECIAL1_cell := lazy (Obj.repr ((new paymentGatewayData ("SPECIAL1"))))

let () = sPECIAL2_cell := lazy (Obj.repr ((new paymentGatewayData ("SPECIAL2"))))

let () = sPECIAL3_cell := lazy (Obj.repr ((new paymentGatewayData ("SPECIAL3"))))

let () = sPECIAL4_cell := lazy (Obj.repr ((new paymentGatewayData ("SPECIAL4"))))

let () = sPECIAL5_cell := lazy (Obj.repr ((new paymentGatewayData ("SPECIAL5"))))

let () = sPECIAL6_cell := lazy (Obj.repr ((new paymentGatewayData ("SPECIAL6"))))

let () = sPECIAL7_cell := lazy (Obj.repr ((new paymentGatewayData ("SPECIAL7"))))

let () = sPECIAL8_cell := lazy (Obj.repr ((new paymentGatewayData ("SPECIAL8"))))

let () = sPECIAL9_cell := lazy (Obj.repr ((new paymentGatewayData ("SPECIAL9"))))


