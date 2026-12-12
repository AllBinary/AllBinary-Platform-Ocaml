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
(* package org.allbinary.business.user.commerce.money.payment.gateway.transaction *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "PaymentTransactionKeysFactory.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "PaymentTransactionKeysFactory.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class paymentTransactionKeysFactory () =
  object
    val mutable tRXTYPE : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method tRXTYPE = tRXTYPE
    method set_tRXTYPE value' = tRXTYPE <- value'
    val mutable tENDER : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method tENDER = tENDER
    method set_tENDER value' = tENDER <- value'
    val mutable aCCT : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method aCCT = aCCT
    method set_aCCT value' = aCCT <- value'
    val mutable eXPDATE : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method eXPDATE = eXPDATE
    method set_eXPDATE value' = eXPDATE <- value'
    val mutable aMT : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method aMT = aMT
    method set_aMT value' = aMT <- value'
    val mutable aUTHCODE : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method aUTHCODE = aUTHCODE
    method set_aUTHCODE value' = aUTHCODE <- value'
    val mutable mICR : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method mICR = mICR
    method set_mICR value' = mICR <- value'
    val mutable cHECKNUM : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method cHECKNUM = cHECKNUM
    method set_cHECKNUM value' = cHECKNUM <- value'
    val mutable nAME : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method nAME = nAME
    method set_nAME value' = nAME <- value'
    val mutable sTREET : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method sTREET = sTREET
    method set_sTREET value' = sTREET <- value'
    val mutable cITY : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method cITY = cITY
    method set_cITY value' = cITY <- value'
    val mutable sTATE : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method sTATE = sTATE
    method set_sTATE value' = sTATE <- value'
    val mutable zIP : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method zIP = zIP
    method set_zIP value' = zIP <- value'
    val mutable dL : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method dL = dL
    method set_dL value' = dL <- value'
    val mutable eMAIL : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method eMAIL = eMAIL
    method set_eMAIL value' = eMAIL <- value'
    val mutable cOMMENT1 : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method cOMMENT1 = cOMMENT1
    method set_cOMMENT1 value' = cOMMENT1 <- value'
    val mutable cOMMENT2 : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method cOMMENT2 = cOMMENT2
    method set_cOMMENT2 value' = cOMMENT2 <- value'
    val mutable oRIGID : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method oRIGID = oRIGID
    method set_oRIGID value' = oRIGID <- value'
    val mutable pONUM : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method pONUM = pONUM
    method set_pONUM value' = pONUM <- value'
    val mutable dESC : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method dESC = dESC
    method set_dESC value' = dESC <- value'
    val mutable dESC1TO4 : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method dESC1TO4 = dESC1TO4
    method set_dESC1TO4 value' = dESC1TO4 <- value'
    val mutable iNVNUM : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method iNVNUM = iNVNUM
    method set_iNVNUM value' = iNVNUM <- value'
    val mutable sHIPTOZIP : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method sHIPTOZIP = sHIPTOZIP
    method set_sHIPTOZIP value' = sHIPTOZIP <- value'
    val mutable sWIPE : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method sWIPE = sWIPE
    method set_sWIPE value' = sWIPE <- value'
    val mutable tAXAMT : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method tAXAMT = tAXAMT
    method set_tAXAMT value' = tAXAMT <- value'
    val mutable cOMMCARD : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method cOMMCARD = cOMMCARD
    method set_cOMMCARD value' = cOMMCARD <- value'
    val mutable dUTYAMT : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method dUTYAMT = dUTYAMT
    method set_dUTYAMT value' = dUTYAMT <- value'
    val mutable fRIEGHTAMT : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method fRIEGHTAMT = fRIEGHTAMT
    method set_fRIEGHTAMT value' = fRIEGHTAMT <- value'
    val mutable oRDERDATE : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method oRDERDATE = oRDERDATE
    method set_oRDERDATE value' = oRDERDATE <- value'
    val mutable tAXEXEMPT : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method tAXEXEMPT = tAXEXEMPT
    method set_tAXEXEMPT value' = tAXEXEMPT <- value'
    val mutable cOUNTRYCODE : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method cOUNTRYCODE = cOUNTRYCODE
    method set_cOUNTRYCODE value' = cOUNTRYCODE <- value'
    val mutable cUSTCODE : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method cUSTCODE = cUSTCODE
    method set_cUSTCODE value' = cUSTCODE <- value'
    val mutable cVV2 : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method cVV2 = cVV2
    method set_cVV2 value' = cVV2 <- value'
    val mutable aBA : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method aBA = aBA
    method set_aBA value' = aBA <- value'
    val mutable aCCTTYPE : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method aCCTTYPE = aCCTTYPE
    method set_aCCTTYPE value' = aCCTTYPE <- value'
    val mutable dISCOUNT : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method dISCOUNT = dISCOUNT
    method set_dISCOUNT value' = dISCOUNT <- value'
    val mutable fIRSTNAME : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method fIRSTNAME = fIRSTNAME
    method set_fIRSTNAME value' = fIRSTNAME <- value'
    val mutable lASTNAME : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method lASTNAME = lASTNAME
    method set_lASTNAME value' = lASTNAME <- value'
    val mutable sHIPFROMZIP : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method sHIPFROMZIP = sHIPFROMZIP
    method set_sHIPFROMZIP value' = sHIPFROMZIP <- value'
    val mutable pRENOTE : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method pRENOTE = pRENOTE
    method set_pRENOTE value' = pRENOTE <- value'
    val mutable cHKTYPE : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method cHKTYPE = cHKTYPE
    method set_cHKTYPE value' = cHKTYPE <- value'
    val mutable dOB : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method dOB = dOB
    method set_dOB value' = dOB <- value'
    val mutable pHONENUM : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method pHONENUM = pHONENUM
    method set_pHONENUM value' = pHONENUM <- value'
    val mutable sS : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method sS = sS
    method set_sS value' = sS <- value'
    val mutable cOMPANYNAME : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method cOMPANYNAME = cOMPANYNAME
    method set_cOMPANYNAME value' = cOMPANYNAME <- value'
    val mutable cOUNTRY : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method cOUNTRY = cOUNTRY
    method set_cOUNTRY value' = cOUNTRY <- value'
    val mutable fREIGHTAMT : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method fREIGHTAMT = fREIGHTAMT
    method set_fREIGHTAMT value' = fREIGHTAMT <- value'
    val mutable sHIPTOCITY : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method sHIPTOCITY = sHIPTOCITY
    method set_sHIPTOCITY value' = sHIPTOCITY <- value'
    val mutable sHIPTOFIRSTNAME : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method sHIPTOFIRSTNAME = sHIPTOFIRSTNAME
    method set_sHIPTOFIRSTNAME value' = sHIPTOFIRSTNAME <- value'
    val mutable sHIPTOLASTNAME : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method sHIPTOLASTNAME = sHIPTOLASTNAME
    method set_sHIPTOLASTNAME value' = sHIPTOLASTNAME <- value'
    val mutable sHIPTOSTATE : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method sHIPTOSTATE = sHIPTOSTATE
    method set_sHIPTOSTATE value' = sHIPTOSTATE <- value'
    val mutable sHIPTOSTREET : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method sHIPTOSTREET = sHIPTOSTREET
    method set_sHIPTOSTREET value' = sHIPTOSTREET <- value'
    val mutable sPECIAL1 : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method sPECIAL1 = sPECIAL1
    method set_sPECIAL1 value' = sPECIAL1 <- value'
    val mutable sPECIAL2 : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method sPECIAL2 = sPECIAL2
    method set_sPECIAL2 value' = sPECIAL2 <- value'
    val mutable sPECIAL3 : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method sPECIAL3 = sPECIAL3
    method set_sPECIAL3 value' = sPECIAL3 <- value'
    val mutable pARTNER : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method pARTNER = pARTNER
    method set_pARTNER value' = pARTNER <- value'
    val mutable vENDOR : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method vENDOR = vENDOR
    method set_vENDOR value' = vENDOR <- value'
    val mutable uSER : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method uSER = uSER
    method set_uSER value' = uSER <- value'
    val mutable pWD : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method pWD = pWD
    method set_pWD value' = pWD <- value'
    val mutable cHKNUM : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method cHKNUM = cHKNUM
    method set_cHKNUM value' = cHKNUM <- value'
    val mutable aVSADDR : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method aVSADDR = aVSADDR
    method set_aVSADDR value' = aVSADDR <- value'
    val mutable aVSZIP : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method aVSZIP = aVSZIP
    method set_aVSZIP value' = aVSZIP <- value'
    val mutable pNREF : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method pNREF = pNREF
    method set_pNREF value' = pNREF <- value'
    val mutable rESPMSG : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method rESPMSG = rESPMSG
    method set_rESPMSG value' = rESPMSG <- value'
    val mutable rESULT : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method rESULT = rESULT
    method set_rESULT value' = rESULT <- value'
    val mutable oRIGRESULT : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method oRIGRESULT = oRIGRESULT
    method set_oRIGRESULT value' = oRIGRESULT <- value'
    val mutable sTATUS : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method sTATUS = sTATUS
    method set_sTATUS value' = sTATUS <- value'
    val mutable fRAUDCODE : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method fRAUDCODE = fRAUDCODE
    method set_fRAUDCODE value' = fRAUDCODE <- value'
    val mutable fRAUDMSG : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method fRAUDMSG = fRAUDMSG
    method set_fRAUDMSG value' = fRAUDMSG <- value'
    val mutable eRRCODE : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method eRRCODE = eRRCODE
    method set_eRRCODE value' = eRRCODE <- value'
    val mutable sCORE : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method sCORE = sCORE
    method set_sCORE value' = sCORE <- value'
    val mutable rEASON1 : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method rEASON1 = rEASON1
    method set_rEASON1 value' = rEASON1 <- value'
    val mutable rEASON2 : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method rEASON2 = rEASON2
    method set_rEASON2 value' = rEASON2 <- value'
    val mutable rEASON3 : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method rEASON3 = rEASON3
    method set_rEASON3 value' = rEASON3 <- value'
    val mutable eXCEPTION1 : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method eXCEPTION1 = eXCEPTION1
    method set_eXCEPTION1 value' = eXCEPTION1 <- value'
    val mutable eXCEPTION2 : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method eXCEPTION2 = eXCEPTION2
    method set_eXCEPTION2 value' = eXCEPTION2 <- value'
    val mutable eXCEPTION3 : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method eXCEPTION3 = eXCEPTION3
    method set_eXCEPTION3 value' = eXCEPTION3 <- value'
    val mutable eXCEPTION4 : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method eXCEPTION4 = eXCEPTION4
    method set_eXCEPTION4 value' = eXCEPTION4 <- value'
    val mutable eXCEPTION5 : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method eXCEPTION5 = eXCEPTION5
    method set_eXCEPTION5 value' = eXCEPTION5 <- value'
    val mutable eXCEPTION6 : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method eXCEPTION6 = eXCEPTION6
    method set_eXCEPTION6 value' = eXCEPTION6 <- value'
    val mutable eXCEPTION7 : PaymentTransactionKeys.paymentTransactionKeys = (Obj.magic 0)
    method eXCEPTION7 = eXCEPTION7
    method set_eXCEPTION7 value' = eXCEPTION7 <- value'

    initializer
      begin
        tRXTYPE <- ((new PaymentTransactionKeys.paymentTransactionKeys ("TRXTYPE")) :> PaymentTransactionKeys.paymentTransactionKeys);
        tENDER <- ((new PaymentTransactionKeys.paymentTransactionKeys ("TENDER")) :> PaymentTransactionKeys.paymentTransactionKeys);
        aCCT <- ((new PaymentTransactionKeys.paymentTransactionKeys ("ACCT")) :> PaymentTransactionKeys.paymentTransactionKeys);
        eXPDATE <- ((new PaymentTransactionKeys.paymentTransactionKeys ("EXPDATE")) :> PaymentTransactionKeys.paymentTransactionKeys);
        aMT <- ((new PaymentTransactionKeys.paymentTransactionKeys ("AMT")) :> PaymentTransactionKeys.paymentTransactionKeys);
        aUTHCODE <- ((new PaymentTransactionKeys.paymentTransactionKeys ("AUTHCODE")) :> PaymentTransactionKeys.paymentTransactionKeys);
        mICR <- ((new PaymentTransactionKeys.paymentTransactionKeys ("MICR")) :> PaymentTransactionKeys.paymentTransactionKeys);
        cHECKNUM <- ((new PaymentTransactionKeys.paymentTransactionKeys ("CHECKNUM")) :> PaymentTransactionKeys.paymentTransactionKeys);
        nAME <- ((new PaymentTransactionKeys.paymentTransactionKeys ("NAME")) :> PaymentTransactionKeys.paymentTransactionKeys);
        sTREET <- ((new PaymentTransactionKeys.paymentTransactionKeys ("STREET")) :> PaymentTransactionKeys.paymentTransactionKeys);
        cITY <- ((new PaymentTransactionKeys.paymentTransactionKeys ("CITY")) :> PaymentTransactionKeys.paymentTransactionKeys);
        sTATE <- ((new PaymentTransactionKeys.paymentTransactionKeys ("STATE")) :> PaymentTransactionKeys.paymentTransactionKeys);
        zIP <- ((new PaymentTransactionKeys.paymentTransactionKeys ("ZIP")) :> PaymentTransactionKeys.paymentTransactionKeys);
        dL <- ((new PaymentTransactionKeys.paymentTransactionKeys ("DL")) :> PaymentTransactionKeys.paymentTransactionKeys);
        eMAIL <- ((new PaymentTransactionKeys.paymentTransactionKeys ("EMAIL")) :> PaymentTransactionKeys.paymentTransactionKeys);
        cOMMENT1 <- ((new PaymentTransactionKeys.paymentTransactionKeys ("COMMENT1")) :> PaymentTransactionKeys.paymentTransactionKeys);
        cOMMENT2 <- ((new PaymentTransactionKeys.paymentTransactionKeys ("COMMENT2")) :> PaymentTransactionKeys.paymentTransactionKeys);
        oRIGID <- ((new PaymentTransactionKeys.paymentTransactionKeys ("ORIGID")) :> PaymentTransactionKeys.paymentTransactionKeys);
        pONUM <- ((new PaymentTransactionKeys.paymentTransactionKeys ("PONUM")) :> PaymentTransactionKeys.paymentTransactionKeys);
        dESC <- ((new PaymentTransactionKeys.paymentTransactionKeys ("PaymentTransactionDESC")) :> PaymentTransactionKeys.paymentTransactionKeys);
        dESC1TO4 <- ((new PaymentTransactionKeys.paymentTransactionKeys ("DESC1TO4")) :> PaymentTransactionKeys.paymentTransactionKeys);
        iNVNUM <- ((new PaymentTransactionKeys.paymentTransactionKeys ("INVNUM")) :> PaymentTransactionKeys.paymentTransactionKeys);
        sHIPTOZIP <- ((new PaymentTransactionKeys.paymentTransactionKeys ("SHIPTOZIP")) :> PaymentTransactionKeys.paymentTransactionKeys);
        sWIPE <- ((new PaymentTransactionKeys.paymentTransactionKeys ("SWIPE")) :> PaymentTransactionKeys.paymentTransactionKeys);
        tAXAMT <- ((new PaymentTransactionKeys.paymentTransactionKeys ("TAXAMT")) :> PaymentTransactionKeys.paymentTransactionKeys);
        cOMMCARD <- ((new PaymentTransactionKeys.paymentTransactionKeys ("COMMCARD")) :> PaymentTransactionKeys.paymentTransactionKeys);
        dUTYAMT <- ((new PaymentTransactionKeys.paymentTransactionKeys ("DUTYAMT")) :> PaymentTransactionKeys.paymentTransactionKeys);
        fRIEGHTAMT <- ((new PaymentTransactionKeys.paymentTransactionKeys ("FRIEGHTAMT")) :> PaymentTransactionKeys.paymentTransactionKeys);
        oRDERDATE <- ((new PaymentTransactionKeys.paymentTransactionKeys ("ORDERDATE")) :> PaymentTransactionKeys.paymentTransactionKeys);
        tAXEXEMPT <- ((new PaymentTransactionKeys.paymentTransactionKeys ("TAXEXEMPT")) :> PaymentTransactionKeys.paymentTransactionKeys);
        cOUNTRYCODE <- ((new PaymentTransactionKeys.paymentTransactionKeys ("COUNTRYCODE")) :> PaymentTransactionKeys.paymentTransactionKeys);
        cUSTCODE <- ((new PaymentTransactionKeys.paymentTransactionKeys ("CUSTCODE")) :> PaymentTransactionKeys.paymentTransactionKeys);
        cVV2 <- ((new PaymentTransactionKeys.paymentTransactionKeys ("CVV2")) :> PaymentTransactionKeys.paymentTransactionKeys);
        aBA <- ((new PaymentTransactionKeys.paymentTransactionKeys ("ABA")) :> PaymentTransactionKeys.paymentTransactionKeys);
        aCCTTYPE <- ((new PaymentTransactionKeys.paymentTransactionKeys ("ACCTTYPE")) :> PaymentTransactionKeys.paymentTransactionKeys);
        dISCOUNT <- ((new PaymentTransactionKeys.paymentTransactionKeys ("DISCOUNT")) :> PaymentTransactionKeys.paymentTransactionKeys);
        fIRSTNAME <- ((new PaymentTransactionKeys.paymentTransactionKeys ("FIRSTNAME")) :> PaymentTransactionKeys.paymentTransactionKeys);
        lASTNAME <- ((new PaymentTransactionKeys.paymentTransactionKeys ("LASNAME")) :> PaymentTransactionKeys.paymentTransactionKeys);
        sHIPFROMZIP <- ((new PaymentTransactionKeys.paymentTransactionKeys ("SHIPFROMZIP")) :> PaymentTransactionKeys.paymentTransactionKeys);
        pRENOTE <- ((new PaymentTransactionKeys.paymentTransactionKeys ("PRENOTE")) :> PaymentTransactionKeys.paymentTransactionKeys);
        cHKTYPE <- ((new PaymentTransactionKeys.paymentTransactionKeys ("CHKTYPE")) :> PaymentTransactionKeys.paymentTransactionKeys);
        dOB <- ((new PaymentTransactionKeys.paymentTransactionKeys ("DOB")) :> PaymentTransactionKeys.paymentTransactionKeys);
        pHONENUM <- ((new PaymentTransactionKeys.paymentTransactionKeys ("PHONENUM")) :> PaymentTransactionKeys.paymentTransactionKeys);
        sS <- ((new PaymentTransactionKeys.paymentTransactionKeys ("SS")) :> PaymentTransactionKeys.paymentTransactionKeys);
        cOMPANYNAME <- ((new PaymentTransactionKeys.paymentTransactionKeys ("COMPANYNAME")) :> PaymentTransactionKeys.paymentTransactionKeys);
        cOUNTRY <- ((new PaymentTransactionKeys.paymentTransactionKeys ("COUNTRY")) :> PaymentTransactionKeys.paymentTransactionKeys);
        fREIGHTAMT <- ((new PaymentTransactionKeys.paymentTransactionKeys ("FREIGHTAMT")) :> PaymentTransactionKeys.paymentTransactionKeys);
        sHIPTOCITY <- ((new PaymentTransactionKeys.paymentTransactionKeys ("SHIPTOCITY")) :> PaymentTransactionKeys.paymentTransactionKeys);
        sHIPTOFIRSTNAME <- ((new PaymentTransactionKeys.paymentTransactionKeys ("SHIPTOFIRSTNAME")) :> PaymentTransactionKeys.paymentTransactionKeys);
        sHIPTOLASTNAME <- ((new PaymentTransactionKeys.paymentTransactionKeys ("SHIPTOLASTNAME")) :> PaymentTransactionKeys.paymentTransactionKeys);
        sHIPTOSTATE <- ((new PaymentTransactionKeys.paymentTransactionKeys ("SHIPTOSTATE")) :> PaymentTransactionKeys.paymentTransactionKeys);
        sHIPTOSTREET <- ((new PaymentTransactionKeys.paymentTransactionKeys ("SHIPTOSTREET")) :> PaymentTransactionKeys.paymentTransactionKeys);
        sPECIAL1 <- ((new PaymentTransactionKeys.paymentTransactionKeys ("SPECIAL1")) :> PaymentTransactionKeys.paymentTransactionKeys);
        sPECIAL2 <- ((new PaymentTransactionKeys.paymentTransactionKeys ("SPECIAL2")) :> PaymentTransactionKeys.paymentTransactionKeys);
        sPECIAL3 <- ((new PaymentTransactionKeys.paymentTransactionKeys ("SPECIAL3")) :> PaymentTransactionKeys.paymentTransactionKeys);
        pARTNER <- ((new PaymentTransactionKeys.paymentTransactionKeys ("PARTNER")) :> PaymentTransactionKeys.paymentTransactionKeys);
        vENDOR <- ((new PaymentTransactionKeys.paymentTransactionKeys ("VENDOR")) :> PaymentTransactionKeys.paymentTransactionKeys);
        uSER <- ((new PaymentTransactionKeys.paymentTransactionKeys ("USER")) :> PaymentTransactionKeys.paymentTransactionKeys);
        pWD <- ((new PaymentTransactionKeys.paymentTransactionKeys ("PWD")) :> PaymentTransactionKeys.paymentTransactionKeys);
        cHKNUM <- ((new PaymentTransactionKeys.paymentTransactionKeys ("CHKNUM")) :> PaymentTransactionKeys.paymentTransactionKeys);
        aVSADDR <- ((new PaymentTransactionKeys.paymentTransactionKeys ("AVSADDR")) :> PaymentTransactionKeys.paymentTransactionKeys);
        aVSZIP <- ((new PaymentTransactionKeys.paymentTransactionKeys ("AVSZIP")) :> PaymentTransactionKeys.paymentTransactionKeys);
        pNREF <- ((new PaymentTransactionKeys.paymentTransactionKeys ("PNREF")) :> PaymentTransactionKeys.paymentTransactionKeys);
        rESPMSG <- ((new PaymentTransactionKeys.paymentTransactionKeys ("RESPMSG")) :> PaymentTransactionKeys.paymentTransactionKeys);
        rESULT <- ((new PaymentTransactionKeys.paymentTransactionKeys ("RESULT")) :> PaymentTransactionKeys.paymentTransactionKeys);
        oRIGRESULT <- ((new PaymentTransactionKeys.paymentTransactionKeys ("ORIGRESULT")) :> PaymentTransactionKeys.paymentTransactionKeys);
        sTATUS <- ((new PaymentTransactionKeys.paymentTransactionKeys ("STATUS")) :> PaymentTransactionKeys.paymentTransactionKeys);
        fRAUDCODE <- ((new PaymentTransactionKeys.paymentTransactionKeys ("FRAUDCODE")) :> PaymentTransactionKeys.paymentTransactionKeys);
        fRAUDMSG <- ((new PaymentTransactionKeys.paymentTransactionKeys ("FRAUDMSG")) :> PaymentTransactionKeys.paymentTransactionKeys);
        eRRCODE <- ((new PaymentTransactionKeys.paymentTransactionKeys ("ERRCODE")) :> PaymentTransactionKeys.paymentTransactionKeys);
        sCORE <- ((new PaymentTransactionKeys.paymentTransactionKeys ("SCORE")) :> PaymentTransactionKeys.paymentTransactionKeys);
        rEASON1 <- ((new PaymentTransactionKeys.paymentTransactionKeys ("REASON1")) :> PaymentTransactionKeys.paymentTransactionKeys);
        rEASON2 <- ((new PaymentTransactionKeys.paymentTransactionKeys ("REASON2")) :> PaymentTransactionKeys.paymentTransactionKeys);
        rEASON3 <- ((new PaymentTransactionKeys.paymentTransactionKeys ("REASON3")) :> PaymentTransactionKeys.paymentTransactionKeys);
        eXCEPTION1 <- ((new PaymentTransactionKeys.paymentTransactionKeys ("EXCEPTION1")) :> PaymentTransactionKeys.paymentTransactionKeys);
        eXCEPTION2 <- ((new PaymentTransactionKeys.paymentTransactionKeys ("EXCEPTION2")) :> PaymentTransactionKeys.paymentTransactionKeys);
        eXCEPTION3 <- ((new PaymentTransactionKeys.paymentTransactionKeys ("EXCEPTION3")) :> PaymentTransactionKeys.paymentTransactionKeys);
        eXCEPTION4 <- ((new PaymentTransactionKeys.paymentTransactionKeys ("EXCEPTION4")) :> PaymentTransactionKeys.paymentTransactionKeys);
        eXCEPTION5 <- ((new PaymentTransactionKeys.paymentTransactionKeys ("EXCEPTION5")) :> PaymentTransactionKeys.paymentTransactionKeys);
        eXCEPTION6 <- ((new PaymentTransactionKeys.paymentTransactionKeys ("EXCEPTION6")) :> PaymentTransactionKeys.paymentTransactionKeys);
        eXCEPTION7 <- ((new PaymentTransactionKeys.paymentTransactionKeys ("EXCEPTION7")) :> PaymentTransactionKeys.paymentTransactionKeys);
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionKeysFactory"
  end
let () = java_register_constructor "PaymentTransactionKeysFactory" (fun arguments -> Obj.repr (new paymentTransactionKeysFactory (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "PaymentTransactionKeysFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new paymentTransactionKeysFactory ())))


