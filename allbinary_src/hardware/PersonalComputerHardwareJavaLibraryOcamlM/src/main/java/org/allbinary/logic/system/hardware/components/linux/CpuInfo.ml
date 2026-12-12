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

let pROCESSOR_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_pROCESSOR : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !pROCESSOR_cell with Lazy.Undefined -> java_null)
let set_pROCESSOR value' = pROCESSOR_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "CpuInfo.get_pROCESSOR" (fun _ -> Obj.repr (get_pROCESSOR ()))
let () = java_register_static "CpuInfo.set_pROCESSOR" (fun value' -> set_pROCESSOR value'; Obj.repr ())
let vENDORID_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_vENDORID : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !vENDORID_cell with Lazy.Undefined -> java_null)
let set_vENDORID value' = vENDORID_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "CpuInfo.get_vENDORID" (fun _ -> Obj.repr (get_vENDORID ()))
let () = java_register_static "CpuInfo.set_vENDORID" (fun value' -> set_vENDORID value'; Obj.repr ())
let cPUFAMILY_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_cPUFAMILY : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !cPUFAMILY_cell with Lazy.Undefined -> java_null)
let set_cPUFAMILY value' = cPUFAMILY_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "CpuInfo.get_cPUFAMILY" (fun _ -> Obj.repr (get_cPUFAMILY ()))
let () = java_register_static "CpuInfo.set_cPUFAMILY" (fun value' -> set_cPUFAMILY value'; Obj.repr ())
let mODEL_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_mODEL : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !mODEL_cell with Lazy.Undefined -> java_null)
let set_mODEL value' = mODEL_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "CpuInfo.get_mODEL" (fun _ -> Obj.repr (get_mODEL ()))
let () = java_register_static "CpuInfo.set_mODEL" (fun value' -> set_mODEL value'; Obj.repr ())
let mODELNAME_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_mODELNAME : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !mODELNAME_cell with Lazy.Undefined -> java_null)
let set_mODELNAME value' = mODELNAME_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "CpuInfo.get_mODELNAME" (fun _ -> Obj.repr (get_mODELNAME ()))
let () = java_register_static "CpuInfo.set_mODELNAME" (fun value' -> set_mODELNAME value'; Obj.repr ())
let sTEPPING_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_sTEPPING : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !sTEPPING_cell with Lazy.Undefined -> java_null)
let set_sTEPPING value' = sTEPPING_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "CpuInfo.get_sTEPPING" (fun _ -> Obj.repr (get_sTEPPING ()))
let () = java_register_static "CpuInfo.set_sTEPPING" (fun value' -> set_sTEPPING value'; Obj.repr ())
let cPUMHZ_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_cPUMHZ : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !cPUMHZ_cell with Lazy.Undefined -> java_null)
let set_cPUMHZ value' = cPUMHZ_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "CpuInfo.get_cPUMHZ" (fun _ -> Obj.repr (get_cPUMHZ ()))
let () = java_register_static "CpuInfo.set_cPUMHZ" (fun value' -> set_cPUMHZ value'; Obj.repr ())
let cACHESIZE_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_cACHESIZE : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !cACHESIZE_cell with Lazy.Undefined -> java_null)
let set_cACHESIZE value' = cACHESIZE_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "CpuInfo.get_cACHESIZE" (fun _ -> Obj.repr (get_cACHESIZE ()))
let () = java_register_static "CpuInfo.set_cACHESIZE" (fun value' -> set_cACHESIZE value'; Obj.repr ())
let fDIVBUG_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_fDIVBUG : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !fDIVBUG_cell with Lazy.Undefined -> java_null)
let set_fDIVBUG value' = fDIVBUG_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "CpuInfo.get_fDIVBUG" (fun _ -> Obj.repr (get_fDIVBUG ()))
let () = java_register_static "CpuInfo.set_fDIVBUG" (fun value' -> set_fDIVBUG value'; Obj.repr ())
let hLTBUG_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_hLTBUG : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !hLTBUG_cell with Lazy.Undefined -> java_null)
let set_hLTBUG value' = hLTBUG_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "CpuInfo.get_hLTBUG" (fun _ -> Obj.repr (get_hLTBUG ()))
let () = java_register_static "CpuInfo.set_hLTBUG" (fun value' -> set_hLTBUG value'; Obj.repr ())
let f00FBUG_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_f00FBUG : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !f00FBUG_cell with Lazy.Undefined -> java_null)
let set_f00FBUG value' = f00FBUG_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "CpuInfo.get_f00FBUG" (fun _ -> Obj.repr (get_f00FBUG ()))
let () = java_register_static "CpuInfo.set_f00FBUG" (fun value' -> set_f00FBUG value'; Obj.repr ())
let cOMABUG_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_cOMABUG : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !cOMABUG_cell with Lazy.Undefined -> java_null)
let set_cOMABUG value' = cOMABUG_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "CpuInfo.get_cOMABUG" (fun _ -> Obj.repr (get_cOMABUG ()))
let () = java_register_static "CpuInfo.set_cOMABUG" (fun value' -> set_cOMABUG value'; Obj.repr ())
let fPU_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_fPU : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !fPU_cell with Lazy.Undefined -> java_null)
let set_fPU value' = fPU_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "CpuInfo.get_fPU" (fun _ -> Obj.repr (get_fPU ()))
let () = java_register_static "CpuInfo.set_fPU" (fun value' -> set_fPU value'; Obj.repr ())
let fPUEXCEPTION_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_fPUEXCEPTION : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !fPUEXCEPTION_cell with Lazy.Undefined -> java_null)
let set_fPUEXCEPTION value' = fPUEXCEPTION_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "CpuInfo.get_fPUEXCEPTION" (fun _ -> Obj.repr (get_fPUEXCEPTION ()))
let () = java_register_static "CpuInfo.set_fPUEXCEPTION" (fun value' -> set_fPUEXCEPTION value'; Obj.repr ())
let cPUIDLEVEL_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_cPUIDLEVEL : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !cPUIDLEVEL_cell with Lazy.Undefined -> java_null)
let set_cPUIDLEVEL value' = cPUIDLEVEL_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "CpuInfo.get_cPUIDLEVEL" (fun _ -> Obj.repr (get_cPUIDLEVEL ()))
let () = java_register_static "CpuInfo.set_cPUIDLEVEL" (fun value' -> set_cPUIDLEVEL value'; Obj.repr ())
let wP_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_wP : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !wP_cell with Lazy.Undefined -> java_null)
let set_wP value' = wP_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "CpuInfo.get_wP" (fun _ -> Obj.repr (get_wP ()))
let () = java_register_static "CpuInfo.set_wP" (fun value' -> set_wP value'; Obj.repr ())
let fLAGS_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_fLAGS : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !fLAGS_cell with Lazy.Undefined -> java_null)
let set_fLAGS value' = fLAGS_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "CpuInfo.get_fLAGS" (fun _ -> Obj.repr (get_fLAGS ()))
let () = java_register_static "CpuInfo.set_fLAGS" (fun value' -> set_fLAGS value'; Obj.repr ())
let bOGOMIPS_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_bOGOMIPS : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !bOGOMIPS_cell with Lazy.Undefined -> java_null)
let set_bOGOMIPS value' = bOGOMIPS_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "CpuInfo.get_bOGOMIPS" (fun _ -> Obj.repr (get_bOGOMIPS ()))
let () = java_register_static "CpuInfo.set_bOGOMIPS" (fun value' -> set_bOGOMIPS value'; Obj.repr ())
class cpuInfo ((name_arg : string)) =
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
        name <- name_arg
      end
    method jvmBinaryClassName () = "org.allbinary.logic.system.hardware.components.linux.CpuInfo"
  end
let () = java_register_constructor "CpuInfo" (fun arguments -> Obj.repr (new cpuInfo (Obj.obj arguments)))

let () = pROCESSOR_cell := lazy (Obj.repr ((new cpuInfo ("processor"))))

let () = vENDORID_cell := lazy (Obj.repr ((new cpuInfo ("vendor_id"))))

let () = cPUFAMILY_cell := lazy (Obj.repr ((new cpuInfo ("cpu family"))))

let () = mODEL_cell := lazy (Obj.repr ((new cpuInfo ("model"))))

let () = mODELNAME_cell := lazy (Obj.repr ((new cpuInfo ("model name"))))

let () = sTEPPING_cell := lazy (Obj.repr ((new cpuInfo ("stepping"))))

let () = cPUMHZ_cell := lazy (Obj.repr ((new cpuInfo ("cpu MHz"))))

let () = cACHESIZE_cell := lazy (Obj.repr ((new cpuInfo ("cache size"))))

let () = fDIVBUG_cell := lazy (Obj.repr ((new cpuInfo ("fdiv_bug"))))

let () = hLTBUG_cell := lazy (Obj.repr ((new cpuInfo ("hlt_bug"))))

let () = f00FBUG_cell := lazy (Obj.repr ((new cpuInfo ("f00f_bug"))))

let () = cOMABUG_cell := lazy (Obj.repr ((new cpuInfo ("coma_bug"))))

let () = fPU_cell := lazy (Obj.repr ((new cpuInfo ("fpu"))))

let () = fPUEXCEPTION_cell := lazy (Obj.repr ((new cpuInfo ("fpu_exception"))))

let () = cPUIDLEVEL_cell := lazy (Obj.repr ((new cpuInfo ("cache size"))))

let () = wP_cell := lazy (Obj.repr ((new cpuInfo ("yes"))))

let () = fLAGS_cell := lazy (Obj.repr ((new cpuInfo ("flags"))))

let () = bOGOMIPS_cell := lazy (Obj.repr ((new cpuInfo ("bogomips"))))


