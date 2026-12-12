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
(* package org.allbinary.logic.system.security.licensing *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.io.InputStream *)
(* import java.io.InputStreamReader *)
(* import org.allbinary.data.resource.ResourceUtil *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.string.StringUtil *)
(* import org.allbinary.string.CommonStrings *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "PartnerIdentifierFileUtil.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "PartnerIdentifierFileUtil.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class partnerIdentifierFileUtil () =
  object (self)
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable fILE_NAME : string = ""
    method fILE_NAME = fILE_NAME
    method set_fILE_NAME value' = fILE_NAME <- value'
    

    method get () : string =
        begin
        (try
            let resourceUtil : Obj.t ref = ref ((Obj.repr (Obj.magic (java_call_static "ResourceUtil.getInstance" (Obj.repr ()))))) in ();
            let inputStream : Obj.t ref = ref ((Obj.repr ((Obj.magic (!resourceUtil))#getResourceAsStream (fILE_NAME)))) in ();
            let inputStreamReader : java_input_stream_reader ref = ref (((new java_input_stream_reader (Obj.repr ((Obj.magic !inputStream)))) :> java_input_stream_reader)) in ();
            let chars : char array ref = ref ((Array.make (30) '\000')) in ();
            let size : int ref = ref (((!inputStreamReader)#read (!chars))) in ();
            let partnerString : string ref = ref ((StringUtil.getInstance ())#eMPTY_STRING) in ();
            if (!size > 0) then begin
                partnerString := (String.init (!size) (fun index -> (!chars).((0) + index)))
            end;
            ignore ((!inputStreamReader)#close ());
            !partnerString
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            let commonStrings : CommonStrings.commonStrings ref = ref (((CommonStrings.getInstance ()) :> CommonStrings.commonStrings)) in ();
            ignore ((Obj.magic logUtil)#put ((!commonStrings)#eXCEPTION, (Obj.magic self), (!commonStrings)#gET, e));
            (StringUtil.getInstance ())#nULL_STRING
        end)
        end

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        fILE_NAME <- "partner.txt";
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.system.security.licensing.PartnerIdentifierFileUtil"
  end [@@warning "-20"]
let () = java_register_constructor "PartnerIdentifierFileUtil" (fun arguments -> Obj.repr (new partnerIdentifierFileUtil (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "PartnerIdentifierFileUtil.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new partnerIdentifierFileUtil ())))


