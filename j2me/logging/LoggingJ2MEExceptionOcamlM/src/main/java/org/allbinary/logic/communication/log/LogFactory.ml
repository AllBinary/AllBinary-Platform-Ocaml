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
(* import org.allbinary.logic.NullUtil *)
(* import org.allbinary.logic.string.StringUtil *)

let lOG_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_lOG : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !lOG_cell with Lazy.Undefined -> java_null)
let set_lOG value' = lOG_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "LogFactory.get_lOG" (fun _ -> Obj.repr (get_lOG ()))
let () = java_register_static "LogFactory.set_lOG" (fun value' -> set_lOG value'; Obj.repr ())

let getInstanceD : 'return. unit -> 'return = fun () ->
        begin
        let stringUtil : StringUtil.stringUtil ref = ref (((StringUtil.getInstance ()) :> StringUtil.stringUtil)) in ();
        let nullUtil : NullUtil.nullUtil ref = ref (((NullUtil.getInstance ()) :> NullUtil.nullUtil)) in ();
        (Obj.magic ((new Log.log ((!stringUtil)#eMPTY_STRING, (Obj.repr ((!nullUtil)#nULL_OBJECT)), (!stringUtil)#eMPTY_STRING, (Obj.repr ((!nullUtil)#nULL_OBJECT))))))
        end

and getInstance : 'any2 'any4 'return. string * 'any2 * string * 'any4 -> 'return = fun ((specialMessage : string), anyType, (functionName : string), exception_) ->
        let anyType = Obj.repr anyType in
        let exception_ = Obj.repr exception_ in
        begin
        (Obj.magic ((new Log.log (specialMessage, (Obj.repr (anyType)), functionName, (Obj.repr (exception_))))))
        end

let () = java_register_static "LogFactory.getInstanceD" (fun arguments -> Obj.repr (getInstanceD (Obj.obj arguments)))
let () = java_register_static "LogFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))
class logFactory () =
  object

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.communication.log.LogFactory"
  end
let () = java_register_constructor "LogFactory" (fun arguments -> Obj.repr (new logFactory (Obj.obj arguments)))

let getInstanceF : 'any2 'return. string * 'any2 * string -> 'return = fun ((_specialMessage : string), _anyType, (_functionName : string)) ->
        begin
        (Obj.magic ((Obj.obj (get_lOG ()) : Log.log)))
        end
let () = java_register_static "LogFactory.getInstanceF" (fun arguments -> Obj.repr (getInstanceF (Obj.obj arguments)))

let () = lOG_cell := lazy (Obj.repr ((new Log.log ((StringUtil.getInstance ())#eMPTY_STRING, (Obj.repr ((NullUtil.getInstance ())#nULL_OBJECT)), (StringUtil.getInstance ())#eMPTY_STRING, (Obj.repr ((NullUtil.getInstance ())#nULL_OBJECT))))))


