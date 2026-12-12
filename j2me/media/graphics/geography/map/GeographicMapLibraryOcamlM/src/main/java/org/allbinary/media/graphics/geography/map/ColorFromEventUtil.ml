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
(* package org.allbinary.media.graphics.geography.map *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas *)
(* import org.allbinary.graphics.color.BasicColor *)
(* import org.allbinary.graphics.color.BasicColorFactory *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "ColorFromEventUtil.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "ColorFromEventUtil.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class colorFromEventUtil () =
  object
    val mutable yELLOW : BasicColor.basicColor = (Obj.magic 0)
    method yELLOW = yELLOW
    method set_yELLOW value' = yELLOW <- value'
    val mutable cOLOR_INT : int = 0
    method cOLOR_INT = cOLOR_INT
    method set_cOLOR_INT value' = cOLOR_INT <- value'
    

    method getForegroundColor : 'any1 'return. 'any1 -> 'return = fun (gameCanvasInterface) ->
        let gameCanvasInterface = Obj.repr gameCanvasInterface in
        begin
        let color : BasicColor.basicColor ref = ref ((yELLOW :> BasicColor.basicColor)) in ();
        let geographicMapCompositeInterface : GeographicMapCompositeInterface.geographicMapCompositeInterface ref = ref (((Obj.magic ((Obj.magic gameCanvasInterface)#getLayerManager ())) :> GeographicMapCompositeInterface.geographicMapCompositeInterface)) in ();
        let geographicMapInterface : BasicGeographicMap.basicGeographicMap ref = ref ((((!geographicMapCompositeInterface)#getGeographicMapInterface ()).(0) :> BasicGeographicMap.basicGeographicMap)) in ();
        if ((Obj.repr (!geographicMapInterface)) != (Obj.repr ((Obj.magic 0)))) then begin
            let foregroundBasicColor : BasicColor.basicColor ref = ref ((((!geographicMapInterface)#getForegroundBasicColor ()) :> BasicColor.basicColor)) in ();
            color := !foregroundBasicColor
        end;
        (Obj.magic (!color))
        end [@@warning "-20"]

    initializer
      begin
        yELLOW <- ((BasicColorFactory.getInstance ())#yELLOW :> BasicColor.basicColor);
        cOLOR_INT <- (yELLOW#intValue ());
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.media.graphics.geography.map.ColorFromEventUtil"
  end
let () = java_register_constructor "ColorFromEventUtil" (fun arguments -> Obj.repr (new colorFromEventUtil (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "ColorFromEventUtil.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new colorFromEventUtil ())))


