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
(* package org.allbinary.logic.system.security.licensing *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.logic.string.StringUtil *)
(* import org.allbinary.util.BasicArrayList *)
(* import org.allbinary.util.BasicArrayListD *)

let abeNoLicense_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_abeNoLicense : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !abeNoLicense_cell with Lazy.Undefined -> java_null)
let set_abeNoLicense value' = abeNoLicense_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "AbeNoLicense.get_abeNoLicense" (fun _ -> Obj.repr (get_abeNoLicense ()))
let () = java_register_static "AbeNoLicense.set_abeNoLicense" (fun value' -> set_abeNoLicense value'; Obj.repr ())
class abeNoLicense () =
  object
    val mutable serverVector : BasicArrayList.basicArrayList = (Obj.magic 0)
    method serverVector = serverVector
    method set_serverVector value' = serverVector <- value'
    
    

    method hasKey () : bool =
        begin
        false
        end
    

    method getKey ((_keyName : string)) : string =
        begin
        (StringUtil.getInstance ())#eMPTY_STRING
        end
    

    method getLicenseId () : string =
        begin
        (StringUtil.getInstance ())#eMPTY_STRING
        end
    

    method getSpecial () : string =
        begin
        (StringUtil.getInstance ())#eMPTY_STRING
        end
    

    method getServers : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic (serverVector))
        end
    

    method isValid () : bool =
        begin
        false
        end
    

    method getLicenseType : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((LicenseTypeFactory.getInstance ())#uNKNOWN))
        end

    initializer
      begin
        serverVector <- ((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList);
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.system.security.licensing.AbeNoLicense"
  end
let () = java_register_constructor "AbeNoLicense" (fun arguments -> Obj.repr (new abeNoLicense (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_abeNoLicense ()))))
        end
let () = java_register_static "AbeNoLicense.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = abeNoLicense_cell := lazy (Obj.repr ((new abeNoLicense ())))


