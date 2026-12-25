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
(* package org.allbinary.logic.system.os *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.logic.communication.log.PreLogUtil *)
(* import org.allbinary.logic.string.StringMaker *)
(* import org.allbinary.logic.string.StringUtil *)
(* import org.allbinary.string.CommonSeps *)
(* import org.allbinary.string.CommonStrings *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "SystemProperties.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "SystemProperties.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class systemProperties () =
  object (self)
    val mutable commonStrings : CommonStrings.commonStrings = (Obj.magic 0)
    method commonStrings = commonStrings
    method set_commonStrings value' = commonStrings <- value'
    val mutable oS_NAME : string = ""
    method oS_NAME = oS_NAME
    method set_oS_NAME value' = oS_NAME <- value'
    val mutable oS_ARCH : string = ""
    method oS_ARCH = oS_ARCH
    method set_oS_ARCH value' = oS_ARCH <- value'
    val mutable oS_VERSION : string = ""
    method oS_VERSION = oS_VERSION
    method set_oS_VERSION value' = oS_VERSION <- value'
    val mutable uSER_HOME : string = ""
    method uSER_HOME = uSER_HOME
    method set_uSER_HOME value' = uSER_HOME <- value'
    
    

    method getName () : string =
        begin
        (java_system_get_property (oS_NAME))
        end
    

    method getArch () : string =
        begin
        (java_system_get_property (oS_ARCH))
        end
    

    method getVersion () : string =
        begin
        (java_system_get_property (oS_VERSION))
        end
    

    method getUserHomePath () : string =
        begin
        (java_system_get_property (uSER_HOME))
        end
    

    method getJavaHome () : string =
        begin
        (try
            (java_system_get_property ("java.java.home"))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            ignore (Obj.magic (java_call_static "PreLogUtil.putOE" (Obj.repr (commonStrings#eXCEPTION, (Obj.magic self), "getJavaHome()", e))));
            (StringUtil.getInstance ())#nULL_STRING
        end)
        end
    

    method getTempDir () : string =
        begin
        (try
            (java_system_get_property ("java.io.tmpdir"))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            ignore (Obj.magic (java_call_static "PreLogUtil.putOE" (Obj.repr (commonStrings#eXCEPTION, (Obj.magic self), "getTempDir()", e))));
            (StringUtil.getInstance ())#nULL_STRING
        end)
        end
    

    method getLibraryPath () : string =
        begin
        (try
            (java_system_get_property ("java.library.path"))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            ignore (Obj.magic (java_call_static "PreLogUtil.putOE" (Obj.repr (commonStrings#eXCEPTION, (Obj.magic self), "getLibraryPath()", e))));
            (StringUtil.getInstance ())#nULL_STRING
        end)
        end
    

    method getClassPath () : string =
        begin
        (try
            (java_system_get_property ("java.class.path"))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            ignore (Obj.magic (java_call_static "PreLogUtil.putOE" (Obj.repr (commonStrings#eXCEPTION, (Obj.magic self), "getClassPath()", e))));
            (StringUtil.getInstance ())#nULL_STRING
        end)
        end
    

    method getUserHome () : string =
        begin
        (try
            (java_system_get_property ("user.home"))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            ignore (Obj.magic (java_call_static "PreLogUtil.putOE" (Obj.repr (commonStrings#eXCEPTION, (Obj.magic self), "getUserHome()", e))));
            (StringUtil.getInstance ())#nULL_STRING
        end)
        end
    

    method getUserDir () : string =
        begin
        (try
            (java_system_get_property ("user.dir"))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            ignore (Obj.magic (java_call_static "PreLogUtil.putOE" (Obj.repr (commonStrings#eXCEPTION, (Obj.magic self), "getUserDir()", e))));
            (StringUtil.getInstance ())#nULL_STRING
        end)
        end
    

    method printUsage : 'any1. 'any1 -> unit = fun (anyType) ->
        let anyType = Obj.repr anyType in
        begin
        (print_endline (java_string_of (Obj.repr ((java_string_of (Obj.repr (((((new StringMaker.stringMaker ())#append ("Usage: java -cp "))#append ((self#getClassPath ())))#append ((CommonSeps.getInstance ())#sPACE))#append ((java_get_class (Obj.repr anyType))))))))))
        end

    initializer
      begin
        commonStrings <- ((CommonStrings.getInstance ()) :> CommonStrings.commonStrings);
        oS_NAME <- "os.name";
        oS_ARCH <- "os.arch";
        oS_VERSION <- "os.version";
        uSER_HOME <- "user.home";
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.system.os.SystemProperties"
  end
let () = java_register_constructor "SystemProperties" (fun arguments -> Obj.repr (new systemProperties (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "SystemProperties.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new systemProperties ())))


