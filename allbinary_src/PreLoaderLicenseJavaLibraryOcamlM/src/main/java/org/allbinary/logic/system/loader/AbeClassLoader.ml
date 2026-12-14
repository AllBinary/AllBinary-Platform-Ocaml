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
(* package org.allbinary.logic.system.loader *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.io.FileInputStream *)
(* import java.io.IOException *)
(* import java.util.Map *)
(* import org.allbinary.logic.StdUtil *)
(* import org.allbinary.logic.communication.log.LogBuffer *)
(* import org.allbinary.logic.communication.log.LogFactory *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.io.StreamUtil *)
(* import org.allbinary.logic.io.path.AbPathData *)
(* import org.allbinary.logic.string.StringUtil *)
(* import org.allbinary.logic.system.security.AbCryptUtil *)
(* import org.allbinary.globals.URLGLOBALS *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

let classes_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_classes : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !classes_cell with Lazy.Undefined -> java_null)
let set_classes value' = classes_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "AbeClassLoader.get_classes" (fun _ -> Obj.repr (get_classes ()))
let () = java_register_static "AbeClassLoader.set_classes" (fun value' -> set_classes value'; Obj.repr ())
let pATH : string ref = ref ((Obj.magic 0))
let get_pATH () = !pATH
let set_pATH value' = pATH := value'
let () = java_register_static "AbeClassLoader.get_pATH" (fun _ -> Obj.repr (get_pATH ()))
let () = java_register_static "AbeClassLoader.set_pATH" (fun value' -> set_pATH (Obj.obj value'); Obj.repr ())
class abeClassLoader (parent, (key_arg : string)) =
  object (self)
    inherit ClassLoader.classLoader (parent) as super
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable abCryptUtil : AbCryptUtil.abCryptUtil = (Obj.magic 0)
    method abCryptUtil = abCryptUtil
    method set_abCryptUtil value' = abCryptUtil <- value'
    val mutable lOAD_CLASS : string = ""
    method lOAD_CLASS = lOAD_CLASS
    method set_lOAD_CLASS value' = lOAD_CLASS <- value'
    val mutable eNCRYPTED_EXTENSION : string = ""
    method eNCRYPTED_EXTENSION = eNCRYPTED_EXTENSION
    method set_eNCRYPTED_EXTENSION value' = eNCRYPTED_EXTENSION <- value'
    val mutable key : string = ""
    method key = key
    method set_key value' = key <- value'
    
    

    method findLoadedClass1 ((name : string)) : string =
        begin
        (Obj.magic ((Obj.magic (get_classes ()))#get (name)))
        end [@@warning "-7"]
    

    method loadClass_j1 ((name : string)) : string =
        begin
        (self#loadClass_j2 (name, false))
        end [@@warning "-7"]
    

    method loadClass ((name : string), (resolve : bool)) : string =
        try
        begin
        let loadedWith : string ref = ref ("findLoadedClass1") in ();
        let logBuffer : LogBuffer.logBuffer ref = ref (((new LogBuffer.logBuffer ()) :> LogBuffer.logBuffer)) in ();
        (try
            let myClass : string ref = ref ((self#findLoadedClass1 (name))) in ();
            if ((Obj.repr (!myClass)) == (Obj.repr ((Obj.magic 0)))) then begin
                (try
                    loadedWith := "super.loadClass";
                    let normalClass : string ref = ref ((super#loadClass (name, resolve))) in ();
                    if ((Obj.repr (!normalClass)) != (Obj.repr ((Obj.magic 0)))) then begin
                        raise (Java_return (Obj.repr (!normalClass)))
                    end
                with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
                    ignore ((!logBuffer)#add ((Obj.magic (java_call_static "LogFactory.getInstance" (Obj.repr (((("Failed to Load Class: " ^ name) ^ "\nwith: ") ^ !loadedWith), (Obj.magic self), lOAD_CLASS, e))))))
                end);
                let classBytes : int array ref = ref ((self#loadClassBytesFromFile (name))) in ();
                if ((Obj.repr (!classBytes)) == (Obj.repr ((Obj.magic 0)))) then begin
                    raise (Allbinary_java_exception.java_exception "ClassNotFoundException" (Obj.repr (((("My Bytes not loaded for: " ^ name) ^ "\nwith: ") ^ "loadClassBytes"))))
                end;
                myClass := (self#defineClass (name, !classBytes, 0, (Array.length (!classBytes))));
                if ((Obj.repr (!myClass)) == (Obj.repr ((Obj.magic 0)))) then begin
                    raise (Allbinary_java_exception.java_exception "ClassNotFoundException" (Obj.repr (((("My Class Not Defineable for: " ^ name) ^ "\nwith: ") ^ "loadClassBytes"))))
                end;
                ignore ((Obj.magic (get_classes ()))#put (name, !myClass))
            end else begin
                ignore ((!logBuffer)#add ((Obj.magic (java_call_static "LogFactory.getInstanceF" (Obj.repr (((("Already Loaded: " ^ name) ^ "\nwith: ") ^ !loadedWith), (Obj.magic self), lOAD_CLASS))))))
            end;
            ignore (self#resolveClass (!myClass));
            !myClass
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#lOADERERROR)) then begin
                ignore ((!logBuffer)#logAll ());
                ignore ((Obj.magic logUtil)#put (((("Failure loading: " ^ name) ^ "\nwith: ") ^ !loadedWith), (Obj.magic self), lOAD_CLASS, e))
            end;
            (Obj.magic 0)
        end)
        end
        with Java_return value -> Obj.obj value [@@warning "-7"]

    method loadClass_j2 ((name : string), (resolve : bool)) : string =
        try
        begin
        let loadedWith : string ref = ref ("findLoadedClass1") in ();
        let logBuffer : LogBuffer.logBuffer ref = ref (((new LogBuffer.logBuffer ()) :> LogBuffer.logBuffer)) in ();
        (try
            let myClass : string ref = ref ((self#findLoadedClass1 (name))) in ();
            if ((Obj.repr (!myClass)) == (Obj.repr ((Obj.magic 0)))) then begin
                (try
                    loadedWith := "super.loadClass";
                    let normalClass : string ref = ref ((super#loadClass (name, resolve))) in ();
                    if ((Obj.repr (!normalClass)) != (Obj.repr ((Obj.magic 0)))) then begin
                        raise (Java_return (Obj.repr (!normalClass)))
                    end
                with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
                    ignore ((!logBuffer)#add ((Obj.magic (java_call_static "LogFactory.getInstance" (Obj.repr (((("Failed to Load Class: " ^ name) ^ "\nwith: ") ^ !loadedWith), (Obj.magic self), lOAD_CLASS, e))))))
                end);
                let classBytes : int array ref = ref ((self#loadClassBytesFromFile (name))) in ();
                if ((Obj.repr (!classBytes)) == (Obj.repr ((Obj.magic 0)))) then begin
                    raise (Allbinary_java_exception.java_exception "ClassNotFoundException" (Obj.repr (((("My Bytes not loaded for: " ^ name) ^ "\nwith: ") ^ "loadClassBytes"))))
                end;
                myClass := (self#defineClass (name, !classBytes, 0, (Array.length (!classBytes))));
                if ((Obj.repr (!myClass)) == (Obj.repr ((Obj.magic 0)))) then begin
                    raise (Allbinary_java_exception.java_exception "ClassNotFoundException" (Obj.repr (((("My Class Not Defineable for: " ^ name) ^ "\nwith: ") ^ "loadClassBytes"))))
                end;
                ignore ((Obj.magic (get_classes ()))#put (name, !myClass))
            end else begin
                ignore ((!logBuffer)#add ((Obj.magic (java_call_static "LogFactory.getInstanceF" (Obj.repr (((("Already Loaded: " ^ name) ^ "\nwith: ") ^ !loadedWith), (Obj.magic self), lOAD_CLASS))))))
            end;
            ignore (self#resolveClass (!myClass));
            !myClass
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#lOADERERROR)) then begin
                ignore ((!logBuffer)#logAll ());
                ignore ((Obj.magic logUtil)#put (((("Failure loading: " ^ name) ^ "\nwith: ") ^ !loadedWith), (Obj.magic self), lOAD_CLASS, e))
            end;
            (Obj.magic 0)
        end)
        end
        with Java_return value -> Obj.obj value [@@warning "-7"]
    

    method loadClassBytesFromFile ((name : string)) : int array =
        try
        begin
        let in_ : java_file_input_stream ref = ref (((Obj.magic 0) :> java_file_input_stream)) in ();
        let cname : string ref = ref ((StringUtil.getInstance ())#eMPTY_STRING) in ();
        (try
            cname := ((java_string_of (Obj.repr (!pATH)) ^ (java_string_replace name (Obj.repr ('.')) (Obj.repr ((Obj.magic (java_call_static "AbPathData.getInstance" (Obj.repr ())))#sEPARATORCHAR)))) ^ eNCRYPTED_EXTENSION);
            in_ := (new java_file_input_stream (Obj.repr (!cname)));
            let decrypted : int array ref = ref ((abCryptUtil#decrypt (!in_, key))) in ();
            raise (Java_return (Obj.repr (!decrypted)))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#lOADERERROR)) then begin
                ignore ((Obj.magic logUtil)#put (((("(Before LogBuffer Output) Failure loading Encrypted: " ^ name) ^ " File: ") ^ !cname), "AbeClassLoader", "loadClassBytes", e))
            end;
            ignore ((StreamUtil.getInstance ())#close (!in_))
        end);
        (Obj.magic 0)
        end
        with Java_return value -> Obj.obj value [@@warning "-7"]
    

    method oldLoadClass ((name : string), (resolve : bool)) : string =
        try
        begin
        let loadedWith : string ref = ref ("findLoadedClass1") in ();
        (try
            let myClass : string ref = ref ((self#findLoadedClass1 (name))) in ();
            if ((Obj.repr (!myClass)) == (Obj.repr ((Obj.magic 0)))) then begin
                (try
                    loadedWith := "super.loadClass";
                    let normalClass : string ref = ref ((super#loadClass (name, resolve))) in ();
                    if ((Obj.repr (!normalClass)) != (Obj.repr ((Obj.magic 0)))) then begin
                        raise (Java_return (Obj.repr (!normalClass)))
                    end
                with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
                    if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#lOADER)) then begin
                        ignore ((Obj.magic logUtil)#putF (((("Failed Loaded Class: " ^ name) ^ " with: ") ^ !loadedWith), (Obj.magic self), lOAD_CLASS))
                    end
                end);
                loadedWith := "loadClassBytes";
                let classBytes : int array ref = ref ((self#loadClassBytesFromFile (name))) in ();
                if ((Obj.repr (!classBytes)) == (Obj.repr ((Obj.magic 0)))) then begin
                    raise (Allbinary_java_exception.java_exception "ClassNotFoundException" (Obj.repr (("Bytes not loaded for: " ^ name))))
                end;
                myClass := (self#defineClass (name, !classBytes, 0, (Array.length (!classBytes))));
                if ((Obj.repr (!myClass)) == (Obj.repr ((Obj.magic 0)))) then begin
                    raise (Allbinary_java_exception.java_exception "ClassNotFoundException" (Obj.repr (("Class Not Defineable for: " ^ name))))
                end;
                ignore ((Obj.magic (get_classes ()))#put (name, !myClass))
            end else begin
                if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#lOADER)) then begin
                    ignore ((Obj.magic logUtil)#putF (((("Already Loaded: " ^ name) ^ " with: ") ^ !loadedWith), (Obj.magic self), lOAD_CLASS))
                end
            end;
            ignore (self#resolveClass (!myClass));
            !myClass
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#lOADERERROR)) then begin
                ignore ((Obj.magic logUtil)#put (("Failure loading: " ^ name), "AbeClassLoader", lOAD_CLASS, e))
            end;
            (Obj.magic 0)
        end)
        end
        with Java_return value -> Obj.obj value [@@warning "-7"]

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        abCryptUtil <- ((AbCryptUtil.getInstance ()) :> AbCryptUtil.abCryptUtil);
        lOAD_CLASS <- "loadClass";
        eNCRYPTED_EXTENSION <- ((Obj.magic (java_call_static "AbPathData.getInstance" (Obj.repr ())))#eXTENSION_SEP ^ "abc");
        ();
        (* super(...) is the inherit clause *) ();
        key <- key_arg;
        pATH := ((URLGLOBALS.getWebappPath ()) ^ "WEB-INF/classes/")
      end
    method jvmBinaryClassName () = "org.allbinary.logic.system.loader.AbeClassLoader"
  end [@@warning "-20"]
let () = java_register_constructor "AbeClassLoader" (fun arguments -> Obj.repr (new abeClassLoader (Obj.obj arguments)))

let () = classes_cell := lazy (Obj.repr (((Obj.magic (Allbinary_java_null.java_non_null "StdUtil.getInstance" (java_call_static "StdUtil.getInstance" (Obj.repr ()))))#createHashMap ())))


