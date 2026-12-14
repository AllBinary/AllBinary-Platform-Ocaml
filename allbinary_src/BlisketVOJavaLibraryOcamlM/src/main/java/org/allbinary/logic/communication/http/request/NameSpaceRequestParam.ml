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
(* package org.allbinary.logic.communication.http.request *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.util.HashMap *)
(* import org.allbinary.logic.StdUtil *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.string.StringUtil *)
(* import org.allbinary.logic.string.tokens.Tokenizer *)
(* import org.allbinary.logic.visual.dhtml.html.name.HtmlNameMathData *)
(* import org.allbinary.util.BasicArrayList *)
(* import org.allbinary.util.BasicArrayListD *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

class nameSpaceRequestParam ((nameSpace : string), (value_arg : string)) =
  object (self)
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable nameSpaceVector : BasicArrayList.basicArrayList = (Obj.magic 0)
    method nameSpaceVector = nameSpaceVector
    method set_nameSpaceVector value' = nameSpaceVector <- value'
    val mutable nameSpacePropertiesHashMap : java_hash_map = (Obj.magic 0)
    method nameSpacePropertiesHashMap = nameSpacePropertiesHashMap
    method set_nameSpacePropertiesHashMap value' = nameSpacePropertiesHashMap <- value'
    val mutable value : string = ""
    method value = value
    method set_value value' = value <- value'
    
    

    method getPackages : 'return. unit -> 'return = fun () ->
        begin
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#hTTPREQUEST)) then begin
            ignore ((Obj.magic logUtil)#putF (("NameSpace: " ^ (java_string_of (Obj.repr nameSpaceVector))), (Obj.magic self), "getPackages()"))
        end;
        (Obj.magic (nameSpaceVector))
        end
    

    method getPackageProperties ((packageIndex : int)) : java_hash_map =
        begin
        let packagePropertiesHashMap : java_hash_map ref = ref (((Obj.magic (nameSpacePropertiesHashMap#get ((string_of_int (packageIndex))))) :> java_hash_map)) in ();
        if ((Obj.repr (!packagePropertiesHashMap)) == (Obj.repr ((Obj.magic 0)))) then begin
            packagePropertiesHashMap := ((Obj.magic (Allbinary_java_null.java_non_null "StdUtil.getInstance" (java_call_static "StdUtil.getInstance" (Obj.repr ()))))#createHashMap ())
        end;
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#hTTPREQUEST)) then begin
            ignore ((Obj.magic logUtil)#putF (("Package Properties: " ^ (java_string_of (Obj.repr (!packagePropertiesHashMap)))), (Obj.magic self), "getPackagesProperties()"))
        end;
        (!packagePropertiesHashMap :> java_hash_map)
        end
    

    method getValue () : string =
        begin
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#hTTPREQUEST)) then begin
            ignore ((Obj.magic logUtil)#putF (("\nValue: " ^ value), (Obj.magic self), "getValue()"))
        end;
        value
        end
    

    method generatePackagePropertiesHashMap ((properties : string)) : java_hash_map =
        begin
        let propertiesTokenizer : Tokenizer.tokenizer ref = ref (((new Tokenizer.tokenizer ((NameSpaceRequestParamData.get_pROPERTIESSEPARATOR ()))) :> Tokenizer.tokenizer)) in ();
        let packagePropertiesHashMap : java_hash_map ref = ref ((((Obj.magic (Allbinary_java_null.java_non_null "StdUtil.getInstance" (java_call_static "StdUtil.getInstance" (Obj.repr ()))))#createHashMap ()) :> java_hash_map)) in ();
        let propertyVector : BasicArrayList.basicArrayList ref = ref ((((!propertiesTokenizer)#getTokensFromString (properties, (new BasicArrayListD.basicArrayListD ()))) :> BasicArrayList.basicArrayList)) in ();
        let list : BasicArrayList.basicArrayList ref = ref (((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList)) in ();
        let propertyTokenizer : Tokenizer.tokenizer ref = ref (((new Tokenizer.tokenizer ((HtmlNameMathData.getInstance ())#eQUALS)) :> Tokenizer.tokenizer)) in ();
        let index : int ref = ref (0) in ();
        let size : int ref = ref (((!propertyVector)#size ())) in ();
        while (!index < !size) do
            let property : string ref = ref ((Obj.magic ((!propertyVector)#get (!index)))) in ();
            ignore ((!list)#clear ());
            let propertyNameValueVector : BasicArrayList.basicArrayList ref = ref ((((!propertyTokenizer)#getTokensFromString (!property, !list)) :> BasicArrayList.basicArrayList)) in ();
            let index2 : int ref = ref (0) in ();
            while (!index2 < ((!propertyNameValueVector)#size ())) do
                let propertyName : string ref = ref ((Obj.magic ((!propertyNameValueVector)#get ((let value = !index2 in index2 := !index2 + 1; value))))) in ();
                if (((!propertyNameValueVector)#size ()) > 1) then begin
                    let propertyValue : string ref = ref ((Obj.magic ((!propertyNameValueVector)#get ((let value = !index2 in index2 := !index2 + 1; value))))) in ();
                    if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#hTTPREQUEST)) then begin
                        ignore ((Obj.magic logUtil)#putF (((("\nProperty Name: " ^ !propertyName) ^ "\nProperty Value: ") ^ !propertyValue), (Obj.magic self), "generatePackagePropertiesHashMap()"))
                    end;
                    ignore ((!packagePropertiesHashMap)#put (!propertyName, !propertyValue))
                end else begin
                    ignore ((!packagePropertiesHashMap)#put (!propertyName, (StringUtil.getInstance ())#eMPTY_STRING))
                end
            done
        done;
        (!packagePropertiesHashMap :> java_hash_map)
        end

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        ();
        nameSpaceVector <- ((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList);
        nameSpacePropertiesHashMap <- ((Obj.magic (Allbinary_java_null.java_non_null "StdUtil.getInstance" (java_call_static "StdUtil.getInstance" (Obj.repr ()))))#createHashMap ());
        value <- value_arg;
        let beginIndex : int ref = ref ((java_string_index_of nameSpace (Obj.repr ((NameSpaceRequestParamData.get_nAME ()))))) in ();
        if (!beginIndex < 0) then begin
            raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr ("Not a NameSpaceRequest")))
        end;
        let packages : string ref = ref ((String.sub nameSpace (((!beginIndex + (String.length (NameSpaceRequestParamData.get_nAME ()))) + (String.length (NameSpaceRequestParamData.get_sEP ())))) (String.length nameSpace - (((!beginIndex + (String.length (NameSpaceRequestParamData.get_nAME ()))) + (String.length (NameSpaceRequestParamData.get_sEP ()))))))) in ();
        let sepTokenizer : Tokenizer.tokenizer ref = ref (((new Tokenizer.tokenizer ((NameSpaceRequestParamData.get_sEP ()))) :> Tokenizer.tokenizer)) in ();
        let nameSpaceWithPropertiesVector : BasicArrayList.basicArrayList ref = ref ((((!sepTokenizer)#getTokensFromString (!packages, (new BasicArrayListD.basicArrayListD ()))) :> BasicArrayList.basicArrayList)) in ();
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#hTTPREQUEST)) then begin
            ignore ((Obj.magic logUtil)#putF (("\nSep Tokens: " ^ (java_string_of (Obj.repr (!nameSpaceWithPropertiesVector)))), (Obj.magic self), "NameSpaceRequestParam()"))
        end;
        let nameSpaceAndPropertiesTokenizer : Tokenizer.tokenizer ref = ref (((new Tokenizer.tokenizer ((NameSpaceRequestParamData.get_pROPERTIES ()))) :> Tokenizer.tokenizer)) in ();
        let packageIndex : int ref = ref (0) in ();
        let list : BasicArrayList.basicArrayList ref = ref (((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList)) in ();
        let index : int ref = ref (0) in ();
        let size : int ref = ref (((!nameSpaceWithPropertiesVector)#size ())) in ();
        while (!index < !size) do
            let nameSpaceWithProperties : string ref = ref ((Obj.magic ((!nameSpaceWithPropertiesVector)#get ((let value = !index in index := !index + 1; value))))) in ();
            ignore ((!list)#clear ());
            let nameSpaceAndPropertiesVector : BasicArrayList.basicArrayList ref = ref ((((!nameSpaceAndPropertiesTokenizer)#getTokensFromString (!nameSpaceWithProperties, !list)) :> BasicArrayList.basicArrayList)) in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#hTTPREQUEST)) then begin
                ignore ((Obj.magic logUtil)#putF (("\nPackageName and PackageName Properties Tokens: " ^ (java_string_of (Obj.repr (!nameSpaceAndPropertiesVector)))), (Obj.magic self), "NameSpaceRequestParam()"))
            end;
            if (((!nameSpaceAndPropertiesVector)#size ()) > 0) then begin
                let packageName : string ref = ref ((Obj.magic ((!nameSpaceAndPropertiesVector)#get (0)))) in ();
                if ((Obj.repr (!packageName)) == (Obj.repr ((Obj.magic 0)))) then begin
                    raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr ("Package Name Is Null")))
                end;
                ignore (nameSpaceVector#add (!packageName));
                if (((!nameSpaceAndPropertiesVector)#size ()) > 1) then begin
                    let properties : string ref = ref ((Obj.magic ((!nameSpaceAndPropertiesVector)#get (1)))) in ();
                    let packagePropertiesHashMap : java_hash_map ref = ref (((self#generatePackagePropertiesHashMap (!properties)) :> java_hash_map)) in ();
                    ignore (nameSpacePropertiesHashMap#put ((string_of_int (!packageIndex)), !packagePropertiesHashMap))
                end;
                packageIndex := !packageIndex + 1
            end
        done;
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#hTTPREQUEST)) then begin
            ignore ((Obj.magic logUtil)#putF (("NameSpace: " ^ (java_string_of (Obj.repr nameSpaceVector))), (Obj.magic self), "NameSpaceRequestParam()"))
        end
      end
    method jvmBinaryClassName () = "org.allbinary.logic.communication.http.request.NameSpaceRequestParam"
  end [@@warning "-20"]
let () = java_register_constructor "NameSpaceRequestParam" (fun arguments -> Obj.repr (new nameSpaceRequestParam (Obj.obj arguments)))


