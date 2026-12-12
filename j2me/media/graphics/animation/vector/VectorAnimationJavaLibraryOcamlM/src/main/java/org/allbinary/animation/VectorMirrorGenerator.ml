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
(* package org.allbinary.animation *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.graphics.PointFactory *)
(* import org.allbinary.graphics.pipeline.BasicGraphicsPipeline *)
(* import org.allbinary.logic.NullUtil *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.string.CommonStrings *)
(* import org.allbinary.util.BasicArrayList *)
(* import org.allbinary.util.BasicArrayListS *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "VectorMirrorGenerator.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "VectorMirrorGenerator.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class vectorMirrorGenerator () =
  object (self)
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable vectorAnimationUtil : VectorAnimationUtil.vectorAnimationUtil = (Obj.magic 0)
    method vectorAnimationUtil = vectorAnimationUtil
    method set_vectorAnimationUtil value' = vectorAnimationUtil <- value'
    
    

    method getInstance_j2_intArrArrArr_int ((points : int array array array), (width : int)) : int array array array =
        begin
        (try
            let pointFactory : PointFactory.pointFactory ref = ref (((PointFactory.getInstance ()) :> PointFactory.pointFactory)) in ();
            let pointBasicArrayList : BasicArrayList.basicArrayList ref = ref (((Obj.magic 0) :> BasicArrayList.basicArrayList)) in ();
            let nextPoints : int array array ref = ref ((Obj.magic 0)) in ();
            let size2 : int ref = ref (0) in ();
            let size : int ref = ref ((Array.length points)) in ();
            let pointsBasicArrayList : BasicArrayList.basicArrayList ref = ref (((new BasicArrayListS.basicArrayListS (!size)) :> BasicArrayList.basicArrayList)) in ();
            for frame = 0 to !size - 1 do
                nextPoints := points.(frame);
                size2 := (Array.length (!nextPoints));
                pointBasicArrayList := ((new BasicArrayListS.basicArrayListS (!size2)) :> BasicArrayList.basicArrayList);
                for index = 0 to !size2 - 1 do
                    ignore ((!pointBasicArrayList)#add (((!pointFactory)#createXY (!nextPoints.(index).(0), !nextPoints.(index).(1)))))
                done;
                ignore ((!pointsBasicArrayList)#add (!pointBasicArrayList))
            done;
            for index = 0 to (Array.length points) - 1 do
                ignore ((!pointsBasicArrayList)#add ((self#getInstance_j2_BasicArrayList_int ((Obj.magic (!pointsBasicArrayList)#objectArray.(index)), width))))
            done;
            let newPoints : int array array array ref = ref ((vectorAnimationUtil#toAnimationArrayFromListOfPointList (!pointsBasicArrayList))) in ();
            !newPoints
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            let commonStrings : CommonStrings.commonStrings ref = ref (((CommonStrings.getInstance ()) :> CommonStrings.commonStrings)) in ();
            ignore ((Obj.magic logUtil)#put ((!commonStrings)#eXCEPTION, (Obj.magic self), (!commonStrings)#gET_INSTANCE, e));
            (NullUtil.getInstance ())#nULL_INT_ARRAY_ARRAY_ARRAY
        end)
        end
    

    method getInstance : 'any1 'return. 'any1 * int -> 'return = fun (pointBasicArrayList, (width : int)) ->
        let pointBasicArrayList = Obj.repr pointBasicArrayList in
        begin
        let graphicsPipe : BasicGraphicsPipeline.basicGraphicsPipeline ref = ref (((new BasicGraphicsPipeline.basicGraphicsPipeline ((Obj.magic pointBasicArrayList))) :> BasicGraphicsPipeline.basicGraphicsPipeline)) in ();
        ignore ((!graphicsPipe)#createMatrix ());
        ignore ((!graphicsPipe)#mirror (width));
        (Obj.magic (((!graphicsPipe)#getMatrix ())))
        end [@@warning "-20"]

    method getInstance_j2_BasicArrayList_int : 'any1 'return. 'any1 * int -> 'return = fun (pointBasicArrayList, (width : int)) ->
        let pointBasicArrayList = Obj.repr pointBasicArrayList in
        begin
        let graphicsPipe : BasicGraphicsPipeline.basicGraphicsPipeline ref = ref (((new BasicGraphicsPipeline.basicGraphicsPipeline ((Obj.magic pointBasicArrayList))) :> BasicGraphicsPipeline.basicGraphicsPipeline)) in ();
        ignore ((!graphicsPipe)#createMatrix ());
        ignore ((!graphicsPipe)#mirror (width));
        (Obj.magic (((!graphicsPipe)#getMatrix ())))
        end [@@warning "-20"]

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        vectorAnimationUtil <- ((VectorAnimationUtil.getInstance ()) :> VectorAnimationUtil.vectorAnimationUtil);
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.animation.VectorMirrorGenerator"
  end [@@warning "-20"]
let () = java_register_constructor "VectorMirrorGenerator" (fun arguments -> Obj.repr (new vectorMirrorGenerator (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "VectorMirrorGenerator.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new vectorMirrorGenerator ())))


