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

let iNITFILE : string = "inventorydbinitdata.dat"
let get_iNITFILE () = iNITFILE
let () = java_register_static "InventoryDbInitInfo.get_iNITFILE" (fun _ -> Obj.repr (get_iNITFILE ()))
let jskip_inventoryDbInitInfo : bool ref = ref false
class inventoryDbInitInfo () =
  object
    inherit DbInitInfo.dbInitInfo (iNITFILE, true)
    
    

    initializer
      begin
        let jskip = !jskip_inventoryDbInitInfo in jskip_inventoryDbInitInfo := false;
        ();
        if not jskip then begin ();
        (* super(...) is the inherit clause *) ()
        end
      end
    method jvmBinaryClassName () = "org.allbinary.business.init.db.InventoryDbInitInfo"
  end
(* Java overloaded constructors: an OCaml class has one constructor *)
let jinit_inventoryDbInitInfo_1 (jself : Obj.t) ((read : bool)) : unit =
  let self : inventoryDbInitInfo = Obj.magic jself in
  ignore self [@@warning "-26-27-32"]
let () = java_register_constructor "InventoryDbInitInfo" (fun arguments -> Obj.repr (new inventoryDbInitInfo (Obj.obj arguments)))
let new_inventoryDbInitInfo_1 jarguments =
  let self = new inventoryDbInitInfo () in
  jinit_inventoryDbInitInfo_1 (Obj.repr self) jarguments;
  self
let () = java_register_constructor "InventoryDbInitInfo:1" (fun arguments -> Obj.repr (new_inventoryDbInitInfo_1 (Obj.obj arguments)))


