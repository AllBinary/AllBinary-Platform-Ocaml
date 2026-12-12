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
(* package org.allbinary.game.input *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.game.input.mapping.PersistentInputMapping *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.string.CommonStrings *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "PlatformInputMappingFactory.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "PlatformInputMappingFactory.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class platformInputMappingFactory () =
  object (self)
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable inputToGameKeyMapping : PersistentInputMapping.persistentInputMapping = (Obj.magic 0)
    method inputToGameKeyMapping = inputToGameKeyMapping
    method set_inputToGameKeyMapping value' = inputToGameKeyMapping <- value'
    

    method getPersistentInputMappingInstance : 'return. unit -> 'return = fun () ->
        begin
        (try
            if ((Obj.repr inputToGameKeyMapping) == (Obj.repr (PersistentInputMapping.getNullInstance ()))) then begin
                inputToGameKeyMapping <- ((new MotionLaptopGameInputMapping.motionLaptopGameInputMapping ()) :> PersistentInputMapping.persistentInputMapping)
            end
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            let commonStrings : CommonStrings.commonStrings ref = ref (((CommonStrings.getInstance ()) :> CommonStrings.commonStrings)) in ();
            ignore ((Obj.magic logUtil)#put ((!commonStrings)#eXCEPTION, (Obj.magic self), (!commonStrings)#gET_INSTANCE, e))
        end);
        (Obj.magic (inputToGameKeyMapping))
        end

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        inputToGameKeyMapping <- ((PersistentInputMapping.getNullInstance ()) :> PersistentInputMapping.persistentInputMapping);
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.game.input.PlatformInputMappingFactory"
  end [@@warning "-20"]
let () = java_register_constructor "PlatformInputMappingFactory" (fun arguments -> Obj.repr (new platformInputMappingFactory (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "PlatformInputMappingFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new platformInputMappingFactory ())))


