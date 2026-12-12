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
(* package org.allbinary.game.identification *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.string.StringMaker *)
(* import org.allbinary.logic.string.StringUtil *)
(* import org.allbinary.util.BasicArrayList *)
(* import org.allbinary.util.BasicArrayListD *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "GroupFactory.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "GroupFactory.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class groupFactory () =
  object (self)
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable nULL_GROUP_ARRAY : Group.group array = (Obj.magic 0)
    method nULL_GROUP_ARRAY = nULL_GROUP_ARRAY
    method set_nULL_GROUP_ARRAY value' = nULL_GROUP_ARRAY <- value'
    val mutable list : BasicArrayList.basicArrayList = (Obj.magic 0)
    method list = list
    method set_list value' = list <- value'
    val mutable index : int = 0
    method index = index
    method set_index value' = index <- value'
    

    method getNextGroup : 'return. unit -> 'return = fun () ->
        begin
        let group : Group.group ref = ref (((Obj.magic list#objectArray.(index)) :> Group.group)) in ();
        index <- index + 1;
        (Obj.magic (!group))
        end
    

    method getNextGroupByName : 'return. string -> 'return = fun ((name : string)) ->
        begin
        let group : Group.group ref = ref (((self#getNextGroup ()) :> Group.group)) in ();
        ignore ((!group)#setName (name));
        (Obj.magic (!group))
        end
    

    method init ((groups : int), (nameArray : string array)) : unit =
        begin
        let stringMaker : StringMaker.stringMaker ref = ref (((new StringMaker.stringMaker ()) :> StringMaker.stringMaker)) in ();
        let stringUtil : StringUtil.stringUtil ref = ref (((StringUtil.getInstance ()) :> StringUtil.stringUtil)) in ();
        let tEAM : string ref = ref ("Team ") in ();
        ignore (list#clear ());
        index <- 0;
        let size : int ref = ref ((list#size ())) in ();
        let name : string ref = ref ("") in ();
        while (!size < groups) do
            name := (!stringUtil)#eMPTY_STRING;
            if (!size < (Array.length nameArray)) then begin
                name := nameArray.(!size)
            end else begin
                ignore ((!stringMaker)#delete (0, ((!stringMaker)#length ())));
                name := (java_string_of (Obj.repr (((!stringMaker)#append (!tEAM))#appendint (!size))))
            end;
            ignore (list#add ((new Group.group (!name, ((!size + 3))))));
            size := !size + 1
        done
        end

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        nULL_GROUP_ARRAY <- (Array.make (0) (Obj.magic 0));
        list <- ((new BasicArrayListD.basicArrayListD ()) :> BasicArrayList.basicArrayList);
        index <- 0;
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.game.identification.GroupFactory"
  end [@@warning "-20"]
let () = java_register_constructor "GroupFactory" (fun arguments -> Obj.repr (new groupFactory (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "GroupFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new groupFactory ())))


