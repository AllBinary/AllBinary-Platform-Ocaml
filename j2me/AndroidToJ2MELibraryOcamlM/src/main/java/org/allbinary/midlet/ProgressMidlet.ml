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
(* package org.allbinary.midlet *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.TsUtil *)
(* import org.allbinary.canvas.Processor *)
(* import org.allbinary.globals.Globals *)
(* import org.allbinary.logic.string.StringUtil *)
(* import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface *)
(* import org.allbinary.logic.system.security.licensing.ClientInformationFactory *)
(* import org.allbinary.thread.PrimaryThreadPool *)
(* import org.allbinary.thread.ThreadPool *)

class progressMidlet ((clientInformationFactory : ClientInformationFactory.clientInformationFactory)) =
  object (self)
    inherit AllBinaryMidlet.allBinaryMidlet ()
    val mutable abeClientInformation : AbeClientInformationInterface.abeClientInformationInterface = (Obj.magic 0)
    method abeClientInformation = abeClientInformation
    method set_abeClientInformation value' = abeClientInformation <- value'
    
    

    method preInit () : unit =
        begin
        ()
        end [@@warning "-7"]
    

    method exitProgress ((isProgress : bool)) : unit =
        begin
        let processor : Processor.processor ref = ref ((((MidletExitProcessorFactory.getInstance ())#getExitInstance ((Obj.magic self))) :> Processor.processor)) in ();
        (try
            let primaryThreadPool : Obj.t ref = ref ((Obj.repr (PrimaryThreadPool.getInstance ()))) in ();
            let runnable : java_runnable ref = ref (((new ExitRunnable.exitRunnable ((Obj.magic self), !processor, isProgress)) :> java_runnable)) in ();
            ignore ((Obj.magic (!primaryThreadPool))#runTask (!runnable))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            ignore ((self#logUtil)#put ((self#commonStrings)#eXCEPTION, (Obj.magic self), "exit", e));
            (try
                ignore ((!processor)#process ())
            with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e2 -> begin
                ignore ((self#logUtil)#put ((self#commonStrings)#eXCEPTION, (Obj.magic self), "exit", e))
            end)
        end)
        end [@@warning "-7"]

    initializer
      begin
        ();
        ignore ((Globals.getInstance ())#init (((Obj.magic (Allbinary_java_null.java_non_null "TsUtil.getInstance" (java_call_static "TsUtil.getInstance" (Obj.repr ()))))#getClassClassLoader ((Obj.magic self))), (StringUtil.getInstance ())#eMPTY_STRING));
        (self#preInit ());
        abeClientInformation <- ((Obj.magic clientInformationFactory)#getInstance ())
      end
    method jvmBinaryClassName () = "org.allbinary.midlet.ProgressMidlet"
  end
let () = java_register_constructor "ProgressMidlet" (fun arguments -> Obj.repr (new progressMidlet (Obj.obj arguments)))


