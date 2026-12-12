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
(* import admin.taghelpers.InitHelperFactory *)

class initTag () =
  object (self)
    inherit TableTag.tableTag ()
    

    initializer
      begin
        ();
        ignore (self#setTagHelperFactory ((new InitHelperFactory.initHelperFactory ())));
        ignore (self#setTagRequestHelperFactory ((new InitHelperFactory.initHelperFactory ())))
      end
    method jvmBinaryClassName () = "admin.tags.InitTag"
  end
let () = java_register_constructor "InitTag" (fun arguments -> Obj.repr (new initTag (Obj.obj arguments)))


