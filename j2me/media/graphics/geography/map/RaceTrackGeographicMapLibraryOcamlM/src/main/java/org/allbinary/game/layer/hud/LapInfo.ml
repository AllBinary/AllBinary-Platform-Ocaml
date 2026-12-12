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
(* package org.allbinary.game.layer.hud *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.logic.string.StringMaker *)

let nULL_LAP_INFO_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_nULL_LAP_INFO : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !nULL_LAP_INFO_cell with Lazy.Undefined -> java_null)
let set_nULL_LAP_INFO value' = nULL_LAP_INFO_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "LapInfo.get_nULL_LAP_INFO" (fun _ -> Obj.repr (get_nULL_LAP_INFO ()))
let () = java_register_static "LapInfo.set_nULL_LAP_INFO" (fun value' -> set_nULL_LAP_INFO value'; Obj.repr ())
class lapInfo ((totalLaps_arg : int)) =
  object (self)
    val mutable numberOfLaps : int = 0
    method numberOfLaps = numberOfLaps
    method set_numberOfLaps value' = numberOfLaps <- value'
    val mutable totalLaps : int = 0
    method totalLaps = totalLaps
    method set_totalLaps value' = totalLaps <- value'
    
    

    method add () : unit =
        begin
        numberOfLaps <- numberOfLaps + 1
        end
    

    method getCurrentLap () : int =
        begin
        numberOfLaps
        end
    

    method getTotalLaps () : int =
        begin
        totalLaps
        end
    

    method isDone () : bool =
        try
        begin
        if (numberOfLaps >= totalLaps) then begin
            raise (Java_return (Obj.repr (true)))
        end;
        false
        end
        with Java_return value -> Obj.obj value
    

    method toString () : string =
        begin
        let stringBuffer : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
        ignore ((!stringBuffer)#append ("isDone: "));
        ignore ((!stringBuffer)#appendboolean ((self#isDone ())));
        ignore ((!stringBuffer)#append (" CurrentLap: "));
        ignore ((!stringBuffer)#appendint ((self#getCurrentLap ())));
        ignore ((!stringBuffer)#append (" Total Laps: "));
        ignore ((!stringBuffer)#appendint ((self#getTotalLaps ())));
        (java_string_of (Obj.repr (!stringBuffer)))
        end

    initializer
      begin
        ();
        totalLaps <- totalLaps_arg;
        numberOfLaps <- 1
      end
    method jvmBinaryClassName () = "org.allbinary.game.layer.hud.LapInfo"
  end
let () = java_register_constructor "LapInfo" (fun arguments -> Obj.repr (new lapInfo (Obj.obj arguments)))

let () = nULL_LAP_INFO_cell := lazy (Obj.repr ((new lapInfo ((- 1)))))


