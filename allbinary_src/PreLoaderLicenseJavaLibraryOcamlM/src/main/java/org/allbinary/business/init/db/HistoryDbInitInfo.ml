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
(* package org.allbinary.business.init.db *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]

let iNITFILE : string = "historydbinitdata.dat"
let get_iNITFILE () = iNITFILE
let () = java_register_static "HistoryDbInitInfo.get_iNITFILE" (fun _ -> Obj.repr (get_iNITFILE ()))
let jskip_historyDbInitInfo : bool ref = ref false
class historyDbInitInfo () =
  object
    inherit DbInitInfo.dbInitInfo (iNITFILE, true)
    
    

    initializer
      begin
        let jskip = !jskip_historyDbInitInfo in jskip_historyDbInitInfo := false;
        ();
        if not jskip then begin ();
        (* super(...) is the inherit clause *) ()
        end
      end
    method jvmBinaryClassName () = "org.allbinary.business.init.db.HistoryDbInitInfo"
  end
(* Java overloaded constructors: an OCaml class has one constructor *)
let jinit_historyDbInitInfo_1 (jself : Obj.t) ((read : bool)) : unit =
  let self : historyDbInitInfo = Obj.magic jself in
  ignore self [@@warning "-26-27-32"]
let () = java_register_constructor "HistoryDbInitInfo" (fun arguments -> Obj.repr (new historyDbInitInfo (Obj.obj arguments)))
let new_historyDbInitInfo_1 jarguments =
  let self = new historyDbInitInfo () in
  jinit_historyDbInitInfo_1 (Obj.repr self) jarguments;
  self
let () = java_register_constructor "HistoryDbInitInfo:1" (fun arguments -> Obj.repr (new_historyDbInitInfo_1 (Obj.obj arguments)))


