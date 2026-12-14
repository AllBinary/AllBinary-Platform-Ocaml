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
(* package org.allbinary.input.automation.module.generic.configuration.profile *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.util.HashMap *)
(* import org.allbinary.data.tree.dom.DomNodeHelper *)
(* import org.allbinary.data.tree.dom.ModDomHelper *)
(* import org.allbinary.input.media.image.InputImageType *)
(* import org.allbinary.logic.StdUtil *)
(* import org.w3c.dom.Document *)
(* import org.w3c.dom.Node *)

let hashMap_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_hashMap : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !hashMap_cell with Lazy.Undefined -> java_null)
let set_hashMap value' = hashMap_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "GenericProfileDataWorkerType.get_hashMap" (fun _ -> Obj.repr (get_hashMap ()))
let () = java_register_static "GenericProfileDataWorkerType.set_hashMap" (fun value' -> set_hashMap value'; Obj.repr ())
let sAVED_CAPTURE_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_sAVED_CAPTURE : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !sAVED_CAPTURE_cell with Lazy.Undefined -> java_null)
let set_sAVED_CAPTURE value' = sAVED_CAPTURE_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "GenericProfileDataWorkerType.get_sAVED_CAPTURE" (fun _ -> Obj.repr (get_sAVED_CAPTURE ()))
let () = java_register_static "GenericProfileDataWorkerType.set_sAVED_CAPTURE" (fun value' -> set_sAVED_CAPTURE value'; Obj.repr ())
let sCREEN_CAPTURE_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_sCREEN_CAPTURE : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !sCREEN_CAPTURE_cell with Lazy.Undefined -> java_null)
let set_sCREEN_CAPTURE value' = sCREEN_CAPTURE_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "GenericProfileDataWorkerType.get_sCREEN_CAPTURE" (fun _ -> Obj.repr (get_sCREEN_CAPTURE ()))
let () = java_register_static "GenericProfileDataWorkerType.set_sCREEN_CAPTURE" (fun value' -> set_sCREEN_CAPTURE value'; Obj.repr ())
let cOMPARISON_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_cOMPARISON : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !cOMPARISON_cell with Lazy.Undefined -> java_null)
let set_cOMPARISON value' = cOMPARISON_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "GenericProfileDataWorkerType.get_cOMPARISON" (fun _ -> Obj.repr (get_cOMPARISON ()))
let () = java_register_static "GenericProfileDataWorkerType.set_cOMPARISON" (fun value' -> set_cOMPARISON value'; Obj.repr ())
let mOTION_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_mOTION : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !mOTION_cell with Lazy.Undefined -> java_null)
let set_mOTION value' = mOTION_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "GenericProfileDataWorkerType.get_mOTION" (fun _ -> Obj.repr (get_mOTION ()))
let () = java_register_static "GenericProfileDataWorkerType.set_mOTION" (fun value' -> set_mOTION value'; Obj.repr ())
class genericProfileDataWorkerType ((name_arg : string)) =
  object (self)
    val mutable name : string = ""
    method name = name
    method set_name value' = name <- value'
    
    

    method getName () : string =
        begin
        name
        end
    

    method setName ((name_arg : string)) : unit =
        begin
        name <- name_arg
        end
    

    method toXmlNode : 'any1 'return. 'any1 -> 'return = fun (document) ->
        let document = Obj.repr document in
        begin
        let node : Obj.t ref = ref ((Obj.repr (ModDomHelper.createTextNode ((Obj.magic document), (GenericProfileDataWorkerData.get_nAME ()), name)))) in ();
        (Obj.magic ((Obj.magic !node)))
        end [@@warning "-20"]
    

    method toString () : string =
        begin
        ("GenericProfileDataWorkerType: " ^ (self#getName ()))
        end

    initializer
      begin
        ();
        (self#setName (name_arg));
        ignore ((Obj.obj (get_hashMap ()) : java_hash_map)#put ((self#getName ()), (Obj.magic self)))
      end
    method jvmBinaryClassName () = "org.allbinary.input.automation.module.generic.configuration.profile.GenericProfileDataWorkerType"
  end
let () = java_register_constructor "GenericProfileDataWorkerType" (fun arguments -> Obj.repr (new genericProfileDataWorkerType (Obj.obj arguments)))

let getInstance : 'any1 'return. 'any1 -> 'return = fun (node) ->
        let node = Obj.repr node in
        begin
        let name_arg : string ref = ref ((DomNodeHelper.getTextNodeValue_j1 ((Obj.magic node)))) in ();
        (Obj.magic ((Obj.magic ((Obj.obj (get_hashMap ()) : java_hash_map)#get (!name_arg)))))
        end [@@warning "-20"]
let () = java_register_static "GenericProfileDataWorkerType.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = hashMap_cell := lazy (Obj.repr (((Obj.magic (Allbinary_java_null.java_non_null "StdUtil.getInstance" (java_call_static "StdUtil.getInstance" (Obj.repr ()))))#createHashMap ())))

let () = sAVED_CAPTURE_cell := lazy (Obj.repr ((Obj.magic (java_call_static "SavedCaptureGenericProfileDataWorkerType.get_sAVED_CAPTURE" (Obj.repr ())))))

let () = sCREEN_CAPTURE_cell := lazy (Obj.repr ((new genericProfileDataWorkerType (("Screen " ^ ((InputImageType.get_cAPTURE ())#getName ()))))))

let () = cOMPARISON_cell := lazy (Obj.repr ((new genericProfileDataWorkerType (((InputImageType.get_cOMPARISON ())#getName ())))))

let () = mOTION_cell := lazy (Obj.repr ((new genericProfileDataWorkerType (((InputImageType.get_mOTION ())#getName ())))))


