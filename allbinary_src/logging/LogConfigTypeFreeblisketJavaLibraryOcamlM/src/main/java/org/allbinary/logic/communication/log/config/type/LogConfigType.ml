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
(* package org.allbinary.logic.communication.log.config.type *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.util.BasicArrayList *)
(* import org.allbinary.util.BasicArrayListD *)

let availableLogConfigTypes_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_availableLogConfigTypes : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !availableLogConfigTypes_cell with Lazy.Undefined -> java_null)
let set_availableLogConfigTypes value' = availableLogConfigTypes_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "LogConfigType.get_availableLogConfigTypes" (fun _ -> Obj.repr (get_availableLogConfigTypes ()))
let () = java_register_static "LogConfigType.set_availableLogConfigTypes" (fun value' -> set_availableLogConfigTypes value'; Obj.repr ())
class logConfigType ((name_arg : string), (description_arg : string)) =
  object (self)
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable name : string = ""
    method name = name
    method set_name value' = name <- value'
    val mutable description : string = ""
    method description = description
    method set_description value' = description <- value'
    
    

    method getName () : string =
        begin
        name
        end
    

    method getDescription () : string =
        begin
        description
        end
    

    method setName ((value : string)) : unit =
        begin
        name <- value
        end
    

    method setDescription ((value : string)) : unit =
        begin
        description <- value
        end

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        ();
        name <- name_arg;
        description <- description_arg;
        ignore ((Obj.obj (get_availableLogConfigTypes ()) : BasicArrayList.basicArrayList)#add ((Obj.magic self)))
      end
    method jvmBinaryClassName () = "org.allbinary.logic.communication.log.config.type.LogConfigType"
  end [@@warning "-20"]
let () = java_register_constructor "LogConfigType" (fun arguments -> Obj.repr (new logConfigType (Obj.obj arguments)))

let () = availableLogConfigTypes_cell := lazy (Obj.repr ((new BasicArrayListD.basicArrayListD ())))


