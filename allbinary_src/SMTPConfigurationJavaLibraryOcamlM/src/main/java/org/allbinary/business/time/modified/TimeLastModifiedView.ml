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
(* package org.allbinary.business.time.modified *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.business.entry.EntryData *)
(* import org.allbinary.data.tree.dom.DomNodeHelper *)
(* import org.allbinary.data.tree.dom.DomNodeInterface *)
(* import org.allbinary.data.tree.dom.ModDomHelper *)
(* import org.w3c.dom.Document *)
(* import org.w3c.dom.Node *)

let jskip_timeLastModifiedView : bool ref = ref false
class timeLastModifiedView () =
  object (self)
    val mutable timeLastModified : TimeLastModified.timeLastModified = (Obj.magic 0)
    method timeLastModified = timeLastModified
    method set_timeLastModified value' = timeLastModified <- value'
    
    
    

    method toXmlNode : 'any1 'return. 'any1 -> 'return = fun (document) ->
        let document = Obj.repr document in
        begin
        (Obj.magic ((ModDomHelper.createTextNode ((Obj.magic document), (EntryData.getInstance ())#tIMECREATED, (java_string_of (Obj.repr (self#getTimeLastModified ())))))))
        end [@@warning "-20"]
    

    method getTimeLastModified : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic (timeLastModified))
        end
    

    method setTimeLastModified : 'any1. 'any1 -> unit = fun (timeLastModified_arg) ->
        let timeLastModified_arg = Obj.repr timeLastModified_arg in
        begin
        timeLastModified <- (Obj.magic timeLastModified_arg)
        end [@@warning "-20"]

    initializer
      begin
        let jskip = !jskip_timeLastModifiedView in jskip_timeLastModifiedView := false;
        ();
        if not jskip then begin ()
        end
      end
    method jvmBinaryClassName () = "org.allbinary.business.time.modified.TimeLastModifiedView"
  end
(* Java overloaded constructors: an OCaml class has one constructor *)
let jinit_timeLastModifiedView_1_TimeLastModified (jself : Obj.t) ((timeLastModified_arg : TimeLastModified.timeLastModified)) : unit =
  let self : timeLastModifiedView = Obj.magic jself in
        (self#setTimeLastModified (timeLastModified_arg));
  ignore self [@@warning "-26-27-32"]
let jinit_timeLastModifiedView_1_Node (jself : Obj.t) (node) : unit =
  let self : timeLastModifiedView = Obj.magic jself in
        (self#setTimeLastModified ((new TimeLastModified.timeLastModified ((DomNodeHelper.getTextNodeValue_j1 (node))))));
  ignore self [@@warning "-26-27-32"]
let () = java_register_constructor "TimeLastModifiedView" (fun arguments -> Obj.repr (new timeLastModifiedView (Obj.obj arguments)))
let new_timeLastModifiedView_1_TimeLastModified ((timeLastModified_arg : TimeLastModified.timeLastModified)) =
  let self = new timeLastModifiedView () in
        (self#setTimeLastModified (timeLastModified_arg));
  self [@@warning "-26-27"]
let new_timeLastModifiedView_1_Node (node) =
  let self = new timeLastModifiedView () in
        (self#setTimeLastModified ((new TimeLastModified.timeLastModified ((DomNodeHelper.getTextNodeValue_j1 (node))))));
  self [@@warning "-26-27"]


