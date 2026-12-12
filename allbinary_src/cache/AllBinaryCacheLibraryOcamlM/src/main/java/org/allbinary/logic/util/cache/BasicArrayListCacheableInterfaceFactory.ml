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
(* package org.allbinary.logic.util.cache *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]

class basicArrayListCacheableInterfaceFactory () =
  object
    

    method getInstance : 'any1 'return. 'any1 -> 'return = fun (_key) ->
        begin
        (Obj.magic ((new BasicArrayListCacheable.basicArrayListCacheable ())))
        end

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.util.cache.BasicArrayListCacheableInterfaceFactory"
  end
let () = java_register_constructor "BasicArrayListCacheableInterfaceFactory" (fun arguments -> Obj.repr (new basicArrayListCacheableInterfaceFactory (Obj.obj arguments)))


