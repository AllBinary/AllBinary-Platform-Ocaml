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
(* package org.allbinary.logic.communication.http.file.upload *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.java.anyType.clazz.ClassUtil *)
(* import org.allbinary.logic.string.StringMaker *)
(* import org.allbinary.string.CommonSeps *)
(* import org.apache.commons.fileupload.FileItem *)
(* import org.apache.commons.fileupload.FileItemStream *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "HttpFileUploadUtil.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "HttpFileUploadUtil.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class httpFileUploadUtil () =
  object
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    
    

    method isValid : 'any1. 'any1 -> bool = fun (anyType) ->
        let anyType = Obj.repr anyType in
        try
        begin
        if (((Obj.repr (anyType)) != (Obj.repr ((Obj.magic 0)))) && (not ((java_instanceof (Obj.repr anyType) "String")))) then begin
            if (java_instanceof (Obj.repr anyType) "FileItem") then begin
                raise (Java_return (Obj.repr (true)))
            end else begin
                raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr (("Object Not Instance Of FileItem but is: " ^ (ClassUtil.viewAll (anyType, (CommonSeps.getInstance ())#nEW_LINE))))))
            end
        end;
        false
        end
        with Java_return value -> Obj.obj value

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.communication.http.file.upload.HttpFileUploadUtil"
  end [@@warning "-20"]
let () = java_register_constructor "HttpFileUploadUtil" (fun arguments -> Obj.repr (new httpFileUploadUtil (Obj.obj arguments)))

let rec getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end

and log : 'any1. 'any1 -> unit = fun (fileItem) ->
        let fileItem = Obj.repr fileItem in
        begin
        let logUtil_arg : Obj.t ref = ref ((Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))))) in ();
        let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
        let commonSeps : CommonSeps.commonSeps ref = ref (((CommonSeps.getInstance ()) :> CommonSeps.commonSeps)) in ();
        ignore ((!stringBuffer)#append ("FileItem Log:"));
        ignore ((!stringBuffer)#append ((!commonSeps)#nEW_LINE));
        ignore ((!stringBuffer)#append ("Content Type:"));
        ignore ((!stringBuffer)#append (((Obj.magic fileItem)#getContentType ())));
        ignore ((!stringBuffer)#append ((!commonSeps)#nEW_LINE));
        ignore ((!stringBuffer)#append ("Field Name:"));
        ignore ((!stringBuffer)#append (((Obj.magic fileItem)#getFieldName ())));
        ignore ((!stringBuffer)#append ((!commonSeps)#nEW_LINE));
        ignore ((!stringBuffer)#append ("Name:"));
        ignore ((!stringBuffer)#append (((Obj.magic fileItem)#getName ())));
        ignore ((!stringBuffer)#append ((!commonSeps)#nEW_LINE));
        ignore ((!stringBuffer)#append ("Size:"));
        ignore ((!stringBuffer)#append (" Not Calculated Yet"));
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#hTTP)) then begin
            ignore ((Obj.magic (!logUtil_arg))#putF ((java_string_of (Obj.repr (!stringBuffer))), (getInstance ()), "log()"))
        end
        end [@@warning "-20"]
and log_j1_FileItemStream : 'any1. 'any1 -> unit = fun (fileItem) ->
        let fileItem = Obj.repr fileItem in
        begin
        let logUtil_arg : Obj.t ref = ref ((Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))))) in ();
        let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
        let commonSeps : CommonSeps.commonSeps ref = ref (((CommonSeps.getInstance ()) :> CommonSeps.commonSeps)) in ();
        ignore ((!stringBuffer)#append ("FileItem Log:"));
        ignore ((!stringBuffer)#append ((!commonSeps)#nEW_LINE));
        ignore ((!stringBuffer)#append ("Content Type:"));
        ignore ((!stringBuffer)#append (((Obj.magic fileItem)#getContentType ())));
        ignore ((!stringBuffer)#append ((!commonSeps)#nEW_LINE));
        ignore ((!stringBuffer)#append ("Field Name:"));
        ignore ((!stringBuffer)#append (((Obj.magic fileItem)#getFieldName ())));
        ignore ((!stringBuffer)#append ((!commonSeps)#nEW_LINE));
        ignore ((!stringBuffer)#append ("Name:"));
        ignore ((!stringBuffer)#append (((Obj.magic fileItem)#getName ())));
        ignore ((!stringBuffer)#append ((!commonSeps)#nEW_LINE));
        ignore ((!stringBuffer)#append ("Size:"));
        ignore ((!stringBuffer)#append (" Not Calculated Yet"));
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#hTTP)) then begin
            ignore ((Obj.magic (!logUtil_arg))#putF ((java_string_of (Obj.repr (!stringBuffer))), (getInstance ()), "log()"))
        end
        end [@@warning "-20"]

and log_j1_FileItem : 'any1. 'any1 -> unit = fun (fileItem) ->
        let fileItem = Obj.repr fileItem in
        begin
        let logUtil_arg : Obj.t ref = ref ((Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))))) in ();
        let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
        let commonSeps : CommonSeps.commonSeps ref = ref (((CommonSeps.getInstance ()) :> CommonSeps.commonSeps)) in ();
        ignore ((!stringBuffer)#append ("FileItem Log:"));
        ignore ((!stringBuffer)#append ((!commonSeps)#nEW_LINE));
        ignore ((!stringBuffer)#append ("Content Type:"));
        ignore ((!stringBuffer)#append (((Obj.magic fileItem)#getContentType ())));
        ignore ((!stringBuffer)#append ((!commonSeps)#nEW_LINE));
        ignore ((!stringBuffer)#append ("Field Name:"));
        ignore ((!stringBuffer)#append (((Obj.magic fileItem)#getFieldName ())));
        ignore ((!stringBuffer)#append ((!commonSeps)#nEW_LINE));
        ignore ((!stringBuffer)#append ("Name:"));
        ignore ((!stringBuffer)#append (((Obj.magic fileItem)#getName ())));
        ignore ((!stringBuffer)#append ((!commonSeps)#nEW_LINE));
        ignore ((!stringBuffer)#append ("Size:"));
        ignore ((!stringBuffer)#appendlong ((java_to_int (Obj.repr (((Obj.magic fileItem)#getSize ()))))));
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#hTTPREQUEST)) then begin
            ignore ((Obj.magic (!logUtil_arg))#putF ((java_string_of (Obj.repr (!stringBuffer))), (getInstance ()), "log()"))
        end
        end [@@warning "-20"]
let () = java_register_static "HttpFileUploadUtil.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))
let () = java_register_static "HttpFileUploadUtil.log" (fun arguments -> Obj.repr (log (Obj.obj arguments)))
let () = java_register_static "HttpFileUploadUtil.log_j1_FileItemStream" (fun arguments -> Obj.repr (log_j1_FileItemStream (Obj.obj arguments)))
let () = java_register_static "HttpFileUploadUtil.log_j1_FileItem" (fun arguments -> Obj.repr (log_j1_FileItem (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new httpFileUploadUtil ())))


