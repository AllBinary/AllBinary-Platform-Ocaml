(* Generated Code Do Not Modify *)
(* package org.allbinary.media.image *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.awt *)
(* import java.awt.image.BufferedImage *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "BufferedImageUtil2.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "BufferedImageUtil2.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class bufferedImageUtil2 () =
  object
    val mutable imageUtil : Obj.t = Obj.repr 0
    method imageUtil : 'r. 'r = Obj.magic imageUtil
    method set_imageUtil : 'v. 'v -> unit = fun value' -> imageUtil <- Obj.repr value'
    

    method createSpriteImage : 'any1 'return. 'any1 -> 'return = fun (bufferedImageArray) ->
        let bufferedImageArray = Obj.repr bufferedImageArray in
        begin
        let columns : int ref = ref ((Array.length (Obj.magic bufferedImageArray))) in ();
        let max : int ref = ref (!columns) in ();
        let rows : int ref = ref (0) in ();
        if ((Array.length (Obj.magic bufferedImageArray)) < !columns) then begin
            columns := (Array.length (Obj.magic bufferedImageArray))
        end;
        rows := (((Array.length (Obj.magic bufferedImageArray)) / !columns));
        if (((Array.length (Obj.magic bufferedImageArray)) mod !columns) <> 0) then begin
            rows := !rows + 1
        end;
        let bufferedImage : Obj.t ref = ref ((Obj.repr ((Obj.magic imageUtil)#create ((((Obj.magic bufferedImageArray).(0)#getWidth ((Obj.magic 0))) * !columns), (((Obj.magic bufferedImageArray).(0)#getHeight ((Obj.magic 0))) * !rows))))) in ();
        let g : Obj.t ref = ref ((Obj.repr ((Obj.magic (!bufferedImage))#createGraphics ()))) in ();
        let columnIndex : int ref = ref (0) in ();
        let rowIndex : int ref = ref (0) in ();
        for index = 0 to (Array.length (Obj.magic bufferedImageArray)) - 1 do
            if (((index / !max) <> 0) && ((index mod !max) = 0)) then begin
                rowIndex := !rowIndex + 1;
                columnIndex := 0
            end;
            ignore ((Obj.magic (!g))#drawImage ((Obj.magic bufferedImageArray).(index), (((Obj.magic bufferedImageArray).(index)#getWidth ((Obj.magic 0))) * !columnIndex), (((Obj.magic bufferedImageArray).(index)#getHeight ((Obj.magic 0))) * !rowIndex), ((Obj.magic bufferedImageArray).(index)#getWidth ((Obj.magic 0))), ((Obj.magic bufferedImageArray).(index)#getHeight ((Obj.magic 0))), (Obj.magic 0)));
            columnIndex := !columnIndex + 1
        done;
        ignore ((Obj.magic (!g))#dispose ());
        (Obj.magic ((Obj.magic !bufferedImage)))
        end [@@warning "-20"]

    initializer
      begin
        imageUtil <- (Obj.repr (Obj.magic (java_call_static "ImageUtil.getInstance" (Obj.repr ()))));
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.media.image.BufferedImageUtil2"
  end [@@warning "-20"]
let () = java_register_constructor "BufferedImageUtil2" (fun arguments -> Obj.repr (new bufferedImageUtil2 (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "BufferedImageUtil2.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new bufferedImageUtil2 ())))


