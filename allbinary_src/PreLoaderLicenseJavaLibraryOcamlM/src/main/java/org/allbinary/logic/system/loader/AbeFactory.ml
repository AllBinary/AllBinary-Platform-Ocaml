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
(* import java.lang.reflect.Constructor *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.java.anyType.ConstructorUtil *)
(* import org.allbinary.logic.string.StringMaker *)
(* import org.allbinary.logic.system.security.AbKeys *)
(* import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface *)
(* import org.allbinary.logic.system.security.licensing.LicensingException *)
(* import org.allbinary.string.CommonSeps *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "AbeFactory.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "AbeFactory.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class abeFactory () =
  object (self)
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable useCustomLoader : bool = false
    method useCustomLoader = useCustomLoader
    method set_useCustomLoader value' = useCustomLoader <- value'
    
    

    method getInstance : 'any1. 'any1 * string -> Obj.t = fun (abeClientInformation, (className : string)) ->
        let abeClientInformation = Obj.repr abeClientInformation in
        begin
        (try
            (Obj.repr (((self#getClass ((Obj.magic abeClientInformation), className))#newInstance ())))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#lOADERERROR)) then begin
                ignore ((Obj.magic logUtil)#put (("Failure for: " ^ className), (Obj.magic self), "getInstance(classname)", e))
            end;
            raise e
        end)
        end [@@warning "-20"]

    method getInstance_j2 : 'any1. 'any1 * string -> Obj.t = fun (abeClientInformation, (className : string)) ->
        let abeClientInformation = Obj.repr abeClientInformation in
        begin
        (try
            (Obj.repr (((self#getClass ((Obj.magic abeClientInformation), className))#newInstance ())))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#lOADERERROR)) then begin
                ignore ((Obj.magic logUtil)#put (("Failure for: " ^ className), (Obj.magic self), "getInstance(classname)", e))
            end;
            raise e
        end)
        end [@@warning "-20"]
    

    method getInstance_j4 : 'any1. 'any1 * string * string array * Obj.t array -> Obj.t = fun (abeClientInformation, (className : string), (classes : string array), (params : Obj.t array)) ->
        let abeClientInformation = Obj.repr abeClientInformation in
        try
        begin
        let constructor : Obj.t ref = ref ((Obj.repr (Obj.magic 0))) in ();
        (try
            let parent : Obj.t ref = ref ((Obj.repr (WebappClassLoaderInfo.getLoader ()))) in ();
            if useCustomLoader then begin
                let loader : Obj.t ref = ref ((Obj.repr (new AbeClassLoader.abeClassLoader ((Obj.magic !parent), ((AbKeys.getInstance ())#getKey ((Obj.magic abeClientInformation), className)))))) in ();
                let myClass : string ref = ref (((Obj.magic (!loader))#loadClass (className))) in ();
                constructor := Obj.repr ((raise (Allbinary_java_exception.java_exception "NoSuchMethodException" (Obj.repr ()))));
                raise (Java_return (Obj.repr (((Obj.magic (!constructor))#newInstance (params)))))
            end else begin
                let myClass : string ref = ref (((Obj.magic (!parent))#loadClass (className))) in ();
                constructor := Obj.repr ((raise (Allbinary_java_exception.java_exception "NoSuchMethodException" (Obj.repr ()))));
                raise (Java_return (Obj.repr (((Obj.magic (!constructor))#newInstance (params)))))
            end
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#lOADERERROR)) then begin
                let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
                ignore ((!stringBuffer)#append ("Failure for: "));
                ignore ((!stringBuffer)#append (className));
                ignore ((!stringBuffer)#append ((CommonSeps.getInstance ())#sPACE));
                ignore ((!stringBuffer)#append ((ConstructorUtil.view ((Obj.magic !constructor), (CommonSeps.getInstance ())#nEW_LINE))));
                ignore ((Obj.magic logUtil)#put ((java_string_of (Obj.repr (!stringBuffer))), (Obj.magic self), "getInstance(className,params)", e))
            end;
            raise e
        end)
        end
        with Java_return value -> Obj.obj value [@@warning "-20"]
    

    method getClass : 'any1. 'any1 * string -> string = fun (abeClientInformation, (className : string)) ->
        let abeClientInformation = Obj.repr abeClientInformation in
        try
        begin
        (try
            let parent : Obj.t ref = ref ((Obj.repr (WebappClassLoaderInfo.getLoader ()))) in ();
            if useCustomLoader then begin
                let loader : Obj.t ref = ref ((Obj.repr (new AbeClassLoader.abeClassLoader ((Obj.magic !parent), ((AbKeys.getInstance ())#getKey ((Obj.magic abeClientInformation), className)))))) in ();
                let c : string ref = ref (((Obj.magic (!loader))#loadClass (className))) in ();
                raise (Java_return (Obj.repr (!c)))
            end else begin
                let c : string ref = ref (((Obj.magic (!parent))#loadClass (className))) in ();
                raise (Java_return (Obj.repr (!c)))
            end
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#lOADERERROR)) then begin
                ignore ((Obj.magic logUtil)#put (("Failure for: " ^ className), (Obj.magic self), "getClass(className)", e))
            end;
            raise e
        end)
        end
        with Java_return value -> Obj.obj value [@@warning "-20"]

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        useCustomLoader <- false;
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.system.loader.AbeFactory"
  end [@@warning "-20"]
let () = java_register_constructor "AbeFactory" (fun arguments -> Obj.repr (new abeFactory (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "AbeFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new abeFactory ())))


