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
(* package taghelpers.transform.info *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.util.HashMap *)
(* import javax.servlet.jsp.PageContext *)
(* import org.allbinary.logic.system.security.licensing.LicensingException *)
(* import admin.taghelpers.TagHelperFactoryInterface *)
(* import admin.taghelpers.HelperFactory *)

let cLASSNAME : string = "taghelpers.transform.info.TransformInfoRequestHelper"
let get_cLASSNAME () = cLASSNAME
let () = java_register_static "TransformInfoRequestHelperFactory.get_cLASSNAME" (fun _ -> Obj.repr (get_cLASSNAME ()))
let fACTORYNAME : string = "TransformInfoRequestHelperFactory"
let get_fACTORYNAME () = fACTORYNAME
let () = java_register_static "TransformInfoRequestHelperFactory.get_fACTORYNAME" (fun _ -> Obj.repr (get_fACTORYNAME ()))
class transformInfoRequestHelperFactory () =
  object
    
    

    method getInstance : 'any2. java_hash_map * 'any2 -> Obj.t = fun ((hashMap : java_hash_map), pageContext) ->
        let pageContext = Obj.repr pageContext in
        begin
        (Obj.repr ((HelperFactory.getInstance (fACTORYNAME, cLASSNAME, hashMap, (Obj.magic pageContext)))))
        end [@@warning "-20"]

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "taghelpers.transform.info.TransformInfoRequestHelperFactory"
  end
let () = java_register_constructor "TransformInfoRequestHelperFactory" (fun arguments -> Obj.repr (new transformInfoRequestHelperFactory (Obj.obj arguments)))


