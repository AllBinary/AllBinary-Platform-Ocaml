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
(* package org.allbinary.business.installer *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.business.init.db.DatabaseConnectionInfoInterface *)
(* import org.allbinary.business.init.db.InitDbHelperFactory *)
(* import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface *)
(* import org.allbinary.logic.system.security.licensing.LicensingException *)

let jskip_dynamicInitDb : bool ref = ref false
class dynamicInitDb ((abeClientInformation : AbeClientInformationInterface.abeClientInformationInterface)) =
  object (self)
    inherit InitDb.initDb ()
    
    

    initializer
      begin
        let jskip = !jskip_dynamicInitDb in jskip_dynamicInitDb := false;
        ();
        if not jskip then begin ();
        ignore (self#setHelper ((InitDbHelperFactory.getInstance_j1 (abeClientInformation))))
        end
      end
    method jvmBinaryClassName () = "org.allbinary.business.installer.DynamicInitDb"
  end
(* Java overloaded constructors: an OCaml class has one constructor *)
let jinit_dynamicInitDb_2 (jself : Obj.t) ((abeClientInformation : AbeClientInformationInterface.abeClientInformationInterface), (databaseConnectionInfoInterface : DatabaseConnectionInfoInterface.databaseConnectionInfoInterface)) : unit =
  let self : dynamicInitDb = Obj.magic jself in
        ignore (self#setHelper ((InitDbHelperFactory.getInstance_j2 (abeClientInformation, databaseConnectionInfoInterface))));
  ignore self [@@warning "-26-27-32"]
let () = java_register_constructor "DynamicInitDb" (fun arguments -> Obj.repr (new dynamicInitDb (Obj.obj arguments)))
let new_dynamicInitDb_2 ((abeClientInformation : AbeClientInformationInterface.abeClientInformationInterface), (databaseConnectionInfoInterface : DatabaseConnectionInfoInterface.databaseConnectionInfoInterface)) =
  jskip_dynamicInitDb := true;
  let self = new dynamicInitDb ((Obj.magic abeClientInformation)) in
        ignore (self#setHelper ((InitDbHelperFactory.getInstance_j2 (abeClientInformation, databaseConnectionInfoInterface))));
  self [@@warning "-26-27"]
let () = java_register_constructor "DynamicInitDb:2" (fun arguments -> Obj.repr (new_dynamicInitDb_2 (Obj.obj arguments)))


