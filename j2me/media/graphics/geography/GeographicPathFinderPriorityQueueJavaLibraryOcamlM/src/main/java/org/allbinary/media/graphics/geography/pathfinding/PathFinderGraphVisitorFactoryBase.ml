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
(* package org.allbinary.media.graphics.geography.pathfinding *)

open Allbinary_java [@@warning "-33"]
(* import org.allbinary.media.graphics.geography.map.BasicGeographicMap *)

class pathFinderGraphVisitorFactoryBase () =
  object
    

    method getInstance : 'any1 'return. 'any1 -> 'return = fun (_geographicMapInterface) ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end [@@warning "-20"]

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.media.graphics.geography.pathfinding.PathFinderGraphVisitorFactoryBase"
  end
let () = java_register_constructor "PathFinderGraphVisitorFactoryBase" (fun arguments -> Obj.repr (new pathFinderGraphVisitorFactoryBase (Obj.obj arguments)))


