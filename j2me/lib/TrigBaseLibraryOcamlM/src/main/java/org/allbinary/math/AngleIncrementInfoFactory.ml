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
(* package org.allbinary.math *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "AngleIncrementInfoFactory.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "AngleIncrementInfoFactory.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class angleIncrementInfoFactory () =
  object
    val mutable angleIncrementInfo : AngleIncrementInfo.angleIncrementInfo array = (Obj.magic 0)
    method angleIncrementInfo = angleIncrementInfo
    method set_angleIncrementInfo value' = angleIncrementInfo <- value'
    

    method getAt : 'return. int -> 'return = fun ((angleIncrement : int)) ->
        try
        begin
        let halfAngleIncrement : int ref = ref (((angleIncrement asr 1))) in ();
        let angleIncrementInfo_arg : AngleIncrementInfo.angleIncrementInfo ref = ref (((Obj.magic 0) :> AngleIncrementInfo.angleIncrementInfo)) in ();
        let angleIncrementInfoCanBeNull : AngleIncrementInfo.angleIncrementInfo ref = ref ((angleIncrementInfo.(!halfAngleIncrement) :> AngleIncrementInfo.angleIncrementInfo)) in ();
        if ((Obj.repr (!angleIncrementInfoCanBeNull)) == (Obj.repr ((Obj.magic 0)))) then begin
            angleIncrementInfo_arg := (new AngleIncrementInfo.angleIncrementInfo (angleIncrement));
            angleIncrementInfo.(!halfAngleIncrement) <- (!angleIncrementInfo_arg :> AngleIncrementInfo.angleIncrementInfo);
            raise (Java_return (Obj.repr (!angleIncrementInfo_arg)))
        end else begin
            angleIncrementInfo_arg := !angleIncrementInfoCanBeNull
        end;
        (Obj.magic (!angleIncrementInfo_arg))
        end
        with Java_return value -> Obj.obj value

    initializer
      begin
        angleIncrementInfo <- (Array.make ((AngleFactory.getInstance ())#tOTAL_ANGLE) (Obj.magic 0));
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.math.AngleIncrementInfoFactory"
  end
let () = java_register_constructor "AngleIncrementInfoFactory" (fun arguments -> Obj.repr (new angleIncrementInfoFactory (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "AngleIncrementInfoFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new angleIncrementInfoFactory ())))


