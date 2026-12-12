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
(* package org.allbinary.game *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.logic.string.StringUtil *)

let nONE_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_nONE : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !nONE_cell with Lazy.Undefined -> java_null)
let set_nONE value' = nONE_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "GameMode.get_nONE" (fun _ -> Obj.repr (get_nONE ()))
let () = java_register_static "GameMode.set_nONE" (fun value' -> set_nONE value'; Obj.repr ())
let sERVER_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_sERVER : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !sERVER_cell with Lazy.Undefined -> java_null)
let set_sERVER value' = sERVER_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "GameMode.get_sERVER" (fun _ -> Obj.repr (get_sERVER ()))
let () = java_register_static "GameMode.set_sERVER" (fun value' -> set_sERVER value'; Obj.repr ())
let cLIENT_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_cLIENT : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !cLIENT_cell with Lazy.Undefined -> java_null)
let set_cLIENT value' = cLIENT_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "GameMode.get_cLIENT" (fun _ -> Obj.repr (get_cLIENT ()))
let () = java_register_static "GameMode.set_cLIENT" (fun value' -> set_cLIENT value'; Obj.repr ())
class gameMode ((name_arg : string)) =
  object (self)
    val mutable name : string = ""
    method name = name
    method set_name value' = name <- value'
    
    

    method setName ((name_arg : string)) : unit =
        begin
        name <- name_arg
        end
    

    method getName () : string =
        begin
        name
        end
    

    method toString () : string =
        begin
        (self#getName ())
        end

    initializer
      begin
        name <- (StringUtil.getInstance ())#eMPTY_STRING;
        ();
        (self#setName (name_arg))
      end
    method jvmBinaryClassName () = "org.allbinary.game.GameMode"
  end
let () = java_register_constructor "GameMode" (fun arguments -> Obj.repr (new gameMode (Obj.obj arguments)))

let () = nONE_cell := lazy (Obj.repr ((new gameMode ((StringUtil.getInstance ())#nULL_STRING))))

let () = sERVER_cell := lazy (Obj.repr ((new gameMode ("Server"))))

let () = cLIENT_cell := lazy (Obj.repr ((new gameMode ("Client"))))


