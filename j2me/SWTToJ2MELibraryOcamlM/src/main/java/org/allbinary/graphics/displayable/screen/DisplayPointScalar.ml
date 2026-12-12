(*
 
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
*)
(* Generated Code Do Not Modify *)
(* package org.allbinary.graphics.displayable.screen *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.graphics.GPoint *)
(* import org.allbinary.graphics.PointFactory *)
(* import org.allbinary.graphics.Rectangle *)
(* import org.allbinary.graphics.displayable.DisplayInfoSingleton *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "DisplayPointScalar.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "DisplayPointScalar.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class displayPointScalar () =
  object
    
    

    method processX ((value : int)) : int =
        begin
        value
        end
    

    method processY ((value : int)) : int =
        begin
        value
        end
    

    method process : 'any1 'return. 'any1 -> 'return = fun (point) ->
        let point = Obj.repr point in
        begin
        (Obj.magic ((Obj.magic point)))
        end [@@warning "-20"]

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.graphics.displayable.screen.DisplayPointScalar"
  end
let () = java_register_constructor "DisplayPointScalar" (fun arguments -> Obj.repr (new displayPointScalar (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "DisplayPointScalar.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new displayPointScalar ())))


