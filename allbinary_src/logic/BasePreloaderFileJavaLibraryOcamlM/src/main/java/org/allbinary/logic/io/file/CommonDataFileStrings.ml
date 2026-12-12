(*
 
  AllBinary Open License Version 1 
  Copyright (c) 2026 AllBinary 
   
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

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "CommonDataFileStrings.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "CommonDataFileStrings.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class commonDataFileStrings () =
  object
    val mutable xML : string = ""
    method xML = xML
    method set_xML value' = xML <- value'
    val mutable _XML : string = ""
    method _XML = _XML
    method set__XML value' = _XML <- value'
    val mutable jSON : string = ""
    method jSON = jSON
    method set_jSON value' = jSON <- value'
    val mutable _JSON : string = ""
    method _JSON = _JSON
    method set__JSON value' = _JSON <- value'
    val mutable xSL : string = ""
    method xSL = xSL
    method set_xSL value' = xSL <- value'
    val mutable _XSL : string = ""
    method _XSL = _XSL
    method set__XSL value' = _XSL <- value'
    val mutable jAVA : string = ""
    method jAVA = jAVA
    method set_jAVA value' = jAVA <- value'
    val mutable _JAVA : string = ""
    method _JAVA = _JAVA
    method set__JAVA value' = _JAVA <- value'
    val mutable kT : string = ""
    method kT = kT
    method set_kT value' = kT <- value'
    val mutable _KT : string = ""
    method _KT = _KT
    method set__KT value' = _KT <- value'
    val mutable tS : string = ""
    method tS = tS
    method set_tS value' = tS <- value'
    val mutable _TS : string = ""
    method _TS = _TS
    method set__TS value' = _TS <- value'
    val mutable jS : string = ""
    method jS = jS
    method set_jS value' = jS <- value'
    val mutable _JS : string = ""
    method _JS = _JS
    method set__JS value' = _JS <- value'
    val mutable cPP : string = ""
    method cPP = cPP
    method set_cPP value' = cPP <- value'
    val mutable _CPP : string = ""
    method _CPP = _CPP
    method set__CPP value' = _CPP <- value'
    val mutable h : string = ""
    method h = h
    method set_h value' = h <- value'
    val mutable _H : string = ""
    method _H = _H
    method set__H value' = _H <- value'
    val mutable pY : string = ""
    method pY = pY
    method set_pY value' = pY <- value'
    val mutable _PY : string = ""
    method _PY = _PY
    method set__PY value' = _PY <- value'
    val mutable gO : string = ""
    method gO = gO
    method set_gO value' = gO <- value'
    val mutable _GO : string = ""
    method _GO = _GO
    method set__GO value' = _GO <- value'
    val mutable cS : string = ""
    method cS = cS
    method set_cS value' = cS <- value'
    val mutable _CS : string = ""
    method _CS = _CS
    method set__CS value' = _CS <- value'
    val mutable aDB : string = ""
    method aDB = aDB
    method set_aDB value' = aDB <- value'
    val mutable _ADB : string = ""
    method _ADB = _ADB
    method set__ADB value' = _ADB <- value'
    val mutable aDS : string = ""
    method aDS = aDS
    method set_aDS value' = aDS <- value'
    val mutable _ADS : string = ""
    method _ADS = _ADS
    method set__ADS value' = _ADS <- value'
    val mutable aDA : string = ""
    method aDA = aDA
    method set_aDA value' = aDA <- value'
    val mutable _ADA : string = ""
    method _ADA = _ADA
    method set__ADA value' = _ADA <- value'
    val mutable rUST : string = ""
    method rUST = rUST
    method set_rUST value' = rUST <- value'
    val mutable _RUST : string = ""
    method _RUST = _RUST
    method set__RUST value' = _RUST <- value'
    val mutable c : string = ""
    method c = c
    method set_c value' = c <- value'
    val mutable _C : string = ""
    method _C = _C
    method set__C value' = _C <- value'
    val mutable cSHARP : string = ""
    method cSHARP = cSHARP
    method set_cSHARP value' = cSHARP <- value'
    val mutable _CSHARP : string = ""
    method _CSHARP = _CSHARP
    method set__CSHARP value' = _CSHARP <- value'
    val mutable eRL : string = ""
    method eRL = eRL
    method set_eRL value' = eRL <- value'
    val mutable _ERL : string = ""
    method _ERL = _ERL
    method set__ERL value' = _ERL <- value'
    val mutable hS : string = ""
    method hS = hS
    method set_hS value' = hS <- value'
    val mutable _HS : string = ""
    method _HS = _HS
    method set__HS value' = _HS <- value'
    val mutable hX : string = ""
    method hX = hX
    method set_hX value' = hX <- value'
    val mutable _HX : string = ""
    method _HX = _HX
    method set__HX value' = _HX <- value'
    val mutable lUA : string = ""
    method lUA = lUA
    method set_lUA value' = lUA <- value'
    val mutable _LUA : string = ""
    method _LUA = _LUA
    method set__LUA value' = _LUA <- value'
    val mutable pAS : string = ""
    method pAS = pAS
    method set_pAS value' = pAS <- value'
    val mutable _PAS : string = ""
    method _PAS = _PAS
    method set__PAS value' = _PAS <- value'
    val mutable mL : string = ""
    method mL = mL
    method set_mL value' = mL <- value'
    val mutable _ML : string = ""
    method _ML = _ML
    method set__ML value' = _ML <- value'
    val mutable pL : string = ""
    method pL = pL
    method set_pL value' = pL <- value'
    val mutable _PL : string = ""
    method _PL = _PL
    method set__PL value' = _PL <- value'
    val mutable rB : string = ""
    method rB = rB
    method set_rB value' = rB <- value'
    val mutable _RB : string = ""
    method _RB = _RB
    method set__RB value' = _RB <- value'
    val mutable zIG : string = ""
    method zIG = zIG
    method set_zIG value' = zIG <- value'
    val mutable _ZIG : string = ""
    method _ZIG = _ZIG
    method set__ZIG value' = _ZIG <- value'
    val mutable pM : string = ""
    method pM = pM
    method set_pM value' = pM <- value'
    val mutable _PM : string = ""
    method _PM = _PM
    method set__PM value' = _PM <- value'
    val mutable kTS : string = ""
    method kTS = kTS
    method set_kTS value' = kTS <- value'
    val mutable _KTS : string = ""
    method _KTS = _KTS
    method set__KTS value' = _KTS <- value'
    val mutable cBL : string = ""
    method cBL = cBL
    method set_cBL value' = cBL <- value'
    val mutable _CBL : string = ""
    method _CBL = _CBL
    method set__CBL value' = _CBL <- value'
    val mutable cOB : string = ""
    method cOB = cOB
    method set_cOB value' = cOB <- value'
    val mutable _COB : string = ""
    method _COB = _COB
    method set__COB value' = _COB <- value'
    val mutable f90 : string = ""
    method f90 = f90
    method set_f90 value' = f90 <- value'
    val mutable _F90 : string = ""
    method _F90 = _F90
    method set__F90 value' = _F90 <- value'
    val mutable f : string = ""
    method f = f
    method set_f value' = f <- value'
    val mutable _F : string = ""
    method _F = _F
    method set__F value' = _F <- value'
    val mutable dART : string = ""
    method dART = dART
    method set_dART value' = dART <- value'
    val mutable _DART : string = ""
    method _DART = _DART
    method set__DART value' = _DART <- value'
    val mutable eX : string = ""
    method eX = eX
    method set_eX value' = eX <- value'
    val mutable _EX : string = ""
    method _EX = _EX
    method set__EX value' = _EX <- value'
    val mutable eXS : string = ""
    method eXS = eXS
    method set_eXS value' = eXS <- value'
    val mutable _EXS : string = ""
    method _EXS = _EXS
    method set__EXS value' = _EXS <- value'
    val mutable m : string = ""
    method m = m
    method set_m value' = m <- value'
    val mutable _M : string = ""
    method _M = _M
    method set__M value' = _M <- value'
    val mutable sWIFT : string = ""
    method sWIFT = sWIFT
    method set_sWIFT value' = sWIFT <- value'
    val mutable _SWIFT : string = ""
    method _SWIFT = _SWIFT
    method set__SWIFT value' = _SWIFT <- value'
    val mutable aSM : string = ""
    method aSM = aSM
    method set_aSM value' = aSM <- value'
    val mutable _ASM : string = ""
    method _ASM = _ASM
    method set__ASM value' = _ASM <- value'
    val mutable s : string = ""
    method s = s
    method set_s value' = s <- value'
    val mutable _S : string = ""
    method _S = _S
    method set__S value' = _S <- value'
    val mutable nIM : string = ""
    method nIM = nIM
    method set_nIM value' = nIM <- value'
    val mutable _NIM : string = ""
    method _NIM = _NIM
    method set__NIM value' = _NIM <- value'
    val mutable vALA : string = ""
    method vALA = vALA
    method set_vALA value' = vALA <- value'
    val mutable _VALA : string = ""
    method _VALA = _VALA
    method set__VALA value' = _VALA <- value'
    val mutable lISP : string = ""
    method lISP = lISP
    method set_lISP value' = lISP <- value'
    val mutable _LISP : string = ""
    method _LISP = _LISP
    method set__LISP value' = _LISP <- value'
    val mutable rKT : string = ""
    method rKT = rKT
    method set_rKT value' = rKT <- value'
    val mutable _RKT : string = ""
    method _RKT = _RKT
    method set__RKT value' = _RKT <- value'
    val mutable sCM : string = ""
    method sCM = sCM
    method set_sCM value' = sCM <- value'
    val mutable _SCM : string = ""
    method _SCM = _SCM
    method set__SCM value' = _SCM <- value'
    val mutable aS : string = ""
    method aS = aS
    method set_aS value' = aS <- value'
    val mutable _AS : string = ""
    method _AS = _AS
    method set__AS value' = _AS <- value'
    val mutable oBX : string = ""
    method oBX = oBX
    method set_oBX value' = oBX <- value'
    val mutable _OBX : string = ""
    method _OBX = _OBX
    method set__OBX value' = _OBX <- value'
    val mutable sCALA : string = ""
    method sCALA = sCALA
    method set_sCALA value' = sCALA <- value'
    val mutable _SCALA : string = ""
    method _SCALA = _SCALA
    method set__SCALA value' = _SCALA <- value'
    val mutable gROOVY : string = ""
    method gROOVY = gROOVY
    method set_gROOVY value' = gROOVY <- value'
    val mutable _GROOVY : string = ""
    method _GROOVY = _GROOVY
    method set__GROOVY value' = _GROOVY <- value'
    val mutable jL : string = ""
    method jL = jL
    method set_jL value' = jL <- value'
    val mutable _JL : string = ""
    method _JL = _JL
    method set__JL value' = _JL <- value'
    val mutable tCL : string = ""
    method tCL = tCL
    method set_tCL value' = tCL <- value'
    val mutable _TCL : string = ""
    method _TCL = _TCL
    method set__TCL value' = _TCL <- value'
    val mutable wREN : string = ""
    method wREN = wREN
    method set_wREN value' = wREN <- value'
    val mutable _WREN : string = ""
    method _WREN = _WREN
    method set__WREN value' = _WREN <- value'
    val mutable jANET : string = ""
    method jANET = jANET
    method set_jANET value' = jANET <- value'
    val mutable _JANET : string = ""
    method _JANET = _JANET
    method set__JANET value' = _JANET <- value'
    val mutable gR : string = ""
    method gR = gR
    method set_gR value' = gR <- value'
    val mutable _GR : string = ""
    method _GR = _GR
    method set__GR value' = _GR <- value'
    val mutable eLM : string = ""
    method eLM = eLM
    method set_eLM value' = eLM <- value'
    val mutable _ELM : string = ""
    method _ELM = _ELM
    method set__ELM value' = _ELM <- value'
    val mutable kOTLIN : string = ""
    method kOTLIN = kOTLIN
    method set_kOTLIN value' = kOTLIN <- value'
    val mutable tYPESCRIPT : string = ""
    method tYPESCRIPT = tYPESCRIPT
    method set_tYPESCRIPT value' = tYPESCRIPT <- value'
    val mutable jAVASCRIPT : string = ""
    method jAVASCRIPT = jAVASCRIPT
    method set_jAVASCRIPT value' = jAVASCRIPT <- value'
    val mutable c_PLUS_PLUS : string = ""
    method c_PLUS_PLUS = c_PLUS_PLUS
    method set_c_PLUS_PLUS value' = c_PLUS_PLUS <- value'
    val mutable pYTHON : string = ""
    method pYTHON = pYTHON
    method set_pYTHON value' = pYTHON <- value'
    val mutable c_SHARP : string = ""
    method c_SHARP = c_SHARP
    method set_c_SHARP value' = c_SHARP <- value'
    val mutable rUST_NAME : string = ""
    method rUST_NAME = rUST_NAME
    method set_rUST_NAME value' = rUST_NAME <- value'
    val mutable rUBY : string = ""
    method rUBY = rUBY
    method set_rUBY value' = rUBY <- value'
    val mutable pERL : string = ""
    method pERL = pERL
    method set_pERL value' = pERL <- value'
    val mutable oBJECT_PASCAL : string = ""
    method oBJECT_PASCAL = oBJECT_PASCAL
    method set_oBJECT_PASCAL value' = oBJECT_PASCAL <- value'
    val mutable oCAML : string = ""
    method oCAML = oCAML
    method set_oCAML value' = oCAML <- value'
    val mutable hASKELL : string = ""
    method hASKELL = hASKELL
    method set_hASKELL value' = hASKELL <- value'
    val mutable hAXE : string = ""
    method hAXE = hAXE
    method set_hAXE value' = hAXE <- value'
    val mutable eRLANG : string = ""
    method eRLANG = eRLANG
    method set_eRLANG value' = eRLANG <- value'
    val mutable cOBOL : string = ""
    method cOBOL = cOBOL
    method set_cOBOL value' = cOBOL <- value'
    val mutable fORTRAN : string = ""
    method fORTRAN = fORTRAN
    method set_fORTRAN value' = fORTRAN <- value'
    val mutable eLIXIR : string = ""
    method eLIXIR = eLIXIR
    method set_eLIXIR value' = eLIXIR <- value'
    val mutable oBJECTIVE_C : string = ""
    method oBJECTIVE_C = oBJECTIVE_C
    method set_oBJECTIVE_C value' = oBJECTIVE_C <- value'
    val mutable rACKET : string = ""
    method rACKET = rACKET
    method set_rACKET value' = rACKET <- value'
    val mutable sCHEME : string = ""
    method sCHEME = sCHEME
    method set_sCHEME value' = sCHEME <- value'
    val mutable aCTIONSCRIPT : string = ""
    method aCTIONSCRIPT = aCTIONSCRIPT
    method set_aCTIONSCRIPT value' = aCTIONSCRIPT <- value'
    val mutable oBERON_PLUS : string = ""
    method oBERON_PLUS = oBERON_PLUS
    method set_oBERON_PLUS value' = oBERON_PLUS <- value'
    val mutable jULIA : string = ""
    method jULIA = jULIA
    method set_jULIA value' = jULIA <- value'
    val mutable gRAIN : string = ""
    method gRAIN = gRAIN
    method set_gRAIN value' = gRAIN <- value'
    val mutable cPLUSPLUS : string = ""
    method cPLUSPLUS = cPLUSPLUS
    method set_cPLUSPLUS value' = cPLUSPLUS <- value'
    val mutable gOLANG : string = ""
    method gOLANG = gOLANG
    method set_gOLANG value' = gOLANG <- value'
    val mutable cSHARP_ALIAS : string = ""
    method cSHARP_ALIAS = cSHARP_ALIAS
    method set_cSHARP_ALIAS value' = cSHARP_ALIAS <- value'
    val mutable c23 : string = ""
    method c23 = c23
    method set_c23 value' = c23 <- value'
    val mutable pASCAL : string = ""
    method pASCAL = pASCAL
    method set_pASCAL value' = pASCAL <- value'
    val mutable oBJECT_PASCAL_ALIAS : string = ""
    method oBJECT_PASCAL_ALIAS = oBJECT_PASCAL_ALIAS
    method set_oBJECT_PASCAL_ALIAS value' = oBJECT_PASCAL_ALIAS <- value'
    val mutable oBJC : string = ""
    method oBJC = oBJC
    method set_oBJC value' = oBJC <- value'
    val mutable oBJECTIVE_C_ALIAS : string = ""
    method oBJECTIVE_C_ALIAS = oBJECTIVE_C_ALIAS
    method set_oBJECTIVE_C_ALIAS value' = oBJECTIVE_C_ALIAS <- value'
    val mutable aSSEMBLY : string = ""
    method aSSEMBLY = aSSEMBLY
    method set_aSSEMBLY value' = aSSEMBLY <- value'
    val mutable cOMMON_LISP : string = ""
    method cOMMON_LISP = cOMMON_LISP
    method set_cOMMON_LISP value' = cOMMON_LISP <- value'
    val mutable oBERON : string = ""
    method oBERON = oBERON
    method set_oBERON value' = oBERON <- value'
    val mutable oBERON_PLUS_ALIAS : string = ""
    method oBERON_PLUS_ALIAS = oBERON_PLUS_ALIAS
    method set_oBERON_PLUS_ALIAS value' = oBERON_PLUS_ALIAS <- value'
    val mutable kT_SHORT_NAME : string = ""
    method kT_SHORT_NAME = kT_SHORT_NAME
    method set_kT_SHORT_NAME value' = kT_SHORT_NAME <- value'
    val mutable tS_SHORT_NAME : string = ""
    method tS_SHORT_NAME = tS_SHORT_NAME
    method set_tS_SHORT_NAME value' = tS_SHORT_NAME <- value'
    val mutable jS_SHORT_NAME : string = ""
    method jS_SHORT_NAME = jS_SHORT_NAME
    method set_jS_SHORT_NAME value' = jS_SHORT_NAME <- value'
    val mutable cPP_SHORT_NAME : string = ""
    method cPP_SHORT_NAME = cPP_SHORT_NAME
    method set_cPP_SHORT_NAME value' = cPP_SHORT_NAME <- value'
    val mutable pY_SHORT_NAME : string = ""
    method pY_SHORT_NAME = pY_SHORT_NAME
    method set_pY_SHORT_NAME value' = pY_SHORT_NAME <- value'
    val mutable gO_SHORT_NAME : string = ""
    method gO_SHORT_NAME = gO_SHORT_NAME
    method set_gO_SHORT_NAME value' = gO_SHORT_NAME <- value'
    val mutable cS_SHORT_NAME : string = ""
    method cS_SHORT_NAME = cS_SHORT_NAME
    method set_cS_SHORT_NAME value' = cS_SHORT_NAME <- value'
    val mutable aDA_SHORT_NAME : string = ""
    method aDA_SHORT_NAME = aDA_SHORT_NAME
    method set_aDA_SHORT_NAME value' = aDA_SHORT_NAME <- value'
    val mutable rUST_SHORT_NAME : string = ""
    method rUST_SHORT_NAME = rUST_SHORT_NAME
    method set_rUST_SHORT_NAME value' = rUST_SHORT_NAME <- value'
    val mutable lUA_SHORT_NAME : string = ""
    method lUA_SHORT_NAME = lUA_SHORT_NAME
    method set_lUA_SHORT_NAME value' = lUA_SHORT_NAME <- value'
    val mutable c_SHORT_NAME : string = ""
    method c_SHORT_NAME = c_SHORT_NAME
    method set_c_SHORT_NAME value' = c_SHORT_NAME <- value'
    val mutable zIG_SHORT_NAME : string = ""
    method zIG_SHORT_NAME = zIG_SHORT_NAME
    method set_zIG_SHORT_NAME value' = zIG_SHORT_NAME <- value'
    val mutable rB_SHORT_NAME : string = ""
    method rB_SHORT_NAME = rB_SHORT_NAME
    method set_rB_SHORT_NAME value' = rB_SHORT_NAME <- value'
    val mutable pL_SHORT_NAME : string = ""
    method pL_SHORT_NAME = pL_SHORT_NAME
    method set_pL_SHORT_NAME value' = pL_SHORT_NAME <- value'
    val mutable pAS_SHORT_NAME : string = ""
    method pAS_SHORT_NAME = pAS_SHORT_NAME
    method set_pAS_SHORT_NAME value' = pAS_SHORT_NAME <- value'
    val mutable mL_SHORT_NAME : string = ""
    method mL_SHORT_NAME = mL_SHORT_NAME
    method set_mL_SHORT_NAME value' = mL_SHORT_NAME <- value'
    val mutable hS_SHORT_NAME : string = ""
    method hS_SHORT_NAME = hS_SHORT_NAME
    method set_hS_SHORT_NAME value' = hS_SHORT_NAME <- value'
    val mutable hX_SHORT_NAME : string = ""
    method hX_SHORT_NAME = hX_SHORT_NAME
    method set_hX_SHORT_NAME value' = hX_SHORT_NAME <- value'
    val mutable eRL_SHORT_NAME : string = ""
    method eRL_SHORT_NAME = eRL_SHORT_NAME
    method set_eRL_SHORT_NAME value' = eRL_SHORT_NAME <- value'
    val mutable cBL_SHORT_NAME : string = ""
    method cBL_SHORT_NAME = cBL_SHORT_NAME
    method set_cBL_SHORT_NAME value' = cBL_SHORT_NAME <- value'
    val mutable f90_SHORT_NAME : string = ""
    method f90_SHORT_NAME = f90_SHORT_NAME
    method set_f90_SHORT_NAME value' = f90_SHORT_NAME <- value'
    val mutable dART_SHORT_NAME : string = ""
    method dART_SHORT_NAME = dART_SHORT_NAME
    method set_dART_SHORT_NAME value' = dART_SHORT_NAME <- value'
    val mutable eX_SHORT_NAME : string = ""
    method eX_SHORT_NAME = eX_SHORT_NAME
    method set_eX_SHORT_NAME value' = eX_SHORT_NAME <- value'
    val mutable oBJC_SHORT_NAME : string = ""
    method oBJC_SHORT_NAME = oBJC_SHORT_NAME
    method set_oBJC_SHORT_NAME value' = oBJC_SHORT_NAME <- value'
    val mutable sWIFT_SHORT_NAME : string = ""
    method sWIFT_SHORT_NAME = sWIFT_SHORT_NAME
    method set_sWIFT_SHORT_NAME value' = sWIFT_SHORT_NAME <- value'
    val mutable aSM_SHORT_NAME : string = ""
    method aSM_SHORT_NAME = aSM_SHORT_NAME
    method set_aSM_SHORT_NAME value' = aSM_SHORT_NAME <- value'
    val mutable nIM_SHORT_NAME : string = ""
    method nIM_SHORT_NAME = nIM_SHORT_NAME
    method set_nIM_SHORT_NAME value' = nIM_SHORT_NAME <- value'
    val mutable vALA_SHORT_NAME : string = ""
    method vALA_SHORT_NAME = vALA_SHORT_NAME
    method set_vALA_SHORT_NAME value' = vALA_SHORT_NAME <- value'
    val mutable lISP_SHORT_NAME : string = ""
    method lISP_SHORT_NAME = lISP_SHORT_NAME
    method set_lISP_SHORT_NAME value' = lISP_SHORT_NAME <- value'
    val mutable rKT_SHORT_NAME : string = ""
    method rKT_SHORT_NAME = rKT_SHORT_NAME
    method set_rKT_SHORT_NAME value' = rKT_SHORT_NAME <- value'
    val mutable sCM_SHORT_NAME : string = ""
    method sCM_SHORT_NAME = sCM_SHORT_NAME
    method set_sCM_SHORT_NAME value' = sCM_SHORT_NAME <- value'
    val mutable aS_SHORT_NAME : string = ""
    method aS_SHORT_NAME = aS_SHORT_NAME
    method set_aS_SHORT_NAME value' = aS_SHORT_NAME <- value'
    val mutable oBX_SHORT_NAME : string = ""
    method oBX_SHORT_NAME = oBX_SHORT_NAME
    method set_oBX_SHORT_NAME value' = oBX_SHORT_NAME <- value'
    val mutable sCALA_SHORT_NAME : string = ""
    method sCALA_SHORT_NAME = sCALA_SHORT_NAME
    method set_sCALA_SHORT_NAME value' = sCALA_SHORT_NAME <- value'
    val mutable gROOVY_SHORT_NAME : string = ""
    method gROOVY_SHORT_NAME = gROOVY_SHORT_NAME
    method set_gROOVY_SHORT_NAME value' = gROOVY_SHORT_NAME <- value'
    val mutable jL_SHORT_NAME : string = ""
    method jL_SHORT_NAME = jL_SHORT_NAME
    method set_jL_SHORT_NAME value' = jL_SHORT_NAME <- value'
    val mutable tCL_SHORT_NAME : string = ""
    method tCL_SHORT_NAME = tCL_SHORT_NAME
    method set_tCL_SHORT_NAME value' = tCL_SHORT_NAME <- value'
    val mutable wREN_SHORT_NAME : string = ""
    method wREN_SHORT_NAME = wREN_SHORT_NAME
    method set_wREN_SHORT_NAME value' = wREN_SHORT_NAME <- value'
    val mutable jANET_SHORT_NAME : string = ""
    method jANET_SHORT_NAME = jANET_SHORT_NAME
    method set_jANET_SHORT_NAME value' = jANET_SHORT_NAME <- value'
    val mutable gR_SHORT_NAME : string = ""
    method gR_SHORT_NAME = gR_SHORT_NAME
    method set_gR_SHORT_NAME value' = gR_SHORT_NAME <- value'
    val mutable eLM_SHORT_NAME : string = ""
    method eLM_SHORT_NAME = eLM_SHORT_NAME
    method set_eLM_SHORT_NAME value' = eLM_SHORT_NAME <- value'
    val mutable uNCRYPTED_EXTENSION : string = ""
    method uNCRYPTED_EXTENSION = uNCRYPTED_EXTENSION
    method set_uNCRYPTED_EXTENSION value' = uNCRYPTED_EXTENSION <- value'
    val mutable eNCRYPTED_EXTENSION : string = ""
    method eNCRYPTED_EXTENSION = eNCRYPTED_EXTENSION
    method set_eNCRYPTED_EXTENSION value' = eNCRYPTED_EXTENSION <- value'

    initializer
      begin
        xML <- "xml";
        _XML <- ".xml";
        jSON <- "json";
        _JSON <- ".json";
        xSL <- "xsl";
        _XSL <- ".xsl";
        jAVA <- "java";
        _JAVA <- ".java";
        kT <- "kt";
        _KT <- ".kt";
        tS <- "ts";
        _TS <- ".ts";
        jS <- "js";
        _JS <- ".js";
        cPP <- "cpp";
        _CPP <- ".cpp";
        h <- "h";
        _H <- ".h";
        pY <- "py";
        _PY <- ".py";
        gO <- "go";
        _GO <- ".go";
        cS <- "cs";
        _CS <- ".cs";
        aDB <- "adb";
        _ADB <- ".adb";
        aDS <- "ads";
        _ADS <- ".ads";
        aDA <- "ada";
        _ADA <- ".ada";
        rUST <- "rs";
        _RUST <- ".rs";
        c <- "c";
        _C <- ".c";
        cSHARP <- "cs";
        _CSHARP <- ".cs";
        eRL <- "erl";
        _ERL <- ".erl";
        hS <- "hs";
        _HS <- ".hs";
        hX <- "hx";
        _HX <- ".hx";
        lUA <- "lua";
        _LUA <- ".lua";
        pAS <- "pas";
        _PAS <- ".pas";
        mL <- "ml";
        _ML <- ".ml";
        pL <- "pl";
        _PL <- ".pl";
        rB <- "rb";
        _RB <- ".rb";
        zIG <- "zig";
        _ZIG <- ".zig";
        pM <- "pm";
        _PM <- ".pm";
        kTS <- "kts";
        _KTS <- ".kts";
        cBL <- "cbl";
        _CBL <- ".cbl";
        cOB <- "cob";
        _COB <- ".cob";
        f90 <- "f90";
        _F90 <- ".f90";
        f <- "f";
        _F <- ".f";
        dART <- "dart";
        _DART <- ".dart";
        eX <- "ex";
        _EX <- ".ex";
        eXS <- "exs";
        _EXS <- ".exs";
        m <- "m";
        _M <- ".m";
        sWIFT <- "swift";
        _SWIFT <- ".swift";
        aSM <- "asm";
        _ASM <- ".asm";
        s <- "s";
        _S <- ".s";
        nIM <- "nim";
        _NIM <- ".nim";
        vALA <- "vala";
        _VALA <- ".vala";
        lISP <- "lisp";
        _LISP <- ".lisp";
        rKT <- "rkt";
        _RKT <- ".rkt";
        sCM <- "scm";
        _SCM <- ".scm";
        aS <- "as";
        _AS <- ".as";
        oBX <- "obx";
        _OBX <- ".obx";
        sCALA <- "scala";
        _SCALA <- ".scala";
        gROOVY <- "groovy";
        _GROOVY <- ".groovy";
        jL <- "jl";
        _JL <- ".jl";
        tCL <- "tcl";
        _TCL <- ".tcl";
        wREN <- "wren";
        _WREN <- ".wren";
        jANET <- "janet";
        _JANET <- ".janet";
        gR <- "gr";
        _GR <- ".gr";
        eLM <- "elm";
        _ELM <- ".elm";
        kOTLIN <- "kotlin";
        tYPESCRIPT <- "typescript";
        jAVASCRIPT <- "javascript";
        c_PLUS_PLUS <- "c++";
        pYTHON <- "python";
        c_SHARP <- "c#";
        rUST_NAME <- "rust";
        rUBY <- "ruby";
        pERL <- "perl";
        oBJECT_PASCAL <- "objectpascal";
        oCAML <- "ocaml";
        hASKELL <- "haskell";
        hAXE <- "haxe";
        eRLANG <- "erlang";
        cOBOL <- "cobol";
        fORTRAN <- "fortran";
        eLIXIR <- "elixir";
        oBJECTIVE_C <- "objective-c";
        rACKET <- "racket";
        sCHEME <- "scheme";
        aCTIONSCRIPT <- "actionscript";
        oBERON_PLUS <- "oberon+";
        jULIA <- "julia";
        gRAIN <- "grain";
        cPLUSPLUS <- "cplusplus";
        gOLANG <- "golang";
        cSHARP_ALIAS <- "csharp";
        c23 <- "c23";
        pASCAL <- "pascal";
        oBJECT_PASCAL_ALIAS <- "object pascal";
        oBJC <- "objc";
        oBJECTIVE_C_ALIAS <- "objectivec";
        aSSEMBLY <- "assembly";
        cOMMON_LISP <- "common lisp";
        oBERON <- "oberon";
        oBERON_PLUS_ALIAS <- "oberonplus";
        kT_SHORT_NAME <- "Kt";
        tS_SHORT_NAME <- "Ts";
        jS_SHORT_NAME <- "Js";
        cPP_SHORT_NAME <- "Cpp";
        pY_SHORT_NAME <- "Py";
        gO_SHORT_NAME <- "Go";
        cS_SHORT_NAME <- "Cs";
        aDA_SHORT_NAME <- "Ada";
        rUST_SHORT_NAME <- "Rust";
        lUA_SHORT_NAME <- "Lua";
        c_SHORT_NAME <- "C";
        zIG_SHORT_NAME <- "Zig";
        rB_SHORT_NAME <- "Rb";
        pL_SHORT_NAME <- "Pl";
        pAS_SHORT_NAME <- "Pas";
        mL_SHORT_NAME <- "Ml";
        hS_SHORT_NAME <- "Hs";
        hX_SHORT_NAME <- "Hx";
        eRL_SHORT_NAME <- "Erl";
        cBL_SHORT_NAME <- "Cbl";
        f90_SHORT_NAME <- "F90";
        dART_SHORT_NAME <- "Dart";
        eX_SHORT_NAME <- "Ex";
        oBJC_SHORT_NAME <- "ObjC";
        sWIFT_SHORT_NAME <- "Swift";
        aSM_SHORT_NAME <- "Asm";
        nIM_SHORT_NAME <- "Nim";
        vALA_SHORT_NAME <- "Vala";
        lISP_SHORT_NAME <- "Lisp";
        rKT_SHORT_NAME <- "Rkt";
        sCM_SHORT_NAME <- "Scm";
        aS_SHORT_NAME <- "As";
        oBX_SHORT_NAME <- "Obx";
        sCALA_SHORT_NAME <- "Scala";
        gROOVY_SHORT_NAME <- "Groovy";
        jL_SHORT_NAME <- "Jl";
        tCL_SHORT_NAME <- "Tcl";
        wREN_SHORT_NAME <- "Wren";
        jANET_SHORT_NAME <- "Janet";
        gR_SHORT_NAME <- "Gr";
        eLM_SHORT_NAME <- "Elm";
        uNCRYPTED_EXTENSION <- xML;
        eNCRYPTED_EXTENSION <- "abd";
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.io.file.CommonDataFileStrings"
  end
let () = java_register_constructor "CommonDataFileStrings" (fun arguments -> Obj.repr (new commonDataFileStrings (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "CommonDataFileStrings.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new commonDataFileStrings ())))


