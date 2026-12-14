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
(* package org.allbinary.logic.communication.http *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import javax.servlet.http.HttpServletRequest *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.string.CommonStrings *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "AcceptableResponseGenerator.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "AcceptableResponseGenerator.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class acceptableResponseGenerator () =
  object (self)
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    
    

    method get : 'any1. 'any1 -> string = fun (httpServletRequest) ->
        let httpServletRequest = Obj.repr httpServletRequest in
        begin
        let commonStrings : CommonStrings.commonStrings ref = ref (((CommonStrings.getInstance ()) :> CommonStrings.commonStrings)) in ();
        (try
            let acceptableResponseUtil : AcceptableResponseUtil.acceptableResponseUtil ref = ref (((AcceptableResponseUtil.getInstance ()) :> AcceptableResponseUtil.acceptableResponseUtil)) in ();
            let acceptable : string ref = ref (((Obj.magic httpServletRequest)#getHeader ("accept"))) in ();
            let result : string ref = ref (((!acceptableResponseUtil)#getTagName (0))) in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#hTTP)) then begin
                ignore ((Obj.magic logUtil)#putF (("Request Type: " ^ !acceptable), (Obj.magic self), (!commonStrings)#gET))
            end;
            if ((Obj.repr (!acceptable)) != (Obj.repr ((Obj.magic 0)))) then begin
                let size : int ref = ref (((!acceptableResponseUtil)#size ())) in ();
                for index = 0 to !size - 1 do
                    if ((String.compare (!acceptable) (((!acceptableResponseUtil)#get (index)))) == 0) then begin
                        result := ((!acceptableResponseUtil)#getTagName (index))
                    end
                done
            end;
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#hTTP)) then begin
                ignore ((Obj.magic logUtil)#putF (("Response Type: " ^ !result), (Obj.magic self), (!commonStrings)#gET))
            end;
            !result
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#hTTPERROR)) then begin
                ignore ((Obj.magic logUtil)#put ((!commonStrings)#eXCEPTION, (Obj.magic self), (!commonStrings)#gET, e))
            end;
            raise e
        end)
        end [@@warning "-20"]

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.communication.http.AcceptableResponseGenerator"
  end [@@warning "-20"]
let () = java_register_constructor "AcceptableResponseGenerator" (fun arguments -> Obj.repr (new acceptableResponseGenerator (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "AcceptableResponseGenerator.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new acceptableResponseGenerator ())))


