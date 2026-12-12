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
(* package org.allbinary.game.init *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]

let nULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_nULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !nULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY_cell with Lazy.Undefined -> java_null)
let set_nULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY value' = nULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "BasicBuildGameInitializerFactory.get_nULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY" (fun _ -> Obj.repr (get_nULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY ()))
let () = java_register_static "BasicBuildGameInitializerFactory.set_nULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY" (fun value' -> set_nULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY value'; Obj.repr ())
class basicBuildGameInitializerFactory () =
  object
    

    method getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((BaseGameInitialization.get_nULL_BASE_GAME_INITIALIZATION ())))
        end

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.game.init.BasicBuildGameInitializerFactory"
  end
let () = java_register_constructor "BasicBuildGameInitializerFactory" (fun arguments -> Obj.repr (new basicBuildGameInitializerFactory (Obj.obj arguments)))

let () = nULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY_cell := lazy (Obj.repr ((new basicBuildGameInitializerFactory ())))


