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
(* package org.allbinary.input.motion.button *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.util.BasicArrayList *)
(* import org.allbinary.util.BasicArrayListUtil *)

let sINGLETON_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_sINGLETON : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !sINGLETON_cell with Lazy.Undefined -> java_null)
let set_sINGLETON value' = sINGLETON_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "TouchButtonFactory.get_sINGLETON" (fun _ -> Obj.repr (get_sINGLETON ()))
let () = java_register_static "TouchButtonFactory.set_sINGLETON" (fun value' -> set_sINGLETON value'; Obj.repr ())
class touchButtonFactory () =
  object (self)
    val mutable lIST : BasicArrayList.basicArrayList = (Obj.magic 0)
    method lIST = lIST
    method set_lIST value' = lIST <- value'
    val mutable list : BasicArrayList.basicArrayList = (Obj.magic 0)
    method list = list
    method set_list value' = list <- value'
    val mutable savedList : BasicArrayList.basicArrayList = (Obj.magic 0)
    method savedList = savedList
    method set_savedList value' = savedList <- value'
    val mutable saved : bool = false
    method saved = saved
    method set_saved value' = saved <- value'
    
    

    method defaultList () : unit =
        begin
        list <- lIST;
        (self#toggle (false, lIST))
        end
    

    method toggle : 'any2. bool * 'any2 -> unit = fun ((save : bool), list_arg) ->
        let list_arg = Obj.repr list_arg in
        begin
        if ((Obj.repr (Obj.magic list_arg)) != (Obj.repr ((BasicArrayListUtil.getInstance ())#getImmutableInstance ()))) then begin
            savedList <- (Obj.magic list_arg);
            if (not saved) then begin
                list <- savedList
            end
        end else begin
            if save then begin
                if (not saved) then begin
                    saved <- true;
                    savedList <- list;
                    list <- lIST
                end else begin
                    ()
                end
            end else begin
                list <- savedList;
                saved <- false
            end
        end
        end [@@warning "-20"]
    

    method setList : 'any1. 'any1 -> unit = fun (list_arg) ->
        let list_arg = Obj.repr list_arg in
        begin
        if ((Obj.repr ((Obj.magic list_arg))) == (Obj.repr ((Obj.magic 0)))) then begin
            raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr ("Null List")))
        end;
        list <- (Obj.magic list_arg)
        end [@@warning "-20"]
    

    method getList : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic (list))
        end

    initializer
      begin
        lIST <- (((BasicArrayListUtil.getInstance ())#getImmutableInstance ()) :> BasicArrayList.basicArrayList);
        list <- (lIST :> BasicArrayList.basicArrayList);
        savedList <- (lIST :> BasicArrayList.basicArrayList);
        saved <- false;
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.input.motion.button.TouchButtonFactory"
  end
let () = java_register_constructor "TouchButtonFactory" (fun arguments -> Obj.repr (new touchButtonFactory (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_sINGLETON ()))))
        end
let () = java_register_static "TouchButtonFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = sINGLETON_cell := lazy (Obj.repr ((new touchButtonFactory ())))


