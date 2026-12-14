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
(* package org.allbinary.logic.visual.transform.info *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.util.HashMap *)
(* import javax.servlet.jsp.PageContext *)
(* import org.allbinary.logic.communication.http.request.session.WeblisketSession *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.string.CommonStrings *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

class transformInfoHttpComposite ((transformInfoInterface_arg : TransformInfoInterface.transformInfoInterface)) =
  object (self)
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable commonStrings : CommonStrings.commonStrings = (Obj.magic 0)
    method commonStrings = commonStrings
    method set_commonStrings value' = commonStrings <- value'
    val mutable transformInfoInterface : TransformInfoHttpInterface.transformInfoHttpInterface = (Obj.magic 0)
    method transformInfoInterface = transformInfoInterface
    method set_transformInfoInterface value' = transformInfoInterface <- value'
    
    

    method getTransformInfoInterface : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic (transformInfoInterface))
        end
    

    method getWeblisketSession : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((WeblisketSession.new_weblisketSession_2_HashMap_PageContext ((self#getPropertiesHashMap ()), (self#getPageContext ())))))
        end
    

    method getPageContext : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((transformInfoInterface#getPageContext ())))
        end
    

    method getPropertiesHashMap () : java_hash_map =
        begin
        ((transformInfoInterface#getPropertiesHashMap ()) :> java_hash_map)
        end

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        commonStrings <- ((CommonStrings.getInstance ()) :> CommonStrings.commonStrings);
        ();
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
            ignore ((Obj.magic logUtil)#putF (("View Name: " ^ ((Obj.magic transformInfoInterface_arg)#getName ())), (Obj.magic self), commonStrings#cONSTRUCTOR))
        end;
        transformInfoInterface <- (Obj.magic transformInfoInterface_arg)
      end
    method jvmBinaryClassName () = "org.allbinary.logic.visual.transform.info.TransformInfoHttpComposite"
  end [@@warning "-20"]
let () = java_register_constructor "TransformInfoHttpComposite" (fun arguments -> Obj.repr (new transformInfoHttpComposite (Obj.obj arguments)))


