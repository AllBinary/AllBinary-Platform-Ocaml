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
(* package org.allbinary.input.automation.robot.osgi *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import bundle.input.automation.robot.InputAutomationRobotServiceInterface *)
(* import org.allbinary.input.automation.robot.InputRobotFactory *)
(* import org.allbinary.input.automation.robot.InputRobotInterface *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.osgi.OSGIServiceInterface *)
(* import org.allbinary.osgi.OSGIServiceVisitorInterface *)
(* import org.allbinary.string.CommonStrings *)

class inputAutomationRobotOSGIServiceVisitor () =
  object (self)
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable commonStrings : CommonStrings.commonStrings = (Obj.magic 0)
    method commonStrings = commonStrings
    method set_commonStrings value' = commonStrings <- value'
    
    

    method visit : 'any1. 'any1 -> Obj.t = fun (anyType) ->
        let anyType = Obj.repr anyType in
        begin
        (Obj.repr ((self#visit_j1_OSGIServiceInterface ((Obj.magic anyType)))))
        end

    method visit_j1_Object : 'any1. 'any1 -> Obj.t = fun (anyType) ->
        let anyType = Obj.repr anyType in
        begin
        (Obj.repr ((self#visit_j1_OSGIServiceInterface ((Obj.magic anyType)))))
        end
    

    method visit_j1_OSGIServiceInterface : 'any1. 'any1 -> bool = fun (osgiServiceInterface) ->
        let osgiServiceInterface = Obj.repr osgiServiceInterface in
        begin
        (try
            ignore ((Obj.magic logUtil)#putF (commonStrings#sTART, (Obj.magic self), "visit"));
            let inputAutomationRobotServiceInterface : Obj.t ref = ref ((Obj.repr (Obj.magic (Obj.magic osgiServiceInterface)))) in ();
            let inputRobotInterfaceArray : InputRobotInterface.inputRobotInterface array ref = ref (((Obj.magic (!inputAutomationRobotServiceInterface))#getInputRobotInterfaceArray ())) in ();
            for index = 0 to (Array.length (!inputRobotInterfaceArray)) - 1 do
                ignore ((Obj.magic logUtil)#putF (("Adding: " ^ (!inputRobotInterfaceArray.(index)#getName ())), (Obj.magic self), "visit"));
                ignore ((InputRobotFactory.getInstance ())#add (!inputRobotInterfaceArray.(index)))
            done;
            true
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            ignore ((Obj.magic logUtil)#put (commonStrings#eXCEPTION, (Obj.magic self), "visit", e));
            false
        end)
        end [@@warning "-20"]

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        commonStrings <- ((CommonStrings.getInstance ()) :> CommonStrings.commonStrings);
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.input.automation.robot.osgi.InputAutomationRobotOSGIServiceVisitor"
  end [@@warning "-20"]
let () = java_register_constructor "InputAutomationRobotOSGIServiceVisitor" (fun arguments -> Obj.repr (new inputAutomationRobotOSGIServiceVisitor (Obj.obj arguments)))


