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
(* package org.allbinary.util *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import jsinterop.annotations.JsType *)
(* import java.util.Enumeration *)
(* import jsinterop.annotations.JsMethod *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "EnumerationUtil.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "EnumerationUtil.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class enumerationUtil () =
  object (self)
    

    method hasMoreElements ((enumeration : java_enumeration)) : bool =
        begin
        (enumeration#hasMoreElements ())
        end
    

    method nextElement ((enumeration : java_enumeration)) : Obj.t =
        begin
        (Obj.repr ((enumeration#nextElement ())))
        end
    

    method getAsArray : 'return. java_enumeration -> 'return = fun ((enumeration : java_enumeration)) ->
        begin
        let basicArrayList : BasicArrayList.basicArrayList ref = ref (((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList)) in ();
        while (self#hasMoreElements (enumeration)) do
            ignore ((!basicArrayList)#add ((self#nextElement (enumeration))))
        done;
        (Obj.magic (((!basicArrayList)#toArray ())))
        end

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.util.EnumerationUtil"
  end
let () = java_register_constructor "EnumerationUtil" (fun arguments -> Obj.repr (new enumerationUtil (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "EnumerationUtil.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new enumerationUtil ())))


