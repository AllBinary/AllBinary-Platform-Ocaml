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
(* package org.allbinary.input.automation.module.game.skill *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]

let mANA_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_mANA : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !mANA_cell with Lazy.Undefined -> java_null)
let set_mANA value' = mANA_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "GameSkillType.get_mANA" (fun _ -> Obj.repr (get_mANA ()))
let () = java_register_static "GameSkillType.set_mANA" (fun value' -> set_mANA value'; Obj.repr ())
let rEPLENISH_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_rEPLENISH : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !rEPLENISH_cell with Lazy.Undefined -> java_null)
let set_rEPLENISH value' = rEPLENISH_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "GameSkillType.get_rEPLENISH" (fun _ -> Obj.repr (get_rEPLENISH ()))
let () = java_register_static "GameSkillType.set_rEPLENISH" (fun value' -> set_rEPLENISH value'; Obj.repr ())
let tIMED_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_tIMED : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !tIMED_cell with Lazy.Undefined -> java_null)
let set_tIMED value' = tIMED_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "GameSkillType.get_tIMED" (fun _ -> Obj.repr (get_tIMED ()))
let () = java_register_static "GameSkillType.set_tIMED" (fun value' -> set_tIMED value'; Obj.repr ())
let aTTACK_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_aTTACK : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !aTTACK_cell with Lazy.Undefined -> java_null)
let set_aTTACK value' = aTTACK_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "GameSkillType.get_aTTACK" (fun _ -> Obj.repr (get_aTTACK ()))
let () = java_register_static "GameSkillType.set_aTTACK" (fun value' -> set_aTTACK value'; Obj.repr ())
let tRANSPORT_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_tRANSPORT : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !tRANSPORT_cell with Lazy.Undefined -> java_null)
let set_tRANSPORT value' = tRANSPORT_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "GameSkillType.get_tRANSPORT" (fun _ -> Obj.repr (get_tRANSPORT ()))
let () = java_register_static "GameSkillType.set_tRANSPORT" (fun value' -> set_tRANSPORT value'; Obj.repr ())
class gameSkillType ((name_arg : string)) =
  object (self)
    val mutable sPELL_GAME_SKILL_TYPE : string = ""
    method sPELL_GAME_SKILL_TYPE = sPELL_GAME_SKILL_TYPE
    method set_sPELL_GAME_SKILL_TYPE value' = sPELL_GAME_SKILL_TYPE <- value'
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
    

    method toString () : string =
        begin
        (sPELL_GAME_SKILL_TYPE ^ (self#getName ()))
        end

    initializer
      begin
        sPELL_GAME_SKILL_TYPE <- "SpellGameSkillType: ";
        ();
        (self#setName (name_arg))
      end
    method jvmBinaryClassName () = "org.allbinary.input.automation.module.game.skill.GameSkillType"
  end
let () = java_register_constructor "GameSkillType" (fun arguments -> Obj.repr (new gameSkillType (Obj.obj arguments)))

let () = mANA_cell := lazy (Obj.repr ((new gameSkillType ("Mana"))))

let () = rEPLENISH_cell := lazy (Obj.repr ((new gameSkillType ("Replenish"))))

let () = tIMED_cell := lazy (Obj.repr ((new gameSkillType ("Timed"))))

let () = aTTACK_cell := lazy (Obj.repr ((new gameSkillType ("Attack"))))

let () = tRANSPORT_cell := lazy (Obj.repr ((new gameSkillType ("Transport"))))


