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
(* package org.allbinary.logic.visual.transform.data *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import javax.servlet.jsp.PageContext *)
(* import org.allbinary.logic.communication.http.request.session.WeblisketSession *)
(* import org.allbinary.logic.control.search.SearchRequest *)


let getInstance : 'any1 'any2 'return. 'any1 * 'any2 -> 'return = fun (pageContext, weblisketSession) ->
        let pageContext = Obj.repr pageContext in
        let weblisketSession = Obj.repr weblisketSession in
        begin
        (Obj.magic ((Obj.magic (TransformStoreDocument.new_transformStoreDocument_2 ((Obj.magic pageContext), (Obj.magic weblisketSession))))))
        end [@@warning "-20"]
and getInstance_j2 : 'any1 'any2 'return. 'any1 * 'any2 -> 'return = fun (pageContext, weblisketSession) ->
        let pageContext = Obj.repr pageContext in
        let weblisketSession = Obj.repr weblisketSession in
        begin
        (Obj.magic ((Obj.magic (TransformStoreDocument.new_transformStoreDocument_2 ((Obj.magic pageContext), (Obj.magic weblisketSession))))))
        end [@@warning "-20"]

and getInstance_j1 : 'any1 'return. 'any1 -> 'return = fun (searchRequest) ->
        let searchRequest = Obj.repr searchRequest in
        begin
        (Obj.magic ((Obj.magic (new TransformStoreDocument.transformStoreDocument ((Obj.magic searchRequest))))))
        end [@@warning "-20"]

let () = java_register_static "TransformStoreDocumentFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))
let () = java_register_static "TransformStoreDocumentFactory.getInstance_j2" (fun arguments -> Obj.repr (getInstance_j2 (Obj.obj arguments)))
let () = java_register_static "TransformStoreDocumentFactory.getInstance_j1" (fun arguments -> Obj.repr (getInstance_j1 (Obj.obj arguments)))
class transformStoreDocumentFactory () =
  object
    

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.visual.transform.data.TransformStoreDocumentFactory"
  end
let () = java_register_constructor "TransformStoreDocumentFactory" (fun arguments -> Obj.repr (new transformStoreDocumentFactory (Obj.obj arguments)))


