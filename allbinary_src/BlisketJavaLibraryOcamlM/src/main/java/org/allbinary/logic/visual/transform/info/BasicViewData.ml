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
(* package org.allbinary.logic.visual.transform.info *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "BasicViewData.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "BasicViewData.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class basicViewData () =
  object
    val mutable gENERICDIR : string = ""
    method gENERICDIR = gENERICDIR
    method set_gENERICDIR value' = gENERICDIR <- value'
    val mutable uSERDIR : string = ""
    method uSERDIR = uSERDIR
    method set_uSERDIR value' = uSERDIR <- value'
    val mutable aDDRESSDIR : string = ""
    method aDDRESSDIR = aDDRESSDIR
    method set_aDDRESSDIR value' = aDDRESSDIR <- value'
    val mutable bILLINGADDRESSDIR : string = ""
    method bILLINGADDRESSDIR = bILLINGADDRESSDIR
    method set_bILLINGADDRESSDIR value' = bILLINGADDRESSDIR <- value'
    val mutable sHIPPINGADDRESSDIR : string = ""
    method sHIPPINGADDRESSDIR = sHIPPINGADDRESSDIR
    method set_sHIPPINGADDRESSDIR value' = sHIPPINGADDRESSDIR <- value'
    val mutable cOMMERCEDIR : string = ""
    method cOMMERCEDIR = cOMMERCEDIR
    method set_cOMMERCEDIR value' = cOMMERCEDIR <- value'
    val mutable iNVENTORYDIR : string = ""
    method iNVENTORYDIR = iNVENTORYDIR
    method set_iNVENTORYDIR value' = iNVENTORYDIR <- value'
    val mutable bASKETDIR : string = ""
    method bASKETDIR = bASKETDIR
    method set_bASKETDIR value' = bASKETDIR <- value'
    val mutable iTEMDIR : string = ""
    method iTEMDIR = iTEMDIR
    method set_iTEMDIR value' = iTEMDIR <- value'
    val mutable mONEYDIR : string = ""
    method mONEYDIR = mONEYDIR
    method set_mONEYDIR value' = mONEYDIR <- value'
    val mutable sHIPPINGDIR : string = ""
    method sHIPPINGDIR = sHIPPINGDIR
    method set_sHIPPINGDIR value' = sHIPPINGDIR <- value'
    val mutable oRDERDIR : string = ""
    method oRDERDIR = oRDERDIR
    method set_oRDERDIR value' = oRDERDIR <- value'
    val mutable oRDEREMAILDIR : string = ""
    method oRDEREMAILDIR = oRDEREMAILDIR
    method set_oRDEREMAILDIR value' = oRDEREMAILDIR <- value'
    val mutable oRDERHISTORYDIR : string = ""
    method oRDERHISTORYDIR = oRDERHISTORYDIR
    method set_oRDERHISTORYDIR value' = oRDERHISTORYDIR <- value'
    val mutable oRDERREVIEWDIR : string = ""
    method oRDERREVIEWDIR = oRDERREVIEWDIR
    method set_oRDERREVIEWDIR value' = oRDERREVIEWDIR <- value'
    val mutable pAYMENTDIR : string = ""
    method pAYMENTDIR = pAYMENTDIR
    method set_pAYMENTDIR value' = pAYMENTDIR <- value'
    val mutable gENERATIONDIR : string = ""
    method gENERATIONDIR = gENERATIONDIR
    method set_gENERATIONDIR value' = gENERATIONDIR <- value'
    val mutable pRODUCTSDIR : string = ""
    method pRODUCTSDIR = pRODUCTSDIR
    method set_pRODUCTSDIR value' = pRODUCTSDIR <- value'
    val mutable iGNOREXMLXSL : string = ""
    method iGNOREXMLXSL = iGNOREXMLXSL
    method set_iGNOREXMLXSL value' = iGNOREXMLXSL <- value'
    val mutable rEVIEWORDERVIEWXSL : string = ""
    method rEVIEWORDERVIEWXSL = rEVIEWORDERVIEWXSL
    method set_rEVIEWORDERVIEWXSL value' = rEVIEWORDERVIEWXSL <- value'
    val mutable oRDERVIEWXSL : string = ""
    method oRDERVIEWXSL = oRDERVIEWXSL
    method set_oRDERVIEWXSL value' = oRDERVIEWXSL <- value'
    val mutable iNVENTORYXSL : string = ""
    method iNVENTORYXSL = iNVENTORYXSL
    method set_iNVENTORYXSL value' = iNVENTORYXSL <- value'
    val mutable bASKETXSL : string = ""
    method bASKETXSL = bASKETXSL
    method set_bASKETXSL value' = bASKETXSL <- value'
    val mutable cHECKOUTBASKETXSL : string = ""
    method cHECKOUTBASKETXSL = cHECKOUTBASKETXSL
    method set_cHECKOUTBASKETXSL value' = cHECKOUTBASKETXSL <- value'
    val mutable mINIBASKETXSL : string = ""
    method mINIBASKETXSL = mINIBASKETXSL
    method set_mINIBASKETXSL value' = mINIBASKETXSL <- value'
    val mutable bILLINGADDRESSCHANGEFORMXSL : string = ""
    method bILLINGADDRESSCHANGEFORMXSL = bILLINGADDRESSCHANGEFORMXSL
    method set_bILLINGADDRESSCHANGEFORMXSL value' = bILLINGADDRESSCHANGEFORMXSL <- value'
    val mutable bILLINGADDRESSINPUTFORMXSL : string = ""
    method bILLINGADDRESSINPUTFORMXSL = bILLINGADDRESSINPUTFORMXSL
    method set_bILLINGADDRESSINPUTFORMXSL value' = bILLINGADDRESSINPUTFORMXSL <- value'
    val mutable bILLINGADDRESSVIEWXSL : string = ""
    method bILLINGADDRESSVIEWXSL = bILLINGADDRESSVIEWXSL
    method set_bILLINGADDRESSVIEWXSL value' = bILLINGADDRESSVIEWXSL <- value'
    val mutable sHIPPINGADDRESSCHANGEFORMXSL : string = ""
    method sHIPPINGADDRESSCHANGEFORMXSL = sHIPPINGADDRESSCHANGEFORMXSL
    method set_sHIPPINGADDRESSCHANGEFORMXSL value' = sHIPPINGADDRESSCHANGEFORMXSL <- value'
    val mutable sHIPPINGADDRESSINPUTFORMXSL : string = ""
    method sHIPPINGADDRESSINPUTFORMXSL = sHIPPINGADDRESSINPUTFORMXSL
    method set_sHIPPINGADDRESSINPUTFORMXSL value' = sHIPPINGADDRESSINPUTFORMXSL <- value'
    val mutable sHIPPINGADDRESSVIEWXSL : string = ""
    method sHIPPINGADDRESSVIEWXSL = sHIPPINGADDRESSVIEWXSL
    method set_sHIPPINGADDRESSVIEWXSL value' = sHIPPINGADDRESSVIEWXSL <- value'
    val mutable nEWTAXADDRESSXSL : string = ""
    method nEWTAXADDRESSXSL = nEWTAXADDRESSXSL
    method set_nEWTAXADDRESSXSL value' = nEWTAXADDRESSXSL <- value'
    val mutable eDITTAXADDRESSXSL : string = ""
    method eDITTAXADDRESSXSL = eDITTAXADDRESSXSL
    method set_eDITTAXADDRESSXSL value' = eDITTAXADDRESSXSL <- value'
    val mutable sHIPPINGMETHODSXSL : string = ""
    method sHIPPINGMETHODSXSL = sHIPPINGMETHODSXSL
    method set_sHIPPINGMETHODSXSL value' = sHIPPINGMETHODSXSL <- value'
    val mutable oRDERCUSTOMEREMAILVIEWXSL : string = ""
    method oRDERCUSTOMEREMAILVIEWXSL = oRDERCUSTOMEREMAILVIEWXSL
    method set_oRDERCUSTOMEREMAILVIEWXSL value' = oRDERCUSTOMEREMAILVIEWXSL <- value'
    val mutable oRDERMANAGEREMAILVIEWXSL : string = ""
    method oRDERMANAGEREMAILVIEWXSL = oRDERMANAGEREMAILVIEWXSL
    method set_oRDERMANAGEREMAILVIEWXSL value' = oRDERMANAGEREMAILVIEWXSL <- value'
    val mutable eDITCUSTOMERXSL : string = ""
    method eDITCUSTOMERXSL = eDITCUSTOMERXSL
    method set_eDITCUSTOMERXSL value' = eDITCUSTOMERXSL <- value'
    val mutable oRDERHISTORYXSL : string = ""
    method oRDERHISTORYXSL = oRDERHISTORYXSL
    method set_oRDERHISTORYXSL value' = oRDERHISTORYXSL <- value'
    val mutable pAYMENTVIEWXSL : string = ""
    method pAYMENTVIEWXSL = pAYMENTVIEWXSL
    method set_pAYMENTVIEWXSL value' = pAYMENTVIEWXSL <- value'
    val mutable sUMMARYXSL : string = ""
    method sUMMARYXSL = sUMMARYXSL
    method set_sUMMARYXSL value' = sUMMARYXSL <- value'
    val mutable pAYMENTGATEWAYOPTIONSXSL : string = ""
    method pAYMENTGATEWAYOPTIONSXSL = pAYMENTGATEWAYOPTIONSXSL
    method set_pAYMENTGATEWAYOPTIONSXSL value' = pAYMENTGATEWAYOPTIONSXSL <- value'
    val mutable mAKEPAYMENTVIEWXSL : string = ""
    method mAKEPAYMENTVIEWXSL = mAKEPAYMENTVIEWXSL
    method set_mAKEPAYMENTVIEWXSL value' = mAKEPAYMENTVIEWXSL <- value'
    

    initializer
      begin
        gENERICDIR <- "generic/";
        uSERDIR <- (gENERICDIR ^ "user/");
        aDDRESSDIR <- (uSERDIR ^ "address/");
        bILLINGADDRESSDIR <- (aDDRESSDIR ^ "billing/");
        sHIPPINGADDRESSDIR <- (aDDRESSDIR ^ "shipping/");
        cOMMERCEDIR <- (uSERDIR ^ "commerce/");
        iNVENTORYDIR <- (cOMMERCEDIR ^ "inventory/");
        bASKETDIR <- (iNVENTORYDIR ^ "basket/");
        iTEMDIR <- (iNVENTORYDIR ^ "item/");
        mONEYDIR <- (cOMMERCEDIR ^ "money/");
        sHIPPINGDIR <- (cOMMERCEDIR ^ "shipping/");
        oRDERDIR <- (iNVENTORYDIR ^ "order/");
        oRDEREMAILDIR <- (oRDERDIR ^ "email/");
        oRDERHISTORYDIR <- (oRDERDIR ^ "history/");
        oRDERREVIEWDIR <- (oRDERDIR ^ "review/");
        pAYMENTDIR <- (mONEYDIR ^ "payment/");
        gENERATIONDIR <- (gENERICDIR ^ "generation/");
        pRODUCTSDIR <- (gENERICDIR ^ "products/");
        iGNOREXMLXSL <- (gENERICDIR ^ "ignoreXmlView.xsl");
        rEVIEWORDERVIEWXSL <- (oRDERREVIEWDIR ^ "reviewOrderView.xsl");
        oRDERVIEWXSL <- rEVIEWORDERVIEWXSL;
        iNVENTORYXSL <- (iNVENTORYDIR ^ "inventory.xsl");
        bASKETXSL <- (bASKETDIR ^ "basket.xsl");
        cHECKOUTBASKETXSL <- (bASKETDIR ^ "staticBasket.xsl");
        mINIBASKETXSL <- (bASKETDIR ^ "miniBasket.xsl");
        bILLINGADDRESSCHANGEFORMXSL <- (bILLINGADDRESSDIR ^ "billingAddressChangeForm.xsl");
        bILLINGADDRESSINPUTFORMXSL <- (bILLINGADDRESSDIR ^ "billingAddressInputForm.xsl");
        bILLINGADDRESSVIEWXSL <- (bILLINGADDRESSDIR ^ "billingAddressView.xsl");
        sHIPPINGADDRESSCHANGEFORMXSL <- (sHIPPINGADDRESSDIR ^ "shippingAddressChangeForm.xsl");
        sHIPPINGADDRESSINPUTFORMXSL <- (sHIPPINGADDRESSDIR ^ "shippingAddressInputForm.xsl");
        sHIPPINGADDRESSVIEWXSL <- (sHIPPINGADDRESSDIR ^ "shippingAddressView.xsl");
        nEWTAXADDRESSXSL <- (sHIPPINGADDRESSDIR ^ "newTaxAddressView.xsl");
        eDITTAXADDRESSXSL <- (sHIPPINGADDRESSDIR ^ "editTaxAddressView.xsl");
        sHIPPINGMETHODSXSL <- (sHIPPINGDIR ^ "shippingMethods.xsl");
        oRDERCUSTOMEREMAILVIEWXSL <- (oRDEREMAILDIR ^ "orderCustomerEmailView.xsl");
        oRDERMANAGEREMAILVIEWXSL <- (oRDEREMAILDIR ^ "orderManagerEmailView.xsl");
        eDITCUSTOMERXSL <- (uSERDIR ^ "editCustomerInputForm.xsl");
        oRDERHISTORYXSL <- (oRDERHISTORYDIR ^ "orderHistory.xsl");
        pAYMENTVIEWXSL <- (pAYMENTDIR ^ "paymentView.xsl");
        sUMMARYXSL <- (iTEMDIR ^ "summary/summary.xsl");
        pAYMENTGATEWAYOPTIONSXSL <- (pAYMENTDIR ^ "paymentGatewayOptions.xsl");
        mAKEPAYMENTVIEWXSL <- ((pAYMENTDIR ^ "invoice/") ^ "makePayment.xsl");
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.visual.transform.info.BasicViewData"
  end
let () = java_register_constructor "BasicViewData" (fun arguments -> Obj.repr (new basicViewData (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "BasicViewData.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new basicViewData ())))


