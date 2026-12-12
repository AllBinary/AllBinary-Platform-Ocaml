(* Generated Code Do Not Modify *)
(* package org.platform *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.io.InputStream *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "OpenGLResources.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "OpenGLResources.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class openGLResources () =
  object
    

    method init () : unit =
        begin
        ()
        end
    

    method isExcluded ((_name : string)) : bool =
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method getIdentifier ((_name : string), (_defType : string), (_defPackage : string)) : int =
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method openRawResource : 'return. int -> 'return = fun ((_id : int)) ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method openRawResourceFromName : 'return. string -> 'return = fun ((_resourceName : string)) ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method getResourceAsStream : 'return. string -> 'return = fun ((_resourceName : string)) ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method getPackageName () : string =
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.platform.OpenGLResources"
  end
let () = java_register_constructor "OpenGLResources" (fun arguments -> Obj.repr (new openGLResources (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "OpenGLResources.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new openGLResources ())))


