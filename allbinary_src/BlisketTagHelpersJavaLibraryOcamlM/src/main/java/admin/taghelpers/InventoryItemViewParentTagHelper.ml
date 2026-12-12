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
(* package admin.taghelpers *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.logic.communication.http.request.RequestMapInterface *)
(* import org.allbinary.logic.string.StringMaker *)
(* import org.allbinary.logic.visual.transform.TransformInterface *)
(* import taghelpers.ValidationViewHelper *)
(* import tags.HelperTag *)
(* import views.admin.inventory.InventoryItemView *)
(* import views.admin.inventory.download.DownloadableInventoryItemView *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "InventoryItemViewParentTagHelper.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "InventoryItemViewParentTagHelper.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class inventoryItemViewParentTagHelper () =
  object (self)
    

    method getInventoryItemView : 'any1 'return. 'any1 -> 'return = fun (inventoryTag) ->
        let inventoryTag = Obj.repr inventoryTag in
        try
        begin
        if ((Obj.repr ((Obj.magic inventoryTag))) != (Obj.repr ((Obj.magic 0)))) then begin
            (self#checkForValidationViewHelper (((Obj.magic inventoryTag)#getHelper ())));
            let validationViewHelper : Obj.t ref = ref ((Obj.repr (Obj.magic ((Obj.magic inventoryTag)#getHelper ())))) in ();
            let viewObject : TransformInterface.transformInterface ref = ref ((((Obj.magic (!validationViewHelper))#getViewObject ()) :> TransformInterface.transformInterface)) in ();
            if (((!viewObject)#getTypeId ()) <> (InventoryItemView.get_tYPE_ID ())) then begin
                let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
                ignore ((!stringBuffer)#append ("Must have "));
                ignore ((!stringBuffer)#append ("InventoryItemView and not: "));
                ignore ((!stringBuffer)#append ((java_get_class (Obj.repr ((Obj.magic inventoryTag)#getHelper ())))));
                raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr ((java_string_of (Obj.repr (!stringBuffer))))))
            end;
            raise (Java_return (Obj.repr ((Obj.magic !viewObject))))
        end else begin
            raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr ("Must have parent tag.")))
        end
        end
        with Java_return value -> Obj.obj value [@@warning "-20"]
    

    method getDownloadableInventoryItemView : 'any1 'return. 'any1 -> 'return = fun (inventoryTag) ->
        let inventoryTag = Obj.repr inventoryTag in
        try
        begin
        if ((Obj.repr ((Obj.magic inventoryTag))) != (Obj.repr ((Obj.magic 0)))) then begin
            (self#checkForValidationViewHelper (((Obj.magic inventoryTag)#getHelper ())));
            let validationViewHelper : Obj.t ref = ref ((Obj.repr (Obj.magic ((Obj.magic inventoryTag)#getHelper ())))) in ();
            let viewObject : TransformInterface.transformInterface ref = ref ((((Obj.magic (!validationViewHelper))#getViewObject ()) :> TransformInterface.transformInterface)) in ();
            if (((!viewObject)#getTypeId ()) <> (DownloadableInventoryItemView.get_tYPE_ID ())) then begin
                let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
                ignore ((!stringBuffer)#append ("Must have "));
                ignore ((!stringBuffer)#append ("DownloadableInventoryItemView and not: "));
                ignore ((!stringBuffer)#append ((java_get_class (Obj.repr ((Obj.magic inventoryTag)#getHelper ())))));
                raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr ((java_string_of (Obj.repr (!stringBuffer))))))
            end;
            raise (Java_return (Obj.repr ((Obj.magic !viewObject))))
        end else begin
            raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr ("Must have parent tag.")))
        end
        end
        with Java_return value -> Obj.obj value [@@warning "-20"]
    

    method getRequestMapInterface : 'any1 'return. 'any1 -> 'return = fun (inventoryTag) ->
        let inventoryTag = Obj.repr inventoryTag in
        try
        begin
        if ((Obj.repr ((Obj.magic inventoryTag))) != (Obj.repr ((Obj.magic 0)))) then begin
            (self#checkForValidationViewHelper (((Obj.magic inventoryTag)#getHelper ())));
            let validationViewHelper : Obj.t ref = ref ((Obj.repr (Obj.magic ((Obj.magic inventoryTag)#getHelper ())))) in ();
            let viewObject : TransformInterface.transformInterface ref = ref ((((Obj.magic (!validationViewHelper))#getViewObject ()) :> TransformInterface.transformInterface)) in ();
            if ((((!viewObject)#getTypeId ()) <> (InventoryItemView.get_tYPE_ID ())) && (((!viewObject)#getTypeId ()) <> (DownloadableInventoryItemView.get_tYPE_ID ()))) then begin
                let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
                ignore ((!stringBuffer)#append ("Must have "));
                ignore ((!stringBuffer)#append ("specific TYPE_ID and not: "));
                ignore ((!stringBuffer)#append ((java_get_class (Obj.repr ((Obj.magic inventoryTag)#getHelper ())))));
                raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr ((java_string_of (Obj.repr (!stringBuffer))))))
            end;
            raise (Java_return (Obj.repr ((Obj.magic !viewObject))))
        end else begin
            raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr ("Must have parent tag.")))
        end
        end
        with Java_return value -> Obj.obj value [@@warning "-20"]
    

    method checkForValidationViewHelper : 'any1. 'any1 -> unit = fun (helperObject) ->
        let helperObject = Obj.repr helperObject in
        begin
        if (not ((java_instanceof (Obj.repr helperObject) "ValidationViewHelper"))) then begin
            let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
            ignore ((!stringBuffer)#append ("Must have "));
            ignore ((!stringBuffer)#append ("ValidationViewHelper"));
            ignore ((!stringBuffer)#append ("and not: "));
            ignore ((!stringBuffer)#append ((java_get_class (Obj.repr helperObject))));
            raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr ((java_string_of (Obj.repr (!stringBuffer))))))
        end
        end

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "admin.taghelpers.InventoryItemViewParentTagHelper"
  end
let () = java_register_constructor "InventoryItemViewParentTagHelper" (fun arguments -> Obj.repr (new inventoryItemViewParentTagHelper (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "InventoryItemViewParentTagHelper.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new inventoryItemViewParentTagHelper ())))


