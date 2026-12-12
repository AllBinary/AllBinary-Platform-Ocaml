(* Generated Code Do Not Modify *)
(* package org.allbinary.business.advertisement *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.game.GameAdState *)
(* import org.allbinary.logic.system.SoftwareInformation *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "GameAdStateFactory.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "GameAdStateFactory.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class gameAdStateFactory () =
  object
    val mutable gameAdStateArray : Obj.t = Obj.repr 0
    method gameAdStateArray : 'r. 'r = Obj.magic gameAdStateArray
    method set_gameAdStateArray : 'v. 'v -> unit = fun value' -> gameAdStateArray <- Obj.repr value'
    val mutable gameAdState : Obj.t = Obj.repr 0
    method gameAdState : 'r. 'r = Obj.magic gameAdState
    method set_gameAdState : 'v. 'v -> unit = fun value' -> gameAdState <- Obj.repr value'
    

    method getCurrentInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic gameAdState)))
        end
    

    method getInstanceForApp : 'any1 'return. 'any1 -> 'return = fun (_softwareInformation) ->
        begin
        gameAdState <- Obj.repr ((Obj.magic gameAdStateArray).(0));
        (Obj.magic ((Obj.magic gameAdStateArray).(0)))
        end [@@warning "-20"]
    

    method isEnabled () : bool =
        begin
        false
        end

    initializer
      begin
        gameAdStateArray <- (Obj.repr [| (Obj.obj (java_new "GameAdState" (Obj.repr (((new AppNameLicensingAdConfiguration.appNameLicensingAdConfiguration ()) : AppNameLicensingAdConfiguration.appNameLicensingAdConfiguration :> AdConfiguration.adConfiguration))))) |]);
        gameAdState <- (Obj.repr (Obj.magic gameAdStateArray).(0));
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.business.advertisement.GameAdStateFactory"
  end [@@warning "-20"]
let () = java_register_constructor "GameAdStateFactory" (fun arguments -> Obj.repr (new gameAdStateFactory (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "GameAdStateFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new gameAdStateFactory ())))


