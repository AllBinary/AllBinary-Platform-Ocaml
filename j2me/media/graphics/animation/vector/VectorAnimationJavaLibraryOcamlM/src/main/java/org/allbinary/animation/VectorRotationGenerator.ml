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
(* import org.allbinary.math.Angle *)
(* import org.allbinary.math.AngleFactory *)
(* import org.allbinary.string.CommonStrings *)
(* import org.allbinary.util.BasicArrayList *)
(* import org.allbinary.util.BasicArrayListS *)
(* import org.allbinary.vector.VectorInfo *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "VectorRotationGenerator.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "VectorRotationGenerator.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class vectorRotationGenerator () =
  object (self)
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable vectorAnimationUtil : VectorAnimationUtil.vectorAnimationUtil = (Obj.magic 0)
    method vectorAnimationUtil = vectorAnimationUtil
    method set_vectorAnimationUtil value' = vectorAnimationUtil <- value'
    val mutable angleFactory : AngleFactory.angleFactory = (Obj.magic 0)
    method angleFactory = angleFactory
    method set_angleFactory value' = angleFactory <- value'
    
    

    method getInstance : 'any1. 'any1 -> int array array array = fun (vectorRotationInfo) ->
        let vectorRotationInfo = Obj.repr vectorRotationInfo in
        begin
        (self#getInstanceFrames (((Obj.magic vectorRotationInfo)#getWidth ()), ((Obj.magic vectorRotationInfo)#getHeight ()), ((Obj.magic vectorRotationInfo)#getPoints ()), ((Obj.magic vectorRotationInfo)#getTotalFrames ())))
        end [@@warning "-20"]
    

    method getInstanceFrames ((width : int), (height : int), (points : int array array), (frames : int)) : int array array array =
        begin
        (try
            let totalAngle : int ref = ref (angleFactory#tOTAL_ANGLE) in ();
            let angleIncrement : int ref = ref ((!totalAngle / frames)) in ();
            let pointsBasicArrayList : BasicArrayList.basicArrayList ref = ref (((new BasicArrayListS.basicArrayListS ((!totalAngle / !angleIncrement))) :> BasicArrayList.basicArrayList)) in ();
            let pointBasicArrayList : BasicArrayList.basicArrayList ref = ref (((new BasicArrayListS.basicArrayListS ((Array.length points))) :> BasicArrayList.basicArrayList)) in ();
            let pointFactory : PointFactory.pointFactory ref = ref (((PointFactory.getInstance ()) :> PointFactory.pointFactory)) in ();
            let size : int ref = ref ((Array.length points)) in ();
            for index = 0 to !size - 1 do
                ignore ((!pointBasicArrayList)#add (((!pointFactory)#createXY (points.(index).(0), points.(index).(1)))))
            done;
            let index : int ref = ref (0) in ();
            while (!index < !totalAngle) do
                ignore ((!pointsBasicArrayList)#add ((self#getListAtAngle (width, height, !pointBasicArrayList, (angleFactory#getAt (!index))))));
                index := (!index + !angleIncrement)
            done;
            let newPoints : int array array array ref = ref ((vectorAnimationUtil#toAnimationArrayFromListOfPointListWithPointsPerFrame (!pointsBasicArrayList, ((!pointBasicArrayList)#size ())))) in ();
            !newPoints
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            let commonStrings : CommonStrings.commonStrings ref = ref (((CommonStrings.getInstance ()) :> CommonStrings.commonStrings)) in ();
            ignore ((Obj.magic logUtil)#put ((!commonStrings)#eXCEPTION, (Obj.magic self), (!commonStrings)#gET_INSTANCE, e));
            (NullUtil.getInstance ())#nULL_INT_ARRAY_ARRAY_ARRAY
        end)
        end
    

    method getListAtAngle : 'any3 'any4 'return. int * int * 'any3 * 'any4 -> 'return = fun ((width : int), (height : int), pointBasicArrayList, angle) ->
        let pointBasicArrayList = Obj.repr pointBasicArrayList in
        let angle = Obj.repr angle in
        begin
        let graphicsPipe : BasicGraphicsPipeline.basicGraphicsPipeline ref = ref (((new BasicGraphicsPipeline.basicGraphicsPipeline ((Obj.magic pointBasicArrayList))) :> BasicGraphicsPipeline.basicGraphicsPipeline)) in ();
        ignore ((!graphicsPipe)#createMatrix ());
        ignore ((!graphicsPipe)#translate ((- ((width asr 1))), (- ((height asr 1)))));
        ignore ((!graphicsPipe)#rotateToAngle ((Obj.magic angle)));
        ignore ((!graphicsPipe)#translate (((width asr 1)), ((height asr 1))));
        (Obj.magic (((!graphicsPipe)#getMatrix ())))
        end [@@warning "-20"]

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        vectorAnimationUtil <- ((VectorAnimationUtil.getInstance ()) :> VectorAnimationUtil.vectorAnimationUtil);
        angleFactory <- ((AngleFactory.getInstance ()) :> AngleFactory.angleFactory);
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.animation.VectorRotationGenerator"
  end [@@warning "-20"]
let () = java_register_constructor "VectorRotationGenerator" (fun arguments -> Obj.repr (new vectorRotationGenerator (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "VectorRotationGenerator.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new vectorRotationGenerator ())))


