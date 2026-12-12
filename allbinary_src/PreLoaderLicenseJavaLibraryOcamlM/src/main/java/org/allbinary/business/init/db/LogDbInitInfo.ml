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

let iNITFILE : string = "logdbinitdata.dat"
let get_iNITFILE () = iNITFILE
let () = java_register_static "LogDbInitInfo.get_iNITFILE" (fun _ -> Obj.repr (get_iNITFILE ()))
let jskip_logDbInitInfo : bool ref = ref false
class logDbInitInfo () =
  object
    inherit DbInitInfo.dbInitInfo (iNITFILE, true)
    
    

    initializer
      begin
        let jskip = !jskip_logDbInitInfo in jskip_logDbInitInfo := false;
        ();
        if not jskip then begin ();
        (* super(...) is the inherit clause *) ()
        end
      end
    method jvmBinaryClassName () = "org.allbinary.business.init.db.LogDbInitInfo"
  end
(* Java overloaded constructors: an OCaml class has one constructor *)
let jinit_logDbInitInfo_1 (jself : Obj.t) ((read : bool)) : unit =
  let self : logDbInitInfo = Obj.magic jself in
  ignore self [@@warning "-26-27-32"]
let () = java_register_constructor "LogDbInitInfo" (fun arguments -> Obj.repr (new logDbInitInfo (Obj.obj arguments)))
let new_logDbInitInfo_1 jarguments =
  let self = new logDbInitInfo () in
  jinit_logDbInitInfo_1 (Obj.repr self) jarguments;
  self
let () = java_register_constructor "LogDbInitInfo:1" (fun arguments -> Obj.repr (new_logDbInitInfo_1 (Obj.obj arguments)))


