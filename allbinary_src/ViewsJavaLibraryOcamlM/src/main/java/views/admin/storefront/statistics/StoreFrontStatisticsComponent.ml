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
(* package views.admin.storefront.statistics *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.business.context.modules.storefront.StoreFrontFactory *)
(* import org.allbinary.business.context.modules.storefront.StoreFrontInterface *)
(* import org.allbinary.business.context.modules.storefront.statistics.RealTimeStoreFrontStatistics *)
(* import org.allbinary.business.context.modules.storefront.statistics.RealTimeStoreFrontStatisticsView *)
(* import org.allbinary.data.tree.dom.DomNodeInterface *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.visual.transform.info.TransformInfoInterface *)
(* import views.business.context.modules.storefront.HttpStoreComponentView *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

class storeFrontStatisticsComponent ((transformInfoInterface_arg : TransformInfoInterface.transformInfoInterface)) =
  object (self)
    inherit HttpStoreComponentView.httpStoreComponentView (transformInfoInterface_arg) as super
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable newStoreFrontInterface : StoreFrontInterface.storeFrontInterface = (Obj.magic 0)
    method newStoreFrontInterface = newStoreFrontInterface
    method set_newStoreFrontInterface value' = newStoreFrontInterface <- value'
    val mutable domNodeInterface : DomNodeInterface.domNodeInterface = (Obj.magic 0)
    method domNodeInterface = domNodeInterface
    method set_domNodeInterface value' = domNodeInterface <- value'
    
    

    method addDomNodeInterfaces () : unit =
        begin
        ignore (self#addDomNodeInterface ((Obj.magic domNodeInterface)))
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
        newStoreFrontInterface <- (Obj.magic (StoreFrontFactory.getInstance (((Obj.magic transformInfoInterface_arg)#getStoreName ()))));
        domNodeInterface <- ((new RealTimeStoreFrontStatisticsView.realTimeStoreFrontStatisticsView (((new RealTimeStoreFrontStatistics.realTimeStoreFrontStatistics (newStoreFrontInterface)) : RealTimeStoreFrontStatistics.realTimeStoreFrontStatistics :> StoreFrontStatisticsInterface.storeFrontStatisticsInterface), ((self#getWeblisketSession ())#getRole ()))) :> DomNodeInterface.domNodeInterface)
      end
    method jvmBinaryClassName () = "views.admin.storefront.statistics.StoreFrontStatisticsComponent"
  end [@@warning "-20"]
let () = java_register_constructor "StoreFrontStatisticsComponent" (fun arguments -> Obj.repr (new storeFrontStatisticsComponent (Obj.obj arguments)))


