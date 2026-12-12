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
(* package org.allbinary.business.time.created *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.business.entry.EntryData *)
(* import org.allbinary.data.tree.dom.DomNodeHelper *)
(* import org.allbinary.data.tree.dom.DomNodeInterface *)
(* import org.allbinary.data.tree.dom.ModDomHelper *)
(* import org.w3c.dom.Document *)
(* import org.w3c.dom.Node *)

let jskip_timeCreatedView : bool ref = ref false
class timeCreatedView () =
  object (self)
    val mutable timeCreated : TimeCreated.timeCreated = (Obj.magic 0)
    method timeCreated = timeCreated
    method set_timeCreated value' = timeCreated <- value'
    
    
    

    method toXmlNode : 'any1 'return. 'any1 -> 'return = fun (document) ->
        let document = Obj.repr document in
        begin
        (Obj.magic ((ModDomHelper.createTextNode ((Obj.magic document), (EntryData.getInstance ())#tIMECREATED, (java_string_of (Obj.repr (self#getTimeCreated ())))))))
        end [@@warning "-20"]
    

    method getTimeCreated : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic (timeCreated))
        end
    

    method setTimeCreated : 'any1. 'any1 -> unit = fun (timeCreated_arg) ->
        let timeCreated_arg = Obj.repr timeCreated_arg in
        begin
        timeCreated <- (Obj.magic timeCreated_arg)
        end [@@warning "-20"]

    initializer
      begin
        let jskip = !jskip_timeCreatedView in jskip_timeCreatedView := false;
        ();
        if not jskip then begin ()
        end
      end
    method jvmBinaryClassName () = "org.allbinary.business.time.created.TimeCreatedView"
  end
(* Java overloaded constructors: an OCaml class has one constructor *)
let jinit_timeCreatedView_1_TimeCreated (jself : Obj.t) ((timeCreated_arg : TimeCreated.timeCreated)) : unit =
  let self : timeCreatedView = Obj.magic jself in
        (self#setTimeCreated (timeCreated_arg));
  ignore self [@@warning "-26-27-32"]
let jinit_timeCreatedView_1_Node (jself : Obj.t) (node) : unit =
  let self : timeCreatedView = Obj.magic jself in
        (self#setTimeCreated ((new TimeCreated.timeCreated ((DomNodeHelper.getTextNodeValue_j1 (node))))));
  ignore self [@@warning "-26-27-32"]
let () = java_register_constructor "TimeCreatedView" (fun arguments -> Obj.repr (new timeCreatedView (Obj.obj arguments)))
let new_timeCreatedView_1_TimeCreated ((timeCreated_arg : TimeCreated.timeCreated)) =
  let self = new timeCreatedView () in
        (self#setTimeCreated (timeCreated_arg));
  self [@@warning "-26-27"]
let new_timeCreatedView_1_Node (node) =
  let self = new timeCreatedView () in
        (self#setTimeCreated ((new TimeCreated.timeCreated ((DomNodeHelper.getTextNodeValue_j1 (node))))));
  self [@@warning "-26-27"]


