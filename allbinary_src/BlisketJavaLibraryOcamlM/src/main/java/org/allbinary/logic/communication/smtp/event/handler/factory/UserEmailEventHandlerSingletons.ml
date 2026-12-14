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
(* package org.allbinary.logic.communication.smtp.event.handler.factory *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.util.HashMap *)
(* import org.allbinary.util.BasicArrayList *)
(* import org.allbinary.util.BasicArrayListD *)
(* import org.allbinary.business.user.UserInterface *)
(* import org.allbinary.logic.StdUtil *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.communication.smtp.event.UserEmailEventNameData *)
(* import org.allbinary.logic.communication.smtp.event.handler.EmailEventHandlerUtil *)
(* import org.allbinary.logic.communication.smtp.event.handler.UserEmailEventHandler *)
(* import org.allbinary.logic.communication.smtp.event.modules.log.LogUserEmailEventListenerModule *)
(* import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface *)
(* import org.allbinary.string.CommonStrings *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "UserEmailEventHandlerSingletons.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "UserEmailEventHandlerSingletons.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class userEmailEventHandlerSingletons () =
  object (self)
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable commonStrings : CommonStrings.commonStrings = (Obj.magic 0)
    method commonStrings = commonStrings
    method set_commonStrings value' = commonStrings <- value'
    val mutable userEmailEventHandlerHashMap : java_hash_map = (Obj.magic 0)
    method userEmailEventHandlerHashMap = userEmailEventHandlerHashMap
    method set_userEmailEventHandlerHashMap value' = userEmailEventHandlerHashMap <- value'
    
    

    method getInstance : 'any1 'any2 'any3 'return. 'any1 * 'any2 * 'any3 -> 'return = fun (abeClientInformation, userEmailEventNameData, userInterface) ->
        let abeClientInformation = Obj.repr abeClientInformation in
        let userEmailEventNameData = Obj.repr userEmailEventNameData in
        let userInterface = Obj.repr userInterface in
        try
        begin
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#eMAILLOGGING)) then begin
            ignore ((Obj.magic logUtil)#putF (commonStrings#sTART, (Obj.magic self), commonStrings#gET_INSTANCE))
        end;
        let userEmailEventHandler : UserEmailEventHandler.userEmailEventHandler ref = ref (((Obj.magic (userEmailEventHandlerHashMap#get ((Obj.magic userEmailEventNameData)))) :> UserEmailEventHandler.userEmailEventHandler)) in ();
        if ((Obj.repr (!userEmailEventHandler)) == (Obj.repr ((Obj.magic 0)))) then begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#eMAILLOGGING)) then begin
                ignore ((Obj.magic logUtil)#putF ("Creating New Named UserEmailEventHandler", (Obj.magic self), commonStrings#gET_INSTANCE))
            end;
            let newUserEmailEventHandler : UserEmailEventHandler.userEmailEventHandler ref = ref (((new UserEmailEventHandler.userEmailEventHandler ()) :> UserEmailEventHandler.userEmailEventHandler)) in ();
            let vector : BasicArrayList.basicArrayList ref = ref (((EmailEventHandlerUtil.getUserEmailEventListenerVector ((Obj.magic abeClientInformation), (Obj.magic userEmailEventNameData), (Obj.magic userInterface))) :> BasicArrayList.basicArrayList)) in ();
            ignore ((!newUserEmailEventHandler)#addListener_j1_BasicArrayList (!vector));
            ignore ((!newUserEmailEventHandler)#addListener ((new LogUserEmailEventListenerModule.logUserEmailEventListenerModule ())));
            ignore (userEmailEventHandlerHashMap#put ((Obj.magic userEmailEventNameData), !newUserEmailEventHandler));
            raise (Java_return (Obj.repr (!newUserEmailEventHandler)))
        end else begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#eMAILLOGGING)) then begin
                ignore ((Obj.magic logUtil)#putF ("Returning existing UserEmailEventHandler", (Obj.magic self), commonStrings#gET_INSTANCE))
            end;
            raise (Java_return (Obj.repr (!userEmailEventHandler)))
        end
        end
        with Java_return value -> Obj.obj value [@@warning "-20"]

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        commonStrings <- ((CommonStrings.getInstance ()) :> CommonStrings.commonStrings);
        userEmailEventHandlerHashMap <- (((Obj.magic (Allbinary_java_null.java_non_null "StdUtil.getInstance" (java_call_static "StdUtil.getInstance" (Obj.repr ()))))#createHashMap ()) :> java_hash_map);
        ();
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#eMAILLOGGING)) then begin
            ignore ((Obj.magic logUtil)#putF (commonStrings#sTART, (Obj.magic self), commonStrings#cONSTRUCTOR))
        end
      end
    method jvmBinaryClassName () = "org.allbinary.logic.communication.smtp.event.handler.factory.UserEmailEventHandlerSingletons"
  end [@@warning "-20"]
let () = java_register_constructor "UserEmailEventHandlerSingletons" (fun arguments -> Obj.repr (new userEmailEventHandlerSingletons (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "UserEmailEventHandlerSingletons.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new userEmailEventHandlerSingletons ())))


