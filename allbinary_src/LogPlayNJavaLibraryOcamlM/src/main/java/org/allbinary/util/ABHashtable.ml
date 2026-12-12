(*
 
  AllBinary Open License Version 1 
  Copyright (c) 2026 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
*)
(* Generated Code Do Not Modify *)
(* package org.allbinary.util *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.util.Hashtable *)

let jskip_aBHashtable : bool ref = ref false
class aBHashtable () =
  object
    inherit java_hashtable ()
    
    

    initializer
      begin
        let jskip = !jskip_aBHashtable in jskip_aBHashtable := false;
        ();
        if not jskip then begin ();
        (* super(...) is the inherit clause *) ()
        end
      end
    method jvmBinaryClassName () = "org.allbinary.util.ABHashtable"
  end
(* Java overloaded constructors: an OCaml class has one constructor *)
let jinit_aBHashtable_1 (jself : Obj.t) ((initialCapacity : int)) : unit =
  let self : aBHashtable = Obj.magic jself in
  ignore self [@@warning "-26-27-32"]
let () = java_register_constructor "ABHashtable" (fun arguments -> Obj.repr (new aBHashtable (Obj.obj arguments)))
let new_aBHashtable_1 jarguments =
  let self = new aBHashtable () in
  jinit_aBHashtable_1 (Obj.repr self) jarguments;
  self
let () = java_register_constructor "ABHashtable:1" (fun arguments -> Obj.repr (new_aBHashtable_1 (Obj.obj arguments)))


