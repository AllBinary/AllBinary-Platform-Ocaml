(* Generated Code Do Not Modify *)
(* package org.allbinary.logic.visual.media *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import javax.imageio.ImageIO *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "MediaIOUtil.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "MediaIOUtil.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class mediaIOUtil () =
  object
    

    method getReaderFormatNames () : string array =
        begin
        (ImageIO.getReaderFormatNames ())
        end
    

    method getWriterFormatNames () : string array =
        begin
        (ImageIO.getWriterFormatNames ())
        end

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.visual.media.MediaIOUtil"
  end
let () = java_register_constructor "MediaIOUtil" (fun arguments -> Obj.repr (new mediaIOUtil (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "MediaIOUtil.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new mediaIOUtil ())))


