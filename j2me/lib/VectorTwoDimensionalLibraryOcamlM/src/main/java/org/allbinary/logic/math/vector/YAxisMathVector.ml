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
(* package org.allbinary.logic.math.vector *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.logic.math.BasicDecimal *)

class yAxisMathVector ((magnitudeBasicDecimal_arg : BasicDecimal.basicDecimal), (direction_arg : int)) =
  object (self)
    inherit MathVector.mathVector (magnitudeBasicDecimal_arg, direction_arg)
    
    

    method getResult : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic (resultBasicDecimal))
        end [@@warning "-7"]
    

    method calculate () : unit =
        begin
        let result : int ref = ref ((YAxisMathVectorUtil.calculate (((self#getMagnitude ())#getUnscaled ()), (self#getDirection ())))) in ();
        (self#set_resultBasicDecimal) (Obj.magic ((new BasicDecimal.basicDecimal (!result))))
        end [@@warning "-7"]

    initializer
      begin
        ();
        (* super(...) is the inherit clause *) ();
        (self#calculate ())
      end
    method jvmBinaryClassName () = "org.allbinary.logic.math.vector.YAxisMathVector"
  end
let () = java_register_constructor "YAxisMathVector" (fun arguments -> Obj.repr (new yAxisMathVector (Obj.obj arguments)))


