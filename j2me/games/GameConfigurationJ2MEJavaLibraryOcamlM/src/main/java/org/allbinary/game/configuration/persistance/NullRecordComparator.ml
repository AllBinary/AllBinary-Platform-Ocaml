(*
 
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
*)
(* Generated Code Do Not Modify *)
(* package org.allbinary.game.configuration.persistance *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import javax.microedition.rms.RecordComparator *)

let nULL_RECORD_COMPARATOR_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_nULL_RECORD_COMPARATOR : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !nULL_RECORD_COMPARATOR_cell with Lazy.Undefined -> java_null)
let set_nULL_RECORD_COMPARATOR value' = nULL_RECORD_COMPARATOR_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "NullRecordComparator.get_nULL_RECORD_COMPARATOR" (fun _ -> Obj.repr (get_nULL_RECORD_COMPARATOR ()))
let () = java_register_static "NullRecordComparator.set_nULL_RECORD_COMPARATOR" (fun value' -> set_nULL_RECORD_COMPARATOR value'; Obj.repr ())
class nullRecordComparator () =
  object
    

    method compare ((_rec1 : int array), (_rec2 : int array)) : int =
        begin
        0
        end

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.game.configuration.persistance.NullRecordComparator"
  end
let () = java_register_constructor "NullRecordComparator" (fun arguments -> Obj.repr (new nullRecordComparator (Obj.obj arguments)))

let () = nULL_RECORD_COMPARATOR_cell := lazy (Obj.repr ((new nullRecordComparator ())))


