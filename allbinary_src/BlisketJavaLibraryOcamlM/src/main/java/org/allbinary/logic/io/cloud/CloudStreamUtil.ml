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
(* package org.allbinary.logic.io *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.io.InputStream *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.io.file.AbFile *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "CloudStreamUtil.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "CloudStreamUtil.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class cloudStreamUtil () =
  object (self)
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    

    method getFile : 'any1 'return. 'any1 -> 'return = fun (file) ->
        let file = Obj.repr file in
        begin
        let inputStream : Obj.t ref = ref ((Obj.repr (Obj.magic (java_call_static "AbFileInputStream.createFromAbFile" (Obj.repr ((Obj.magic file))))))) in ();
        let available : int ref = ref (((Obj.magic (!inputStream))#available ())) in ();
        if (!available > 0) then begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
                ignore ((Obj.magic logUtil)#putF (("Cloud File Bytes: " ^ java_string_of (Obj.repr (!available))), (Obj.magic self), "processRequest()"))
            end
        end;
        (Obj.magic ((Obj.magic !inputStream)))
        end [@@warning "-20"]
    

    method getFileAnyWhere : 'any1 'return. 'any1 -> 'return = fun (file) ->
        let file = Obj.repr file in
        begin
        let inputStream : Obj.t ref = ref ((Obj.repr (Obj.obj (java_new "AbFileLocalInputStream" (Obj.repr ((Obj.magic file))))))) in ();
        let available : int ref = ref (((Obj.magic (!inputStream))#available ())) in ();
        if (!available > 0) then begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
                ignore ((Obj.magic logUtil)#putF (("Local File Bytes: " ^ java_string_of (Obj.repr (!available))), (Obj.magic self), "processRequest()"))
            end
        end else begin
            inputStream := Obj.repr ((Obj.magic (java_call_static "AbFileInputStream.createFromAbFile" (Obj.repr ((Obj.magic file))))));
            available := ((Obj.magic (!inputStream))#available ());
            if (!available > 0) then begin
                if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEWERROR)) then begin
                    ignore ((Obj.magic logUtil)#putF (("Cloud File Bytes: " ^ java_string_of (Obj.repr (!available))), (Obj.magic self), "processRequest()"))
                end
            end
        end;
        (Obj.magic ((Obj.magic !inputStream)))
        end [@@warning "-20"]
    

    method getFileLocal : 'any1 'return. 'any1 -> 'return = fun (file) ->
        let file = Obj.repr file in
        begin
        let inputStream : Obj.t ref = ref ((Obj.repr (Obj.obj (java_new "AbFileLocalInputStream" (Obj.repr ((Obj.magic file))))))) in ();
        let available : int ref = ref (((Obj.magic (!inputStream))#available ())) in ();
        if (!available > 0) then begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
                ignore ((Obj.magic logUtil)#putF (("Local File Bytes: " ^ java_string_of (Obj.repr (!available))), (Obj.magic self), "processRequest()"))
            end
        end;
        (Obj.magic ((Obj.magic !inputStream)))
        end [@@warning "-20"]

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.io.CloudStreamUtil"
  end [@@warning "-20"]
let () = java_register_constructor "CloudStreamUtil" (fun arguments -> Obj.repr (new cloudStreamUtil (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "CloudStreamUtil.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new cloudStreamUtil ())))


