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
(* package org.allbinary.logic.system.os *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "SystemProperties.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "SystemProperties.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class systemProperties () =
  object
    val mutable oS_NAME : string = ""
    method oS_NAME = oS_NAME
    method set_oS_NAME value' = oS_NAME <- value'
    val mutable oS_ARCH : string = ""
    method oS_ARCH = oS_ARCH
    method set_oS_ARCH value' = oS_ARCH <- value'
    val mutable oS_VERSION : string = ""
    method oS_VERSION = oS_VERSION
    method set_oS_VERSION value' = oS_VERSION <- value'
    val mutable uSER_HOME : string = ""
    method uSER_HOME = uSER_HOME
    method set_uSER_HOME value' = uSER_HOME <- value'
    
    

    method getName () : string =
        begin
        (java_system_get_property (oS_NAME))
        end
    

    method getArch () : string =
        begin
        (java_system_get_property (oS_ARCH))
        end
    

    method getVersion () : string =
        begin
        (java_system_get_property (oS_VERSION))
        end
    

    method getUserHomePath () : string =
        begin
        (java_system_get_property (uSER_HOME))
        end

    initializer
      begin
        oS_NAME <- "os.name";
        oS_ARCH <- "os.arch";
        oS_VERSION <- "os.version";
        uSER_HOME <- "user.home";
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.system.os.SystemProperties"
  end
let () = java_register_constructor "SystemProperties" (fun arguments -> Obj.repr (new systemProperties (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "SystemProperties.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new systemProperties ())))


