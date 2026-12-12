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
(* package org.allbinary.input.motion.button *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.animation.Animation *)
(* import org.allbinary.animation.NullAnimationFactory *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.util.BasicArrayList *)
(* import org.allbinary.util.BasicArrayListD *)
(* import org.allbinary.util.BasicArrayListUtil *)

class basicNeededTouchButtonsBuilder () =
  object (self)
    inherit BaseTouchInput.baseTouchInput ()
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    

    method getList : 'return. unit -> 'return = fun () ->
        begin
        (try
            ignore ((Obj.magic logUtil)#putF ((self#commonStrings)#sTART, (Obj.magic self), (self#commonStrings)#cONSTRUCTOR));
            let list : BasicArrayList.basicArrayList ref = ref (((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList)) in ();
            let touchButtonLocationHelper : TouchButtonLocationHelper.touchButtonLocationHelper ref = ref (((new TouchButtonLocationHelper.touchButtonLocationHelper ()) :> TouchButtonLocationHelper.touchButtonLocationHelper)) in ();
            let basicTouchButtonCellPositionFactory : Obj.t ref = ref ((Obj.repr (Obj.obj (java_new "BasicTouchButtonCellPositionFactory" (Obj.repr ()))))) in ();
            let commonButtons : CommonButtons.commonButtons ref = ref (((CommonButtons.getInstance ()) :> CommonButtons.commonButtons)) in ();
            let animationInterface : Animation.animation ref = ref ((((NullAnimationFactory.getFactoryInstance ())#getInstance (0)) :> Animation.animation)) in ();
            let uP : Obj.t ref = ref ((Obj.repr (Obj.obj (java_new "TouchButton" (Obj.repr ((Obj.magic (java_call_static "BasicTouchInputFactory.getInstance" (Obj.repr ())))#uP, !animationInterface, !animationInterface, (!commonButtons)#nORMAL_BUTTON, (Obj.magic (Obj.magic (!basicTouchButtonCellPositionFactory)))#sECOND_FROM_BOTTOM_LEFT, ((!touchButtonLocationHelper)#getColumnsRemainderHalf ()), ((!touchButtonLocationHelper)#getRowsRemainderHalf ()))))))) in ();
            let dOWN : Obj.t ref = ref ((Obj.repr (Obj.obj (java_new "TouchButton" (Obj.repr ((Obj.magic (java_call_static "BasicTouchInputFactory.getInstance" (Obj.repr ())))#dOWN, !animationInterface, !animationInterface, (!commonButtons)#nORMAL_BUTTON, (Obj.magic (Obj.magic (!basicTouchButtonCellPositionFactory)))#bOTTOM_LEFT, ((!touchButtonLocationHelper)#getColumnsRemainderHalf ()), ((!touchButtonLocationHelper)#getRowsRemainderHalf ()))))))) in ();
            let lEFT : Obj.t ref = ref ((Obj.repr (Obj.obj (java_new "TouchButton" (Obj.repr ((Obj.magic (java_call_static "BasicTouchInputFactory.getInstance" (Obj.repr ())))#lEFT, !animationInterface, !animationInterface, (!commonButtons)#nORMAL_BUTTON, (Obj.magic (Obj.magic (!basicTouchButtonCellPositionFactory)))#bOTTOM_SECOND_FROM_RIGHT, ((!touchButtonLocationHelper)#getColumnsRemainderHalf ()), ((!touchButtonLocationHelper)#getRowsRemainderHalf ()))))))) in ();
            let rIGHT : Obj.t ref = ref ((Obj.repr (Obj.obj (java_new "TouchButton" (Obj.repr ((Obj.magic (java_call_static "BasicTouchInputFactory.getInstance" (Obj.repr ())))#rIGHT, !animationInterface, !animationInterface, (!commonButtons)#nORMAL_BUTTON, (Obj.magic (Obj.magic (!basicTouchButtonCellPositionFactory)))#bOTTOM_RIGHT, ((!touchButtonLocationHelper)#getColumnsRemainderHalf ()), ((!touchButtonLocationHelper)#getRowsRemainderHalf ()))))))) in ();
            ignore ((!list)#add ((Obj.magic !uP)));
            ignore ((!list)#add ((Obj.magic !dOWN)));
            ignore ((!list)#add ((Obj.magic !lEFT)));
            ignore ((!list)#add ((Obj.magic !rIGHT)));
            (Obj.magic (!list))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            ignore ((Obj.magic logUtil)#put ((self#commonStrings)#eXCEPTION, (Obj.magic self), (self#commonStrings)#gET_LIST, e));
            (Obj.magic (((BasicArrayListUtil.getInstance ())#getImmutableInstance ())))
        end)
        end [@@warning "-7"]

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.input.motion.button.BasicNeededTouchButtonsBuilder"
  end [@@warning "-20"]
let () = java_register_constructor "BasicNeededTouchButtonsBuilder" (fun arguments -> Obj.repr (new basicNeededTouchButtonsBuilder (Obj.obj arguments)))


