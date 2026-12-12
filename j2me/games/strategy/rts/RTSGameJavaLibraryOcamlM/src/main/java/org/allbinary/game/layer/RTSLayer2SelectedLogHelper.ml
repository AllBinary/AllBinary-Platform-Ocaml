(*
 
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
*)
(* Generated Code Do Not Modify *)
(* package org.allbinary.game.layer *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.string.StringMaker *)

let instanceC_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instanceC : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instanceC_cell with Lazy.Undefined -> java_null)
let set_instanceC value' = instanceC_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "RTSLayer2SelectedLogHelper.get_instanceC" (fun _ -> Obj.repr (get_instanceC ()))
let () = java_register_static "RTSLayer2SelectedLogHelper.set_instanceC" (fun value' -> set_instanceC value'; Obj.repr ())
class rTSLayer2SelectedLogHelper () =
  object (self)
    inherit RTSLayer2LogHelper.rTSLayer2LogHelper ()
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    val mutable tRACK_TO_FIRE_OR_MOVE : string = ""
    method tRACK_TO_FIRE_OR_MOVE = tRACK_TO_FIRE_OR_MOVE
    method set_tRACK_TO_FIRE_OR_MOVE value' = tRACK_TO_FIRE_OR_MOVE <- value'
    val mutable bUILDING_CHASE : string = ""
    method bUILDING_CHASE = bUILDING_CHASE
    method set_bUILDING_CHASE value' = bUILDING_CHASE <- value'
    

    method steeringUp : 'any1. 'any1 -> unit = fun (pathFindingLayerInterface) ->
        let pathFindingLayerInterface = Obj.repr pathFindingLayerInterface in
        begin
        ignore ((Obj.magic logUtil)#putF ((java_string_of (Obj.repr (((new StringMaker.stringMaker ())#append (((Obj.magic pathFindingLayerInterface)#getName ())))#append (" steering - Up")))), (Obj.magic self), tRACK_TO_FIRE_OR_MOVE))
        end [@@warning "-7-20"]
    

    method steeringFireOrStop : 'any1. 'any1 -> unit = fun (pathFindingLayerInterface) ->
        let pathFindingLayerInterface = Obj.repr pathFindingLayerInterface in
        begin
        ignore ((Obj.magic logUtil)#putF ((java_string_of (Obj.repr (((new StringMaker.stringMaker ())#append (((Obj.magic pathFindingLayerInterface)#getName ())))#append (" steering - Fire/All Stop")))), (Obj.magic self), tRACK_TO_FIRE_OR_MOVE))
        end [@@warning "-7-20"]
    

    method buildingAbove : 'any1. 'any1 -> unit = fun (pathFindingLayerInterface) ->
        let pathFindingLayerInterface = Obj.repr pathFindingLayerInterface in
        begin
        ignore ((Obj.magic logUtil)#putF ((java_string_of (Obj.repr (((new StringMaker.stringMaker ())#append (((Obj.magic pathFindingLayerInterface)#getName ())))#append (" Building Above")))), (Obj.magic self), bUILDING_CHASE))
        end [@@warning "-7-20"]
    

    method buildingChaseLeft : 'any1. 'any1 * int -> unit = fun (pathFindingLayerInterface, (angle : int)) ->
        let pathFindingLayerInterface = Obj.repr pathFindingLayerInterface in
        begin
        ignore ((Obj.magic logUtil)#putF ((java_string_of (Obj.repr ((((new StringMaker.stringMaker ())#append (((Obj.magic pathFindingLayerInterface)#getName ())))#append (" steering - Going Left: "))#appendint (angle)))), (Obj.magic self), bUILDING_CHASE))
        end [@@warning "-7-20"]
    

    method buildingChaseRight : 'any1. 'any1 * int -> unit = fun (pathFindingLayerInterface, (angle : int)) ->
        let pathFindingLayerInterface = Obj.repr pathFindingLayerInterface in
        begin
        ignore ((Obj.magic logUtil)#putF ((java_string_of (Obj.repr ((((new StringMaker.stringMaker ())#append (((Obj.magic pathFindingLayerInterface)#getName ())))#append (" steering - Going Right: "))#appendint (angle)))), (Obj.magic self), bUILDING_CHASE))
        end [@@warning "-7-20"]
    

    method buildingDown : 'any1. 'any1 -> unit = fun (pathFindingLayerInterface) ->
        let pathFindingLayerInterface = Obj.repr pathFindingLayerInterface in
        begin
        ignore ((Obj.magic logUtil)#putF ((java_string_of (Obj.repr (((new StringMaker.stringMaker ())#append (((Obj.magic pathFindingLayerInterface)#getName ())))#append (" Building Below")))), (Obj.magic self), bUILDING_CHASE))
        end [@@warning "-7-20"]
    

    method buildingChaseDown : 'any1. 'any1 * int -> unit = fun (pathFindingLayerInterface, (angle : int)) ->
        let pathFindingLayerInterface = Obj.repr pathFindingLayerInterface in
        begin
        ignore ((Obj.magic logUtil)#putF ((java_string_of (Obj.repr ((((new StringMaker.stringMaker ())#append (((Obj.magic pathFindingLayerInterface)#getName ())))#append (" steering - Going Down: "))#appendint (angle)))), (Obj.magic self), bUILDING_CHASE))
        end [@@warning "-7-20"]
    

    method buildingChaseUp : 'any1. 'any1 * int -> unit = fun (pathFindingLayerInterface, (angle : int)) ->
        let pathFindingLayerInterface = Obj.repr pathFindingLayerInterface in
        begin
        ignore ((Obj.magic logUtil)#putF ((java_string_of (Obj.repr ((((new StringMaker.stringMaker ())#append (((Obj.magic pathFindingLayerInterface)#getName ())))#append (" steering - Going Up: "))#appendint (angle)))), (Obj.magic self), bUILDING_CHASE))
        end [@@warning "-7-20"]
    

    method buildingLeft_j1 : 'any1. 'any1 -> unit = fun (pathFindingLayerInterface) ->
        let pathFindingLayerInterface = Obj.repr pathFindingLayerInterface in
        begin
        ignore ((Obj.magic logUtil)#putF ((java_string_of (Obj.repr (((new StringMaker.stringMaker ())#append (((Obj.magic pathFindingLayerInterface)#getName ())))#append (" Building Left")))), (Obj.magic self), bUILDING_CHASE))
        end [@@warning "-7-20"]
    

    method buildingRight_j1 : 'any1. 'any1 -> unit = fun (pathFindingLayerInterface) ->
        let pathFindingLayerInterface = Obj.repr pathFindingLayerInterface in
        begin
        ignore ((Obj.magic logUtil)#putF ((java_string_of (Obj.repr (((new StringMaker.stringMaker ())#append (((Obj.magic pathFindingLayerInterface)#getName ())))#append (" Building Right")))), (Obj.magic self), bUILDING_CHASE))
        end [@@warning "-7-20"]

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        tRACK_TO_FIRE_OR_MOVE <- "trackTo:fireOrMove";
        bUILDING_CHASE <- "buildingChase";
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.game.layer.RTSLayer2SelectedLogHelper"
  end [@@warning "-20"]
let () = java_register_constructor "RTSLayer2SelectedLogHelper" (fun arguments -> Obj.repr (new rTSLayer2SelectedLogHelper (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instanceC ()))))
        end
let () = java_register_static "RTSLayer2SelectedLogHelper.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instanceC_cell := lazy (Obj.repr ((new rTSLayer2SelectedLogHelper ())))


