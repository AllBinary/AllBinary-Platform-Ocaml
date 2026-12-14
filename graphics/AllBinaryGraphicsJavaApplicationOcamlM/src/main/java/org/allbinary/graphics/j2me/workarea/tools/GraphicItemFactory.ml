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
(* package org.allbinary.graphics.j2me.workarea.tools *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.util.HashMap *)
(* import org.allbinary.log.LOGGING *)
(* import org.allbinary.logic.StdUtil *)
(* import org.allbinary.util.BasicArrayList *)
(* import org.w3c.dom.Node *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "GraphicItemFactory.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "GraphicItemFactory.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class graphicItemFactory () =
  object
    val mutable graphicItems : java_hash_map = (Obj.magic 0)
    method graphicItems = graphicItems
    method set_graphicItems value' = graphicItems <- value'
    val mutable dEFAULT : Obj.t = Obj.repr 0
    method dEFAULT : 'r. 'r = Obj.magic dEFAULT
    method set_dEFAULT : 'v. 'v -> unit = fun value' -> dEFAULT <- Obj.repr value'
    
    

    method getInstance : 'return. string -> 'return = fun ((itemName : string)) ->
        begin
        let graphicsItemInterfaceFactoryInterface : Obj.t ref = ref ((Obj.repr (Obj.magic (graphicItems#get (itemName))))) in ();
        if ((Obj.repr ((Obj.magic !graphicsItemInterfaceFactoryInterface))) == (Obj.repr ((Obj.magic 0)))) then begin
            graphicsItemInterfaceFactoryInterface := Obj.repr ((Obj.magic dEFAULT))
        end;
        (Obj.magic ((Obj.magic !graphicsItemInterfaceFactoryInterface)))
        end

    method getInstance_j1_String : 'return. string -> 'return = fun ((itemName : string)) ->
        begin
        let graphicsItemInterfaceFactoryInterface : Obj.t ref = ref ((Obj.repr (Obj.magic (graphicItems#get (itemName))))) in ();
        if ((Obj.repr ((Obj.magic !graphicsItemInterfaceFactoryInterface))) == (Obj.repr ((Obj.magic 0)))) then begin
            graphicsItemInterfaceFactoryInterface := Obj.repr ((Obj.magic dEFAULT))
        end;
        (Obj.magic ((Obj.magic !graphicsItemInterfaceFactoryInterface)))
        end
    

    method getInstance_j1_BasicArrayList : 'any1. 'any1 -> java_hash_map = fun (graphicItemNodeList) ->
        let graphicItemNodeList = Obj.repr graphicItemNodeList in
        begin
        let numberOfItems : int ref = ref (((Obj.magic graphicItemNodeList)#size ())) in ();
        let graphicItemHashMap : java_hash_map ref = ref ((((Obj.magic (Allbinary_java_null.java_non_null "StdUtil.getInstance" (java_call_static "StdUtil.getInstance" (Obj.repr ()))))#createHashMap ()) :> java_hash_map)) in ();
        if (LOGGING.contains ((LOGGING.get_mENUEVENT ()))) then begin
            ()
        end;
        for index = 0 to !numberOfItems - 1 do
            let graphicItem : Obj.t ref = ref ((Obj.repr (Obj.magic (java_call_static "GraphicItemBuilder.getInstance" (Obj.repr ((Obj.magic ((Obj.magic graphicItemNodeList)#get (index))))))))) in ();
            ignore ((!graphicItemHashMap)#put (((Obj.magic (!graphicItem))#getTreeNode ()), (Obj.magic !graphicItem)))
        done;
        (!graphicItemHashMap :> java_hash_map)
        end [@@warning "-20"]

    initializer
      begin
        dEFAULT <- (Obj.repr (Obj.obj (java_new "SelectionToolFactory" (Obj.repr ()))));
        ();
        graphicItems <- ((Obj.magic (Allbinary_java_null.java_non_null "StdUtil.getInstance" (java_call_static "StdUtil.getInstance" (Obj.repr ()))))#createHashMap ());
        ignore (graphicItems#put ((Obj.magic (java_call_static "LinesGraphicItem.getStaticName" (Obj.repr ()))), (Obj.obj (java_new "LinesGraphicItemFactory" (Obj.repr ())))))
      end
    method jvmBinaryClassName () = "org.allbinary.graphics.j2me.workarea.tools.GraphicItemFactory"
  end [@@warning "-20"]
let () = java_register_constructor "GraphicItemFactory" (fun arguments -> Obj.repr (new graphicItemFactory (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "GraphicItemFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new graphicItemFactory ())))


