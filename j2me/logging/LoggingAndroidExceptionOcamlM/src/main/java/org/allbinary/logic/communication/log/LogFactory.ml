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
(* package org.allbinary.logic.communication.log *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]


let getInstance : 'any2 'any4 'return. string * 'any2 * string * 'any4 -> 'return = fun ((specialMessage : string), anyType, (functionName : string), exception_) ->
        let anyType = Obj.repr anyType in
        let exception_ = Obj.repr exception_ in
        begin
        (Obj.magic ((new Log.log (specialMessage, (Obj.repr (anyType)), functionName, (Obj.repr (exception_))))))
        end

and getInstanceF : 'any2 'return. string * 'any2 * string -> 'return = fun ((_specialMessage : string), _anyType, (_functionName : string)) ->
        begin
        (Obj.magic ((Obj.magic 0)))
        end

let () = java_register_static "LogFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))
let () = java_register_static "LogFactory.getInstanceF" (fun arguments -> Obj.repr (getInstanceF (Obj.obj arguments)))
class logFactory () =
  object

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.communication.log.LogFactory"
  end
let () = java_register_constructor "LogFactory" (fun arguments -> Obj.repr (new logFactory (Obj.obj arguments)))

let getInstanceSE : 'any4 'return. string * string * string * 'any4 -> 'return = fun ((specialMessage : string), (className : string), (functionName : string), exception_) ->
        let exception_ = Obj.repr exception_ in
        begin
        (Obj.magic ((getInstance (specialMessage, className, functionName, exception_))))
        end
let () = java_register_static "LogFactory.getInstanceSE" (fun arguments -> Obj.repr (getInstanceSE (Obj.obj arguments)))


