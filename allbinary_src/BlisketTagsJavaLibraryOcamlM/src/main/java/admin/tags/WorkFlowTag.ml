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
(* package admin.tags *)

open Allbinary_java [@@warning "-33"]
(* import admin.taghelpers.WorkFlowHelperFactory *)

class workFlowTag () =
  object (self)
    inherit TableTag.tableTag ()
    

    initializer
      begin
        ();
        ignore (self#setTagHelperFactory ((new WorkFlowHelperFactory.workFlowHelperFactory ())));
        ignore (self#setTagRequestHelperFactory ((new WorkFlowHelperFactory.workFlowHelperFactory ())))
      end
    method jvmBinaryClassName () = "admin.tags.WorkFlowTag"
  end
let () = java_register_constructor "WorkFlowTag" (fun arguments -> Obj.repr (new workFlowTag (Obj.obj arguments)))


