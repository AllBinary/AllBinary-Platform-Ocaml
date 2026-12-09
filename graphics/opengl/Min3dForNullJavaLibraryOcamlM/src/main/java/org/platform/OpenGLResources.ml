(* Generated Code Do Not Modify *)
(* package org.platform *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.io.InputStream *)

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
  end
let () = java_register_constructor "OpenGLResources" (fun arguments -> Obj.repr (new openGLResources (Obj.obj arguments)))

let instance = (new openGLResources ())
let get_instance () = instance
let () = java_register_static "OpenGLResources.get_instance" (fun _ -> Obj.repr (get_instance ()))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic (instance))
        end
let () = java_register_static "OpenGLResources.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))


