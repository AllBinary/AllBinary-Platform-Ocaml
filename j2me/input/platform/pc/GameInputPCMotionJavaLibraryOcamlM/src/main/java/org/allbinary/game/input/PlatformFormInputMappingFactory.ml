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
(* import org.allbinary.game.input.mapping.InputToGameKeyMapping *)
(* import org.allbinary.input.motion.button.BasicTouchInputFactory *)
(* import org.allbinary.logic.NullUtil *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.string.CommonStrings *)

let instance : Obj.t ref = ref ((Obj.repr (NullUtil.getInstance ())#nULL_OBJECT))
let get_instance () = !instance
let set_instance value' = instance := value'
let () = java_register_static "PlatformFormInputMappingFactory.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "PlatformFormInputMappingFactory.set_instance" (fun value' -> set_instance (Obj.obj value'); Obj.repr ())
class platformFormInputMappingFactory () =
  object (self)
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable inputToGameKeyMapping : InputToGameKeyMapping.inputToGameKeyMapping = (Obj.magic 0)
    method inputToGameKeyMapping = inputToGameKeyMapping
    method set_inputToGameKeyMapping value' = inputToGameKeyMapping <- value'
    

    method getOrCreate : 'return. unit -> 'return = fun () ->
        begin
        (try
            if ((Obj.repr inputToGameKeyMapping) == (Obj.repr (InputToGameKeyMapping.getNullInstance ()))) then begin
                let pcKeyFactory : Obj.t ref = ref ((Obj.repr (Obj.magic (java_call_static "PCKeyFactory.getInstance" (Obj.repr ()))))) in ();
                let inputToGameKeyMapping_arg : InputToGameKeyMapping.inputToGameKeyMapping ref = ref (((new InputToGameKeyMapping.inputToGameKeyMapping ()) :> InputToGameKeyMapping.inputToGameKeyMapping)) in ();
                let gameKeyFactory : GameKeyFactory.gameKeyFactory ref = ref (((GameKeyFactory.getInstance ()) :> GameKeyFactory.gameKeyFactory)) in ();
                let basicTouchInputFactory : Obj.t ref = ref ((Obj.repr (Obj.magic (java_call_static "BasicTouchInputFactory.getInstance" (Obj.repr ()))))) in ();
                ignore ((!inputToGameKeyMapping_arg)#add ((!gameKeyFactory)#uP, (Obj.magic (Obj.magic (!pcKeyFactory)))#dPAD_UP));
                ignore ((!inputToGameKeyMapping_arg)#add ((!gameKeyFactory)#dOWN, (Obj.magic (Obj.magic (!pcKeyFactory)))#dPAD_DOWN));
                ignore ((!inputToGameKeyMapping_arg)#add ((!gameKeyFactory)#lEFT, (Obj.magic (Obj.magic (!pcKeyFactory)))#dPAD_LEFT));
                ignore ((!inputToGameKeyMapping_arg)#add ((!gameKeyFactory)#rIGHT, (Obj.magic (Obj.magic (!pcKeyFactory)))#dPAD_RIGHT));
                ignore ((!inputToGameKeyMapping_arg)#add ((!gameKeyFactory)#kEY_NUM1, (Obj.magic (Obj.magic (!pcKeyFactory)))#eNTER));
                ignore ((!inputToGameKeyMapping_arg)#add ((!gameKeyFactory)#uP, (Obj.magic (Obj.magic (!basicTouchInputFactory)))#uP));
                ignore ((!inputToGameKeyMapping_arg)#add ((!gameKeyFactory)#lEFT, (Obj.magic (Obj.magic (!basicTouchInputFactory)))#lEFT));
                ignore ((!inputToGameKeyMapping_arg)#add ((!gameKeyFactory)#rIGHT, (Obj.magic (Obj.magic (!basicTouchInputFactory)))#rIGHT));
                ignore ((!inputToGameKeyMapping_arg)#add ((!gameKeyFactory)#dOWN, (Obj.magic (Obj.magic (!basicTouchInputFactory)))#dOWN));
                inputToGameKeyMapping <- !inputToGameKeyMapping_arg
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
        inputToGameKeyMapping <- ((InputToGameKeyMapping.getNullInstance ()) :> InputToGameKeyMapping.inputToGameKeyMapping);
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.game.input.PlatformFormInputMappingFactory"
  end [@@warning "-20"]
let () = java_register_constructor "PlatformFormInputMappingFactory" (fun arguments -> Obj.repr (new platformFormInputMappingFactory (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        if ((Obj.repr !instance) == (Obj.repr (NullUtil.getInstance ())#nULL_OBJECT)) then begin
            instance := (Obj.repr ((new platformFormInputMappingFactory ())))
        end;
        (Obj.magic ((Obj.magic !instance)))
        end
let () = java_register_static "PlatformFormInputMappingFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))


