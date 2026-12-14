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
(* package admin.tags *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.lang.reflect.Method *)
(* import javax.servlet.http.HttpServletRequest *)
(* import javax.servlet.jsp.JspTagException *)
(* import admin.taghelpers.TagHelperFactoryInterface *)
(* import org.allbinary.logic.communication.http.request.AbResponseHandler *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.communication.sql.SqlStrings *)
(* import org.allbinary.logic.java.bool.BooleanUtil *)
(* import org.allbinary.logic.string.StringMaker *)
(* import org.allbinary.logic.string.StringValidationUtil *)
(* import org.allbinary.logic.system.security.licensing.LicensingException *)
(* import tags.PropertiesTag *)
(* import org.allbinary.globals.GLOBALS2 *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

class tableTag () =
  object (self)
    inherit PropertiesTag.propertiesTag ()
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable enabled : string = ""
    method enabled = enabled
    method set_enabled value' = enabled <- value'
    val mutable tagHelperFactoryInterface : Obj.t = Obj.repr 0
    method tagHelperFactoryInterface : 'r. 'r = Obj.magic tagHelperFactoryInterface
    method set_tagHelperFactoryInterface : 'v. 'v -> unit = fun value' -> tagHelperFactoryInterface <- Obj.repr value'
    val mutable tagRequestHelperFactoryInterface : Obj.t = Obj.repr 0
    method tagRequestHelperFactoryInterface : 'r. 'r = Obj.magic tagRequestHelperFactoryInterface
    method set_tagRequestHelperFactoryInterface : 'v. 'v -> unit = fun value' -> tagRequestHelperFactoryInterface <- Obj.repr value'
    val mutable requestObject : Obj.t = (Obj.magic 0)
    method requestObject = requestObject
    method set_requestObject value' = requestObject <- value'
    val mutable current : int = (Obj.magic 0)
    method current = current
    method set_current value' = current <- value'
    val mutable total : int = (Obj.magic 0)
    method total = total
    method set_total value' = total <- value'
    
    

    method setIsSelected ((enabled_arg : string)) : unit =
        begin
        enabled <- enabled_arg
        end [@@warning "-7"]
    

    method isEnabled () : bool =
        try
        begin
        if (not ((StringValidationUtil.getInstance ())#isEmpty (enabled))) then begin
            if (((BooleanUtil.getInstance ())#getFromString (enabled)) || ((String.compare enabled ("on")) == 0)) then begin
                raise (Java_return (Obj.repr (true)))
            end
        end;
        false
        end
        with Java_return value -> Obj.obj value [@@warning "-7"]
    

    method setTagHelperFactory : 'any1. 'any1 -> unit = fun (tagHelperFactoryInterface_arg) ->
        let tagHelperFactoryInterface_arg = Obj.repr tagHelperFactoryInterface_arg in
        begin
        tagHelperFactoryInterface <- Obj.repr ((Obj.magic tagHelperFactoryInterface_arg))
        end [@@warning "-7-20"]
    

    method getTagHelperFactoryInterface : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic tagHelperFactoryInterface)))
        end [@@warning "-7"]
    

    method setTagRequestHelperFactory : 'any1. 'any1 -> unit = fun (tagHelperFactoryInterface_arg) ->
        let tagHelperFactoryInterface_arg = Obj.repr tagHelperFactoryInterface_arg in
        begin
        tagRequestHelperFactoryInterface <- Obj.repr ((Obj.magic tagHelperFactoryInterface_arg))
        end [@@warning "-7-20"]
    

    method getTagRequestHelperFactoryInterface : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic tagRequestHelperFactoryInterface)))
        end [@@warning "-7"]
    

    method setCurrent ((current_arg : int)) : unit =
        begin
        current <- current_arg
        end [@@warning "-7"]
    

    method getCurrent () : int =
        begin
        current
        end [@@warning "-7"]
    

    method setTotal ((total_arg : int)) : unit =
        begin
        total <- total_arg
        end [@@warning "-7"]
    

    method getTotal () : int =
        begin
        total
        end [@@warning "-7"]
    

    method drop () : string =
        begin
        (try
            let anyType : Obj.t ref = ref ((Obj.repr ((self#getTagHelperFactoryInterface ())#getInstance ((self#getPropertiesHashMap ()), pageContext)))) in ();
            let addressHelperClass : string ref = ref ((java_get_class (Obj.repr (!anyType)))) in ();
            let method_ : Obj.t ref = ref ((Obj.repr (raise (Allbinary_java_exception.java_exception "NoSuchMethodException" (Obj.repr ()))))) in ();
            let result : string ref = ref ((Obj.magic ((Obj.magic (!method_))#invoke (!anyType, (Obj.magic 0))))) in ();
            !result
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            let error : string ref = ref ("Failed to drop table") in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLTAGSERROR)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#eXCEPTION, (Obj.magic self), (self#commonStrings)#dROP, e))
            end;
            !error
        end)
        end [@@warning "-7"]
    

    method create () : string =
        begin
        (try
            let anyType : Obj.t ref = ref ((Obj.repr ((self#getTagHelperFactoryInterface ())#getInstance ((self#getPropertiesHashMap ()), pageContext)))) in ();
            let addressHelperClass : string ref = ref ((java_get_class (Obj.repr (!anyType)))) in ();
            let method_ : Obj.t ref = ref ((Obj.repr (raise (Allbinary_java_exception.java_exception "NoSuchMethodException" (Obj.repr ()))))) in ();
            let result : string ref = ref ((Obj.magic ((Obj.magic (!method_))#invoke (!anyType, (Obj.magic 0))))) in ();
            !result
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            let error : string ref = ref ("Failed to create table") in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLTAGSERROR)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#eXCEPTION, (Obj.magic self), "create()", e))
            end;
            !error
        end)
        end [@@warning "-7"]
    

    method restore () : string =
        begin
        (try
            let anyType : Obj.t ref = ref ((Obj.repr ((self#getTagHelperFactoryInterface ())#getInstance ((self#getPropertiesHashMap ()), pageContext)))) in ();
            let addressHelperClass : string ref = ref ((java_get_class (Obj.repr (!anyType)))) in ();
            let method_ : Obj.t ref = ref ((Obj.repr (raise (Allbinary_java_exception.java_exception "NoSuchMethodException" (Obj.repr ()))))) in ();
            let result : string ref = ref ((Obj.magic ((Obj.magic (!method_))#invoke (!anyType, (Obj.magic 0))))) in ();
            !result
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            let error : string ref = ref ("Failed to restore backup") in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLTAGSERROR)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#eXCEPTION, (Obj.magic self), "restore()", e))
            end;
            !error
        end)
        end [@@warning "-7"]
    

    method backup () : string =
        begin
        (try
            let anyType : Obj.t ref = ref ((Obj.repr ((self#getTagHelperFactoryInterface ())#getInstance ((self#getPropertiesHashMap ()), pageContext)))) in ();
            let addressHelperClass : string ref = ref ((java_get_class (Obj.repr (!anyType)))) in ();
            let method_ : Obj.t ref = ref ((Obj.repr (raise (Allbinary_java_exception.java_exception "NoSuchMethodException" (Obj.repr ()))))) in ();
            let result : string ref = ref ((Obj.magic ((Obj.magic (!method_))#invoke (!anyType, (Obj.magic 0))))) in ();
            !result
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            let error : string ref = ref ("Failed to make backup") in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLTAGSERROR)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#eXCEPTION, (Obj.magic self), "backup()", e))
            end;
            !error
        end)
        end [@@warning "-7"]
    

    method insert () : string =
        begin
        (try
            let helperClass : string ref = ref ((java_get_class (Obj.repr requestObject))) in ();
            let method_ : Obj.t ref = ref ((Obj.repr (raise (Allbinary_java_exception.java_exception "NoSuchMethodException" (Obj.repr ()))))) in ();
            let result : string ref = ref ((Obj.magic ((Obj.magic (!method_))#invoke (requestObject, (Obj.magic 0))))) in ();
            !result
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            let error : string ref = ref ("Failed to insert") in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLTAGSERROR)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#eXCEPTION, (Obj.magic self), "insert()", e))
            end;
            !error
        end)
        end [@@warning "-7"]
    

    method delete () : string =
        begin
        (try
            let helperClass : string ref = ref ((java_get_class (Obj.repr requestObject))) in ();
            let method_ : Obj.t ref = ref ((Obj.repr (raise (Allbinary_java_exception.java_exception "NoSuchMethodException" (Obj.repr ()))))) in ();
            let result : string ref = ref ((Obj.magic ((Obj.magic (!method_))#invoke (requestObject, (Obj.magic 0))))) in ();
            !result
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            let error : string ref = ref ("Failed to delete") in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLTAGSERROR)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#eXCEPTION, (Obj.magic self), "delete()", e))
            end;
            !error
        end)
        end [@@warning "-7"]
    

    method update () : string =
        begin
        (try
            let helperClass : string ref = ref ((java_get_class (Obj.repr requestObject))) in ();
            let method_ : Obj.t ref = ref ((Obj.repr (raise (Allbinary_java_exception.java_exception "NoSuchMethodException" (Obj.repr ()))))) in ();
            let result : string ref = ref ((Obj.magic ((Obj.magic (!method_))#invoke (requestObject, (Obj.magic 0))))) in ();
            !result
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            let error : string ref = ref ("Failed to update") in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#sQLTAGSERROR)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#eXCEPTION, (Obj.magic self), "update()", e))
            end;
            !error
        end)
        end [@@warning "-7"]
    

    method doStartTag () : int =
        try
        begin
        (try
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#jSPTAG)) then begin
                let request : Obj.t ref = ref ((Obj.repr (Obj.magic ((self#pageContext)#getRequest ())))) in ();
                let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
                ignore ((!stringBuffer)#append ("TableTag Helper: "));
                ignore ((!stringBuffer)#append ((java_get_class (Obj.repr (self#getTagHelperFactoryInterface ())))));
                ignore ((!stringBuffer)#append (" Request URI: "));
                ignore ((!stringBuffer)#append (((Obj.magic (!request))#getRequestURI ())));
                ignore ((Obj.magic logUtil)#putF ((java_string_of (Obj.repr (!stringBuffer))), (Obj.magic self), (self#tagStrings)#dO_START_TAG))
            end;
            if ((Obj.repr ((self#getTagRequestHelperFactoryInterface ()))) != (Obj.repr ((Obj.magic 0)))) then begin
                if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#jSPTAG)) then begin
                    ignore ((Obj.magic logUtil)#putF (("TableTag RequestHelper: " ^ (java_get_class (Obj.repr (self#getTagRequestHelperFactoryInterface ())))), (Obj.magic self), (self#tagStrings)#dO_START_TAG))
                end
            end else begin
                if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#jSPTAG)) then begin
                    ignore ((Obj.magic logUtil)#putF ("TableTag RequestHelper: null", (Obj.magic self), (self#tagStrings)#dO_START_TAG))
                end
            end;
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#jSPTAG)) then begin
                ignore ((Obj.magic logUtil)#putF (("TableTag this.getCommand(): " ^ java_string_of (Obj.repr ((self#getCommand ())))), (Obj.magic self), (Obj.magic tagStrings)#dO_START_TAG))
            end;
            if (self#isEnabled ()) then begin
                if ((Obj.repr ((self#getCommand ()))) != (Obj.repr ((Obj.magic 0)))) then begin
                    if (((((((self#getCommand ())#compareTo ((self#commonStrings)#iNSERT)) == 0) || (((self#getCommand ())#compareTo ((SqlStrings.getInstance ())#iNSERT_INTO)) == 0)) || (((self#getCommand ())#compareTo ((Obj.magic commonStrings)#dELETE)) == 0)) || (((self#getCommand ())#compareTo ((Obj.magic commonStrings)#uPDATE)) == 0)) || (((self#getCommand ())#compareTo ((SqlStrings.getInstance ())#uPDATE)) == 0)) then begin
                        requestObject <- (Obj.repr (((self#getTagRequestHelperFactoryInterface ())#getInstance ((self#getPropertiesHashMap ()), pageContext))))
                    end;
                    if ((((self#getCommand ())#compareTo ((self#commonStrings)#iNSERT)) == 0) || (((self#getCommand ())#compareTo ((SqlStrings.getInstance ())#iNSERT_INTO)) == 0)) then begin
                        ignore (self#insert ())
                    end else if (((self#getCommand ())#compareTo ((Obj.magic commonStrings)#dELETE)) == 0) then begin
                        ignore (self#delete ())
                    end else if ((((self#getCommand ())#compareTo ((Obj.magic commonStrings)#uPDATE)) == 0) || (((self#getCommand ())#compareTo ((SqlStrings.getInstance ())#uPDATE)) == 0)) then begin
                        ignore (self#update ())
                    end;
                    if (((self#getCommand ())#compareTo ((GLOBALS2.get_bACKUP ()))) == 0) then begin
                        let output : string ref = ref ((self#backup ())) in ();
                        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#jSPTAGEXTRAOUTPUT)) then begin
                            ignore (((self#pageContext)#getOut ())#print ((!output ^ "<br />")))
                        end;
                        raise (Java_return (Obj.repr (sKIP_BODY)))
                    end else if (((self#getCommand ())#compareTo ((GLOBALS2.get_rESTORE ()))) == 0) then begin
                        ignore ((self#getPropertiesHashMap ())#put ("current", (self#getCurrent ())));
                        ignore ((self#getPropertiesHashMap ())#put ("total", (self#getTotal ())));
                        let output : string ref = ref ((self#restore ())) in ();
                        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#jSPTAGEXTRAOUTPUT)) then begin
                            ignore (((self#pageContext)#getOut ())#print ((!output ^ "<br />")))
                        end;
                        raise (Java_return (Obj.repr (sKIP_BODY)))
                    end else if (((self#getCommand ())#compareTo ((Obj.magic commonStrings)#dROP)) == 0) then begin
                        let output : string ref = ref ((self#drop ())) in ();
                        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#jSPTAGEXTRAOUTPUT)) then begin
                            ignore (((self#pageContext)#getOut ())#print ((!output ^ "<br />")))
                        end;
                        raise (Java_return (Obj.repr (sKIP_BODY)))
                    end else if (((self#getCommand ())#compareTo ((Obj.magic commonStrings)#cREATE)) == 0) then begin
                        let output : string ref = ref ((self#create ())) in ();
                        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#jSPTAGEXTRAOUTPUT)) then begin
                            ignore (((self#pageContext)#getOut ())#print ((!output ^ "<br />")))
                        end;
                        raise (Java_return (Obj.repr (sKIP_BODY)))
                    end else if (((self#getCommand ())#compareTo ((Obj.magic commonStrings)#iNSERT)) == 0) then begin
                        let output : string ref = ref ((self#insert ())) in ();
                        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#jSPTAGEXTRAOUTPUT)) then begin
                            ignore (((self#pageContext)#getOut ())#print ((!output ^ "<br />")))
                        end
                    end else if (((self#getCommand ())#compareTo ((Obj.magic commonStrings)#dELETE)) == 0) then begin
                        let output : string ref = ref ((self#delete ())) in ();
                        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#jSPTAGEXTRAOUTPUT)) then begin
                            ignore (((self#pageContext)#getOut ())#print ((!output ^ "<br />")))
                        end
                    end else if (((self#getCommand ())#compareTo ((Obj.magic commonStrings)#uPDATE)) == 0) then begin
                        let output : string ref = ref ((self#update ())) in ();
                        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#jSPTAGEXTRAOUTPUT)) then begin
                            ignore (((self#pageContext)#getOut ())#print ((!output ^ "<br />")))
                        end
                    end
                end
            end;
            eVAL_BODY_INCLUDE
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            ignore (AbResponseHandler.sendJspTagLicensingRedirect ((self#pageContext), e));
            sKIP_BODY
        end)
        end
        with Java_return value -> Obj.obj value [@@warning "-7"]

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        ();
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#jSPTAG)) then begin
            ignore ((Obj.magic logUtil)#putF ((self#commonStrings)#sTART, (Obj.magic self), (self#commonStrings)#cONSTRUCTOR))
        end
      end
    method jvmBinaryClassName () = "admin.tags.TableTag"
  end [@@warning "-20"]
let () = java_register_constructor "TableTag" (fun arguments -> Obj.repr (new tableTag (Obj.obj arguments)))


