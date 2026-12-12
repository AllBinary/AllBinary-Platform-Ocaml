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
(* package org.allbinary.business.user.commerce.inventory.item.group *)

open Allbinary_java [@@warning "-33"]

let iTEM_ONE : string = "BASICGROUPITEM_ONE"
let get_iTEM_ONE () = iTEM_ONE
let () = java_register_static "BasicGroupItemData.get_iTEM_ONE" (fun _ -> Obj.repr (get_iTEM_ONE ()))
let iTEM_TWO : string = "BASICGROUPITEM_TWO"
let get_iTEM_TWO () = iTEM_TWO
let () = java_register_static "BasicGroupItemData.get_iTEM_TWO" (fun _ -> Obj.repr (get_iTEM_TWO ()))
let iTEM_THREE : string = "BASICGROUPITEM_THREE"
let get_iTEM_THREE () = iTEM_THREE
let () = java_register_static "BasicGroupItemData.get_iTEM_THREE" (fun _ -> Obj.repr (get_iTEM_THREE ()))
let iTEM_FOUR : string = "BASICGROUPITEM_FOUR"
let get_iTEM_FOUR () = iTEM_FOUR
let () = java_register_static "BasicGroupItemData.get_iTEM_FOUR" (fun _ -> Obj.repr (get_iTEM_FOUR ()))
let iTEM_FIVE : string = "BASICGROUPITEM_FIVE"
let get_iTEM_FIVE () = iTEM_FIVE
let () = java_register_static "BasicGroupItemData.get_iTEM_FIVE" (fun _ -> Obj.repr (get_iTEM_FIVE ()))
let iTEM_SIX : string = "BASICGROUPITEM_SIX"
let get_iTEM_SIX () = iTEM_SIX
let () = java_register_static "BasicGroupItemData.get_iTEM_SIX" (fun _ -> Obj.repr (get_iTEM_SIX ()))
let iTEM_SEVEN : string = "BASICGROUPITEM_SEVEN"
let get_iTEM_SEVEN () = iTEM_SEVEN
let () = java_register_static "BasicGroupItemData.get_iTEM_SEVEN" (fun _ -> Obj.repr (get_iTEM_SEVEN ()))
let iTEM_EIGHT : string = "BASICGROUPITEM_EIGHT"
let get_iTEM_EIGHT () = iTEM_EIGHT
let () = java_register_static "BasicGroupItemData.get_iTEM_EIGHT" (fun _ -> Obj.repr (get_iTEM_EIGHT ()))
let iTEM_NINE : string = "BASICGROUPITEM_NINE"
let get_iTEM_NINE () = iTEM_NINE
let () = java_register_static "BasicGroupItemData.get_iTEM_NINE" (fun _ -> Obj.repr (get_iTEM_NINE ()))
let iTEM_TEN : string = "BASICGROUPITEM_TEN"
let get_iTEM_TEN () = iTEM_TEN
let () = java_register_static "BasicGroupItemData.get_iTEM_TEN" (fun _ -> Obj.repr (get_iTEM_TEN ()))
class basicGroupItemData () =
  object

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.business.user.commerce.inventory.item.group.BasicGroupItemData"
  end
let () = java_register_constructor "BasicGroupItemData" (fun arguments -> Obj.repr (new basicGroupItemData (Obj.obj arguments)))


