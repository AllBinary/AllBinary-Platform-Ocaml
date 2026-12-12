(* Generated Code Do Not Modify *)
(* package org.allbinary.media.graphics.geography.pathfinding *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.util.BasicArrayList *)
(* import org.allbinary.logic.util.cache.BaseBasicArrayListCache *)
(* import org.allbinary.util.BasicArrayListS *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "BasicGeographicMapExtractedPathsCacheFactory.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "BasicGeographicMapExtractedPathsCacheFactory.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class basicGeographicMapExtractedPathsCacheFactory () =
  object (self)
    inherit BaseBasicArrayListCache.baseBasicArrayListCache ()
    val mutable maxConcurrentPaths : int = 0
    method maxConcurrentPaths = maxConcurrentPaths
    method set_maxConcurrentPaths value' = maxConcurrentPaths <- value'
    val mutable maxPaths : int = 0
    method maxPaths = maxPaths
    method set_maxPaths value' = maxPaths <- value'
    
    

    method init ((maxConcurrentPaths_arg : int), (maxPaths_arg : int)) : unit =
        begin
        if (maxConcurrentPaths_arg <> maxConcurrentPaths) then begin
            for _index = maxConcurrentPaths_arg downto maxConcurrentPaths do
                ignore ((self#list)#add ((new BasicArrayListS.basicArrayListS (maxPaths_arg))))
            done;
            maxConcurrentPaths <- maxConcurrentPaths_arg
        end;
        maxPaths <- maxPaths_arg
        end [@@warning "-7"]
    

    method getPaths : 'return. unit -> 'return = fun () ->
        try
        begin
        if (((self#list)#size ()) > 0) then begin
            raise (Java_return (Obj.repr ((Obj.magic ((self#list)#removeAt (0))))))
        end else begin
            raise (Java_return (Obj.repr ((new BasicArrayListS.basicArrayListS (maxPaths)))))
        end
        end
        with Java_return value -> Obj.obj value [@@warning "-7"]
    

    method release : 'any1. 'any1 -> unit = fun (list) ->
        let list = Obj.repr list in
        begin
        for index = (((Obj.magic list)#size ()) - 1) downto 0 do
            ignore ((BasicGeographicMapExtractedPathCacheFactory.getInstance ())#release ((Obj.magic ((Obj.magic list)#get (index)))))
        done;
        ignore ((Obj.magic list)#clear ());
        ignore ((self#list)#add ((Obj.magic list)))
        end [@@warning "-7-20"]

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.media.graphics.geography.pathfinding.BasicGeographicMapExtractedPathsCacheFactory"
  end
let () = java_register_constructor "BasicGeographicMapExtractedPathsCacheFactory" (fun arguments -> Obj.repr (new basicGeographicMapExtractedPathsCacheFactory (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "BasicGeographicMapExtractedPathsCacheFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new basicGeographicMapExtractedPathsCacheFactory ())))


