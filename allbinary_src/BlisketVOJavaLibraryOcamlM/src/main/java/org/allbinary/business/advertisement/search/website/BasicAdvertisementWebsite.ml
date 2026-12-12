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
(* package org.allbinary.business.advertisement.search.website *)

open Allbinary_java [@@warning "-33"]

class basicAdvertisementWebsite ((websiteId_arg : string)) =
  object
    val mutable websiteId : string = ""
    method websiteId = websiteId
    method set_websiteId value' = websiteId <- value'
    
    

    method toString () : string =
        begin
        websiteId
        end

    initializer
      begin
        ();
        websiteId <- websiteId_arg
      end
    method jvmBinaryClassName () = "org.allbinary.business.advertisement.search.website.BasicAdvertisementWebsite"
  end
let () = java_register_constructor "BasicAdvertisementWebsite" (fun arguments -> Obj.repr (new basicAdvertisementWebsite (Obj.obj arguments)))


