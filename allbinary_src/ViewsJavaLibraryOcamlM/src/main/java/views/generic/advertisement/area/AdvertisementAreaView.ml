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
(* package views.generic.advertisement.area *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.business.advertisement.area.AdvertisementAreaData *)
(* import org.allbinary.business.advertisement.area.AdvertisementAreaInterface *)
(* import org.allbinary.data.tables.advertisement.areas.AdvertisementAreasEntityFactory *)
(* import org.allbinary.data.tables.advertisement.areas.AdvertisementAreasEntityInterface *)
(* import org.allbinary.data.tree.dom.DomNodeInterface *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.visual.transform.info.TransformInfoInterface *)
(* import org.w3c.dom.Document *)
(* import org.w3c.dom.Node *)
(* import views.business.context.modules.storefront.HttpStoreComponentView *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

class advertisementAreaView ((transformInfoInterface_arg : TransformInfoInterface.transformInfoInterface)) =
  object (self)
    inherit HttpStoreComponentView.httpStoreComponentView (transformInfoInterface_arg) as super
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable advertisementAreaName : string = ""
    method advertisementAreaName = advertisementAreaName
    method set_advertisementAreaName value' = advertisementAreaName <- value'
    
    

    method toXmlNode : 'any1 'return. 'any1 -> 'return = fun (_document) ->
        begin
        (try
            let advertisementAreasEntityInterface : AdvertisementAreasEntityInterface.advertisementAreasEntityInterface ref = ref (((AdvertisementAreasEntityFactory.getInstance ()) :> AdvertisementAreasEntityInterface.advertisementAreasEntityInterface)) in ();
            let advertisementAreaInterface : AdvertisementAreaInterface.advertisementAreaInterface ref = ref ((((!advertisementAreasEntityInterface)#get_j2 (((self#getTransformInfoInterface ())#getStoreName ()), advertisementAreaName)) :> AdvertisementAreaInterface.advertisementAreaInterface)) in ();
            (Obj.magic ((Obj.magic 0)))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#xSLLOGGINGERROR)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#fAILURE, (Obj.magic self), "toXmlNode", e))
            end;
            raise e
        end)
        end [@@warning "-7-20"]
    

    method addDomNodeInterfaces () : unit =
        begin
        ignore (self#addDomNodeInterface ((Obj.magic (Obj.magic self))))
        end [@@warning "-7"]
    

    method view () : string =
        begin
        (try
            (self#addDomNodeInterfaces ());
            (super#view ())
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#tAGHELPERERROR)) then begin
                ignore ((Obj.magic logUtil)#put ((self#commonStrings)#eXCEPTION, (Obj.magic self), "view()", e))
            end;
            raise e
        end)
        end [@@warning "-7"]

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        ();
        (* super(...) is the inherit clause *) ();
        advertisementAreaName <- (Obj.magic ((self#getPropertiesHashMap ())#get ((AdvertisementAreaData.getInstance ())#nAME)))
      end
    method jvmBinaryClassName () = "views.generic.advertisement.area.AdvertisementAreaView"
  end [@@warning "-20"]
let () = java_register_constructor "AdvertisementAreaView" (fun arguments -> Obj.repr (new advertisementAreaView (Obj.obj arguments)))


