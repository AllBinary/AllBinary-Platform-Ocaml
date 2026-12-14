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
(* package org.allbinary.logic.control.workflow *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.lang.reflect.Method *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.string.CommonStrings *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

class storeWorkFlowWrapper ((anyType : Obj.t)) =
  object (self)
    inherit WorkFlowWrapper.workFlowWrapper ((Obj.repr (anyType)))
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    
    

    method getStoreName () : string =
        begin
        (try
            let helperClass : string ref = ref ((java_get_class (Obj.repr (self#getWorkFlowObject ())))) in ();
            let method_ : Obj.t ref = ref ((Obj.repr (raise (Allbinary_java_exception.java_exception "NoSuchMethodException" (Obj.repr ()))))) in ();
            let result : string ref = ref ((Obj.magic ((Obj.magic (!method_))#invoke ((self#getWorkFlowObject ()), (Obj.magic 0))))) in ();
            !result
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            let error : string ref = ref ("Reflection Exception") in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLTAGSERROR)) then begin
                let commonStrings : CommonStrings.commonStrings ref = ref (((CommonStrings.getInstance ()) :> CommonStrings.commonStrings)) in ();
                ignore ((Obj.magic logUtil)#put ((!commonStrings)#eXCEPTION, (Obj.magic self), "getStoreName()", e))
            end;
            raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr (!error)))
        end)
        end [@@warning "-7"]

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        ();
        (* super(...) is the inherit clause *) ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.control.workflow.StoreWorkFlowWrapper"
  end [@@warning "-20"]
let () = java_register_constructor "StoreWorkFlowWrapper" (fun arguments -> Obj.repr (new storeWorkFlowWrapper (Obj.obj arguments)))


