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
(* package org.allbinary.layer.event *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.layer.AllBinaryLayer *)
(* import org.allbinary.layer.LayerManager *)
(* import org.allbinary.logic.string.StringMaker *)
(* import org.allbinary.logic.util.event.AllBinaryEventObject *)

class layerManagerEvent ((layerManager : LayerManager.layerManager), (crud_arg : string)) =
  object (self)
    inherit AllBinaryEventObject.allBinaryEventObject ((Obj.repr (layerManager)))
    val mutable layerInterface : AllBinaryLayer.allBinaryLayer = (Obj.magic 0)
    method layerInterface = layerInterface
    method set_layerInterface value' = layerInterface <- value'
    val mutable crud : string = ""
    method crud = crud
    method set_crud value' = crud <- value'
    
    

    method getLayerInterface : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic (layerInterface))
        end [@@warning "-7"]
    

    method setLayerInterface : 'any1. 'any1 -> unit = fun (layerInterface_arg) ->
        let layerInterface_arg = Obj.repr layerInterface_arg in
        begin
        layerInterface <- (Obj.magic layerInterface_arg)
        end [@@warning "-7-20"]
    

    method toString () : string =
        begin
        let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
        ignore ((!stringBuffer)#append ("LayerManagerEvent: \n"));
        ignore ((!stringBuffer)#append ("LayerInterface: "));
        ignore ((!stringBuffer)#append ((java_string_of (Obj.repr (self#getLayerInterface ())))));
        ignore ((!stringBuffer)#append ("\nCRUD: "));
        ignore ((!stringBuffer)#append (crud));
        (java_string_of (Obj.repr (!stringBuffer)))
        end [@@warning "-7"]

    initializer
      begin
        layerInterface <- ((AllBinaryLayer.get_nULL_ALLBINARY_LAYER ()) :> AllBinaryLayer.allBinaryLayer);
        ();
        (* super(...) is the inherit clause *) ();
        crud <- crud_arg
      end
    method jvmBinaryClassName () = "org.allbinary.layer.event.LayerManagerEvent"
  end
let () = java_register_constructor "LayerManagerEvent" (fun arguments -> Obj.repr (new layerManagerEvent (Obj.obj arguments)))


