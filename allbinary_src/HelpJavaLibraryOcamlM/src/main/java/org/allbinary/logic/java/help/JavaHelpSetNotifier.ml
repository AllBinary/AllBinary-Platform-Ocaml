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
(* package org.allbinary.logic.java.help *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.net.URL *)
(* import org.allbinary.util.BasicArrayList *)
(* import org.allbinary.util.BasicArrayListD *)
(* import javax.help.HelpSet *)

let vector_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_vector : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !vector_cell with Lazy.Undefined -> java_null)
let set_vector value' = vector_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "JavaHelpSetNotifier.get_vector" (fun _ -> Obj.repr (get_vector ()))
let () = java_register_static "JavaHelpSetNotifier.set_vector" (fun value' -> set_vector value'; Obj.repr ())
class javaHelpSetNotifier () =
  object
    

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.java.help.JavaHelpSetNotifier"
  end
let () = java_register_constructor "JavaHelpSetNotifier" (fun arguments -> Obj.repr (new javaHelpSetNotifier (Obj.obj arguments)))

let get : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.obj (get_vector ()) : BasicArrayList.basicArrayList)))
        end

and isNotified : 'any1. 'any1 -> bool = fun (helpSet) ->
        let helpSet = Obj.repr helpSet in
        begin
        let isNotified_arg : bool ref = ref (false) in ();
        let url : java_uri ref = ref ((((Obj.magic helpSet)#getHelpSetURL ()) :> java_uri)) in ();
        let size : int ref = ref (((Obj.obj (get_vector ()) : BasicArrayList.basicArrayList)#size ())) in ();
        let urlArray : Obj.t array ref = ref (((Obj.obj (get_vector ()) : BasicArrayList.basicArrayList)#toArray ())) in ();
        for i = 0 to !size - 1 do
            let nextURL : java_uri ref = ref (((Obj.magic !urlArray.(i)) :> java_uri)) in ();
            if ((String.compare (java_string_of (Obj.repr (!url))) ((java_string_of (Obj.repr (!nextURL))))) == 0) then begin
                isNotified_arg := true
            end
        done;
        ignore ((Obj.obj (get_vector ()) : BasicArrayList.basicArrayList)#add (!url));
        !isNotified_arg
        end [@@warning "-20"]
let () = java_register_static "JavaHelpSetNotifier.get" (fun arguments -> Obj.repr (get (Obj.obj arguments)))
let () = java_register_static "JavaHelpSetNotifier.isNotified" (fun arguments -> Obj.repr (isNotified (Obj.obj arguments)))

let () = vector_cell := lazy (Obj.repr ((new BasicArrayListD.basicArrayListD ())))


