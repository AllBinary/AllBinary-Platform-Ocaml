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
(* package org.allbinary.logic.communication.smtp.queue *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import javax.mail.Transport *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.communication.smtp.EmailInterface *)
(* import org.allbinary.logic.util.queue.BasicQueue *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "BasicEmailQueue.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "BasicEmailQueue.set_instance" (fun value' -> set_instance value'; Obj.repr ())
let basicEmailQueue : Obj.t ref = ref ((Obj.repr (Obj.magic 0)))
let get_basicEmailQueue () = Obj.magic !basicEmailQueue
let set_basicEmailQueue value' = basicEmailQueue := Obj.repr value'
let () = java_register_static "BasicEmailQueue.get_basicEmailQueue" (fun _ -> Obj.repr (get_basicEmailQueue ()))
let () = java_register_static "BasicEmailQueue.set_basicEmailQueue" (fun value' -> set_basicEmailQueue (Obj.obj value'); Obj.repr ())
class basicEmailQueue () =
  object (self)
    inherit BasicQueue.basicQueue ()
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    
    

    method offer_j1_EmailInterface : 'any1. 'any1 -> bool = fun (emailInterface) ->
        let emailInterface = Obj.repr emailInterface in
        begin
        ignore (self#offer ((Obj.magic (Obj.magic emailInterface))));
        (self#post ((Obj.magic emailInterface)));
        true
        end [@@warning "-7-20"]
    

    method remove_j1_EmailInterface : 'any1. 'any1 -> unit = fun (emailInterface) ->
        let emailInterface = Obj.repr emailInterface in
        begin
        ignore (self#remove_j1 ((Obj.magic (Obj.magic emailInterface))))
        end [@@warning "-7-20"]
    

    method remove_j0 : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic 0)))
        end [@@warning "-7"]
    

    method post : 'any1. 'any1 -> unit = fun (emailInterface) ->
        let emailInterface = Obj.repr emailInterface in
        begin
        if (self#send ((Obj.magic emailInterface))) then begin
            ignore (self#remove_j1_EmailInterface ((Obj.magic emailInterface)));
            (self#processAllUnsent ())
        end
        end [@@warning "-7-20"]
    

    method processAllUnsent () : unit =
        begin
        let size : int ref = ref (((Obj.magic queueVector)#size ())) in ();
        for index = 0 to !size - 1 do
            let emailInterface : EmailInterface.emailInterface ref = ref (((Obj.magic ((Obj.magic queueVector)#get (index))) :> EmailInterface.emailInterface)) in ();
            if (self#send (!emailInterface)) then begin
                ignore (self#remove_j1_EmailInterface (!emailInterface));
                (self#processAllUnsent ())
            end
        done
        end [@@warning "-7"]
    

    method send : 'any1. 'any1 -> bool = fun (emailInterface) ->
        let emailInterface = Obj.repr emailInterface in
        begin
        (try
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#eMAILLOGGING)) then begin
                ignore ((Obj.magic logUtil)#putF (("Sending: " ^ ((Obj.magic emailInterface)#log ())), (Obj.magic self), "send"))
            end;
            ignore (Transport.send (((Obj.magic emailInterface)#getMimeMessage ())));
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#eMAILLOGGING)) then begin
                ignore ((Obj.magic logUtil)#putF (("Email Send Debug: " ^ ((Obj.magic emailInterface)#getDebugInfo ())), (Obj.magic self), "send"))
            end;
            true
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#eMAILLOGGING)) then begin
                ignore ((Obj.magic logUtil)#put (("Failed Email Send Debug: " ^ ((Obj.magic emailInterface)#getDebugInfo ())), (Obj.magic self), "send", e))
            end;
            false
        end)
        end [@@warning "-7-20"]

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.communication.smtp.queue.BasicEmailQueue"
  end [@@warning "-20"]
let () = java_register_constructor "BasicEmailQueue" (fun arguments -> Obj.repr (new basicEmailQueue (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        if ((Obj.repr ((Obj.magic !basicEmailQueue))) == (Obj.repr ((Obj.magic 0)))) then begin
            basicEmailQueue := Obj.repr ((new basicEmailQueue ()))
        end;
        (Obj.magic ((Obj.magic !basicEmailQueue)))
        end
let () = java_register_static "BasicEmailQueue.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new basicEmailQueue ())))


