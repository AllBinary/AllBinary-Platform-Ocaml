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
(* package views.business.context.modules.storefront.customizer *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.util.BasicArrayList *)
(* import org.allbinary.data.tables.transform.info.TransformInfoEntity *)
(* import org.allbinary.data.tables.transform.info.TransformInfoEntityBuilder *)
(* import org.allbinary.data.tree.dom.DomNodeInterface *)
(* import org.allbinary.data.tree.dom.document.DomDocumentHelper *)
(* import org.allbinary.data.tree.dom.document.XmlDocumentHelper *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.string.StringMaker *)
(* import org.allbinary.logic.visual.transform.info.TransformInfo *)
(* import org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface *)
(* import org.allbinary.logic.visual.transform.info.TransformInfoInterface *)
(* import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigInterface *)
(* import org.w3c.dom.Document *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "CustomizerUtil.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "CustomizerUtil.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class customizerUtil () =
  object (self)
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    
    

    method getTransformInfoInterfaceToCustomize : 'any1 'any2 'return. 'any1 * 'any2 -> 'return = fun (customizerTransformInfoInterface, transformInfoInterface) ->
        let customizerTransformInfoInterface = Obj.repr customizerTransformInfoInterface in
        let transformInfoInterface = Obj.repr transformInfoInterface in
        begin
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
            ignore ((Obj.magic logUtil)#putF (("View Name: " ^ ((Obj.magic customizerTransformInfoInterface)#getName ())), (Obj.magic self), "getTransformInfoInterfaceToCustomize()"))
        end;
        let transformInfoEntityInterface : TransformInfoEntity.transformInfoEntity ref = ref (((TransformInfoEntityBuilder.getInstance ()) :> TransformInfoEntity.transformInfoEntity)) in ();
        let viewName : string ref = ref (((Obj.magic transformInfoInterface)#getName ())) in ();
        let httpTransformInfoInterface : TransformInfoHttpInterface.transformInfoHttpInterface ref = ref (((Obj.magic (Obj.magic customizerTransformInfoInterface)) :> TransformInfoHttpInterface.transformInfoHttpInterface)) in ();
        let customizedTransformInfoInterface : TransformInfoInterface.transformInfoInterface ref = ref ((((!transformInfoEntityInterface)#get (!viewName, ((!httpTransformInfoInterface)#getPropertiesHashMap ()), ((!httpTransformInfoInterface)#getPageContext ()))) :> TransformInfoInterface.transformInfoInterface)) in ();
        (Obj.magic (!customizedTransformInfoInterface))
        end [@@warning "-20"]
    

    method getTransformInfoObjectConfigComponentNodesToCustomize : 'any1 'any2 'return. 'any1 * 'any2 -> 'return = fun (customizerTransformInfoInterface, transformInfoInterface) ->
        let customizerTransformInfoInterface = Obj.repr customizerTransformInfoInterface in
        let transformInfoInterface = Obj.repr transformInfoInterface in
        begin
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
            ignore ((Obj.magic logUtil)#putF (("View Name: " ^ ((Obj.magic customizerTransformInfoInterface)#getName ())), (Obj.magic self), "getTransformInfoObjectConfigComponentNodesToCustomize()"))
        end;
        let transformInfoEntityInterface : TransformInfoEntity.transformInfoEntity ref = ref (((TransformInfoEntityBuilder.getInstance ()) :> TransformInfoEntity.transformInfoEntity)) in ();
        let viewName : string ref = ref (((Obj.magic transformInfoInterface)#getName ())) in ();
        let httpTransformInfoInterface : TransformInfoHttpInterface.transformInfoHttpInterface ref = ref (((Obj.magic (Obj.magic customizerTransformInfoInterface)) :> TransformInfoHttpInterface.transformInfoHttpInterface)) in ();
        let customizedTransformInfoInterface : TransformInfoInterface.transformInfoInterface ref = ref ((((!transformInfoEntityInterface)#get (!viewName, ((!httpTransformInfoInterface)#getPropertiesHashMap ()), ((!httpTransformInfoInterface)#getPageContext ()))) :> TransformInfoInterface.transformInfoInterface)) in ();
        (Obj.magic ((self#getTransformInfoObjectConfigComponentNodes (!customizedTransformInfoInterface))))
        end [@@warning "-20"]
    

    method getTransformInfoObjectConfigComponentNodes : 'any1 'return. 'any1 -> 'return = fun (transformInfoInterface) ->
        let transformInfoInterface = Obj.repr transformInfoInterface in
        begin
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
            ignore ((Obj.magic logUtil)#putF (("View Name: " ^ ((Obj.magic transformInfoInterface)#getName ())), (Obj.magic self), "getTransformInfoObjectConfigComponentNodes()"))
        end;
        let transformInfoObjectConfigInterface : TransformInfoObjectConfigInterface.transformInfoObjectConfigInterface ref = ref ((((Obj.magic transformInfoInterface)#getObjectConfigInterface ()) :> TransformInfoObjectConfigInterface.transformInfoObjectConfigInterface)) in ();
        (Obj.magic (((!transformInfoObjectConfigInterface)#getTransforms ())))
        end [@@warning "-20"]
    

    method getTransformInfoObjectConfigGroupComponentNodes : 'any1 'return. 'any1 -> 'return = fun (transformInfoInterface) ->
        let transformInfoInterface = Obj.repr transformInfoInterface in
        begin
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
            ignore ((Obj.magic logUtil)#putF (("View Name: " ^ ((Obj.magic transformInfoInterface)#getName ())), (Obj.magic self), "getTransformInfoObjectConfigComponentNodes()"))
        end;
        let transformInfoObjectConfigInterface : TransformInfoObjectConfigInterface.transformInfoObjectConfigInterface ref = ref ((((Obj.magic transformInfoInterface)#getObjectConfigInterface ()) :> TransformInfoObjectConfigInterface.transformInfoObjectConfigInterface)) in ();
        (Obj.magic (((!transformInfoObjectConfigInterface)#getGroupTransforms ())))
        end [@@warning "-20"]
    

    method insert : 'any1 'any2. 'any1 * 'any2 -> unit = fun (transformInfoInterface, domNodeInterface) ->
        let transformInfoInterface = Obj.repr transformInfoInterface in
        let domNodeInterface = Obj.repr domNodeInterface in
        begin
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
            ignore ((Obj.magic logUtil)#putF (("View Name: " ^ ((Obj.magic transformInfoInterface)#getName ())), (Obj.magic self), "insert()"))
        end;
        let transformInfoEntityInterface : TransformInfoEntity.transformInfoEntity ref = ref (((TransformInfoEntityBuilder.getInstance ()) :> TransformInfoEntity.transformInfoEntity)) in ();
        let allViewsToBeModified : BasicArrayList.basicArrayList ref = ref (((self#getTransformInfoObjectConfigGroupComponentNodes ((Obj.magic transformInfoInterface))) :> BasicArrayList.basicArrayList)) in ();
        let document : Obj.t ref = ref ((Obj.repr (DomDocumentHelper.create_j0 ()))) in ();
        ignore ((Obj.magic (!document))#appendChild (((Obj.magic domNodeInterface)#toXmlNode ((Obj.magic !document)))));
        let documentString : string ref = ref ((XmlDocumentHelper.toString ((Obj.magic !document)))) in ();
        let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
            ignore ((!stringBuffer)#append ("Total Views For Modification: "));
            ignore ((!stringBuffer)#appendint (((!allViewsToBeModified)#size ())));
            ignore ((!stringBuffer)#append (" New Xml/Data: "));
            ignore ((!stringBuffer)#append (!documentString));
            ignore ((Obj.magic logUtil)#putF ((java_string_of (Obj.repr (!stringBuffer))), (Obj.magic self), "insert()"))
        end;
        ignore ((Obj.magic transformInfoInterface)#setData (!documentString));
        let size : int ref = ref (((!allViewsToBeModified)#size ())) in ();
        for index = 0 to !size - 1 do
            let transformInfo : TransformInfo.transformInfo ref = ref (((Obj.magic ((!allViewsToBeModified)#get (index))) :> TransformInfo.transformInfo)) in ();
            let viewNameOfViewToBeModified : string ref = ref (((!transformInfo)#getName ())) in ();
            if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
                ignore ((!stringBuffer)#delete (0, ((!stringBuffer)#length ())));
                ignore ((!stringBuffer)#append (((Obj.magic transformInfoInterface)#getName ())));
                ignore ((!stringBuffer)#append (" is modifying view: "));
                ignore ((!stringBuffer)#append (!viewNameOfViewToBeModified));
                ignore ((Obj.magic logUtil)#putF ((java_string_of (Obj.repr (!stringBuffer))), (Obj.magic self), "insert()"))
            end;
            let httpTransformInfoInterface : TransformInfoHttpInterface.transformInfoHttpInterface ref = ref (((Obj.magic (Obj.magic transformInfoInterface)) :> TransformInfoHttpInterface.transformInfoHttpInterface)) in ();
            let specifiedTransformInfoInterface : TransformInfoInterface.transformInfoInterface ref = ref ((((!transformInfoEntityInterface)#get (!viewNameOfViewToBeModified, ((!httpTransformInfoInterface)#getPropertiesHashMap ()), ((!httpTransformInfoInterface)#getPageContext ()))) :> TransformInfoInterface.transformInfoInterface)) in ();
            if ((Obj.repr (!specifiedTransformInfoInterface)) == (Obj.repr ((Obj.magic 0)))) then begin
                if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
                    ignore ((!stringBuffer)#delete (0, ((!stringBuffer)#length ())));
                    ignore ((!stringBuffer)#append (((Obj.magic transformInfoInterface)#getName ())));
                    ignore ((!stringBuffer)#append (" is unable to add data to view: "));
                    ignore ((!stringBuffer)#append (!viewNameOfViewToBeModified));
                    ignore ((!stringBuffer)#append (" since it does not exist"));
                    ignore ((Obj.magic logUtil)#putF ((java_string_of (Obj.repr (!stringBuffer))), (Obj.magic self), "insert()"))
                end
            end else begin
                if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
                    ignore ((Obj.magic logUtil)#putF (((((Obj.magic transformInfoInterface)#getName ()) ^ " is adding data to view: ") ^ !viewNameOfViewToBeModified), (Obj.magic self), "insert()"))
                end;
                if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
                    ignore ((!stringBuffer)#delete (0, ((!stringBuffer)#length ())));
                    ignore ((!stringBuffer)#append (!viewNameOfViewToBeModified));
                    ignore ((!stringBuffer)#append (" is changing data in "));
                    ignore ((!stringBuffer)#append ((java_string_of (Obj.repr ((!specifiedTransformInfoInterface)#getDataFilePath ())))));
                    ignore ((!stringBuffer)#append (" to the following data:\n"));
                    ignore ((!stringBuffer)#append (!documentString));
                    ignore ((Obj.magic logUtil)#putF ((java_string_of (Obj.repr (!stringBuffer))), (Obj.magic self), "insert()"))
                end;
                (self#write (!specifiedTransformInfoInterface, !documentString))
            end
        done
        end [@@warning "-20"]
    

    method write : 'any1. 'any1 * string -> unit = fun (specifiedTransformInfoInterface, (documentString : string)) ->
        let specifiedTransformInfoInterface = Obj.repr specifiedTransformInfoInterface in
        begin
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
            ignore ((Obj.magic logUtil)#putF (("View Name: " ^ ((Obj.magic specifiedTransformInfoInterface)#getName ())), (Obj.magic self), "write()"))
        end;
        let transformInfoEntityInterface : TransformInfoEntity.transformInfoEntity ref = ref (((TransformInfoEntityBuilder.getInstance ()) :> TransformInfoEntity.transformInfoEntity)) in ();
        ignore ((Obj.magic specifiedTransformInfoInterface)#setData (documentString));
        ignore ((!transformInfoEntityInterface)#update (((Obj.magic specifiedTransformInfoInterface)#toHashMap ())))
        end [@@warning "-20"]
    

    method getViewDataForComponentsInObjectConfig : 'any1 'return. 'any1 -> 'return = fun (transformInfoInterface) ->
        let transformInfoInterface = Obj.repr transformInfoInterface in
        try
        begin
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
            ignore ((Obj.magic logUtil)#putF (("View Name: " ^ ((Obj.magic transformInfoInterface)#getName ())), (Obj.magic self), "getViewDataForComponentsInObjectConfig()"))
        end;
        let transformInfoObjectConfigInterface : TransformInfoObjectConfigInterface.transformInfoObjectConfigInterface ref = ref ((((Obj.magic transformInfoInterface)#getObjectConfigInterface ()) :> TransformInfoObjectConfigInterface.transformInfoObjectConfigInterface)) in ();
        let allViewsToBeModified : BasicArrayList.basicArrayList ref = ref ((((!transformInfoObjectConfigInterface)#getGroupTransforms ()) :> BasicArrayList.basicArrayList)) in ();
        let transformInfoEntityInterface : TransformInfoEntity.transformInfoEntity ref = ref (((TransformInfoEntityBuilder.getInstance ()) :> TransformInfoEntity.transformInfoEntity)) in ();
        let size : int ref = ref (((!allViewsToBeModified)#size ())) in ();
        for index = 0 to !size - 1 do
            let nextTransformInfoInterface : TransformInfo.transformInfo ref = ref (((Obj.magic ((!allViewsToBeModified)#get (index))) :> TransformInfo.transformInfo)) in ();
            let viewNameOfViewToBeModified : string ref = ref (((!nextTransformInfoInterface)#getName ())) in ();
            let httpTransformInfoInterface : TransformInfoHttpInterface.transformInfoHttpInterface ref = ref (((Obj.magic (Obj.magic transformInfoInterface)) :> TransformInfoHttpInterface.transformInfoHttpInterface)) in ();
            let specifiedTransformInfoInterface : TransformInfoInterface.transformInfoInterface ref = ref ((((!transformInfoEntityInterface)#get (!viewNameOfViewToBeModified, ((!httpTransformInfoInterface)#getPropertiesHashMap ()), ((!httpTransformInfoInterface)#getPageContext ()))) :> TransformInfoInterface.transformInfoInterface)) in ();
            raise (Java_return (Obj.repr (((!specifiedTransformInfoInterface)#getDataDocument ()))))
        done;
        raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr ("No Components Specified in ObjectConfig")))
        end
        with Java_return value -> Obj.obj value [@@warning "-20"]

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        ();
        ()
      end
    method jvmBinaryClassName () = "views.business.context.modules.storefront.customizer.CustomizerUtil"
  end [@@warning "-20"]
let () = java_register_constructor "CustomizerUtil" (fun arguments -> Obj.repr (new customizerUtil (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "CustomizerUtil.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new customizerUtil ())))


