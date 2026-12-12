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
(* package org.allbinary.media.image.comparison.pixel *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.graphics.GPoint *)
(* import org.allbinary.graphics.PointFactory *)
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.util.cache.AutomaticCacheInterface *)
(* import org.allbinary.logic.util.cache.CacheInterfaceFactory *)
(* import org.allbinary.logic.util.cache.CachePolicyFactory *)
(* import org.allbinary.logic.util.cache.CacheTypeFactory *)
(* import org.allbinary.media.image.comparison.color.ColorDelta *)
(* import org.allbinary.media.image.comparison.color.ColorDeltaFactory *)
(* import org.allbinary.string.CommonStrings *)

let cacheInterface : AutomaticCacheInterface.automaticCacheInterface ref = ref (((Obj.magic 0) :> AutomaticCacheInterface.automaticCacheInterface))
let get_cacheInterface () = !cacheInterface
let set_cacheInterface value' = cacheInterface := value'
let () = java_register_static "PixelDeltaFactory.get_cacheInterface" (fun _ -> Obj.repr (get_cacheInterface ()))
let () = java_register_static "PixelDeltaFactory.set_cacheInterface" (fun value' -> set_cacheInterface (Obj.obj value'); Obj.repr ())

let getInstance : 'return. int * int * int * int -> 'return = fun ((x : int), (y : int), (rgb1 : int), (rgb2 : int)) ->
        begin
        let point : GPoint.gPoint ref = ref ((((PointFactory.getInstance ())#createXY (x, y)) :> GPoint.gPoint)) in ();
        let colorDelta : ColorDelta.colorDelta ref = ref (((ColorDeltaFactory.getInstance (rgb1, rgb2)) :> ColorDelta.colorDelta)) in ();
        let pixelDelta : PixelDelta.pixelDelta ref = ref (((Obj.magic (!cacheInterface#get ((PixelDelta.getKey (!point, !colorDelta))))) :> PixelDelta.pixelDelta)) in ();
        if ((Obj.repr (!pixelDelta)) == (Obj.repr ((Obj.magic 0)))) then begin
            pixelDelta := (new PixelDelta.pixelDelta (!point, !colorDelta))
        end;
        (Obj.magic (!pixelDelta))
        end

let () = java_register_static "PixelDeltaFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))
class pixelDeltaFactory () =
  object
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.media.image.comparison.pixel.PixelDeltaFactory"
  end [@@warning "-20"]
let () = java_register_constructor "PixelDeltaFactory" (fun arguments -> Obj.repr (new pixelDeltaFactory (Obj.obj arguments)))

let () = Allbinary_java_static_init.run "PixelDeltaFactory" (fun () ->
        begin
        let logUtil_arg : Obj.t ref = ref ((Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))))) in ();
        let commonStrings : CommonStrings.commonStrings ref = ref (((CommonStrings.getInstance ()) :> CommonStrings.commonStrings)) in ();
        let sTATIC_BLOCK : string ref = ref ("Static Block") in ();
        let instance : string ref = ref ("PixelDeltaFactory") in ();
        (try
            ignore ((Obj.magic (!logUtil_arg))#putF ((!commonStrings)#sTART, !instance, !sTATIC_BLOCK));
            cacheInterface := (Obj.magic (Obj.magic (java_call_static "CacheInterfaceFactory.getInstance" (Obj.repr ((Obj.magic (java_call_static "CacheTypeFactory.getInstance" (Obj.repr ())))#cACHE, (CachePolicyFactory.getInstance ())#tHIRTY_MINUTES_TEN_THOUSAND_MAX)))));
            ignore ((Obj.magic (!logUtil_arg))#putF ((!commonStrings)#eND, !instance, !sTATIC_BLOCK))
        with Java_return jreturn -> raise (Java_return jreturn) | Java_break -> raise Java_break | Java_continue -> raise Java_continue | e -> begin
            ignore ((Obj.magic (!logUtil_arg))#put ((!commonStrings)#eXCEPTION, !instance, !sTATIC_BLOCK, e))
        end)
        end)


