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
(* package org.allbinary.graphics.j2me.workarea.canvas.event *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import javax.swing.tree.MutableTreeNode *)

let jskip_myCanvasEventSource : bool ref = ref false
class myCanvasEventSource ((command_arg : string), treeNode_arg) =
  object
    val mutable command : string = ""
    method command = command
    method set_command value' = command <- value'
    val mutable treeNode : Obj.t = Obj.repr 0
    method treeNode : 'r. 'r = Obj.magic treeNode
    method set_treeNode : 'v. 'v -> unit = fun value' -> treeNode <- Obj.repr value'
    val mutable angle : float = 0.0
    method angle = angle
    method set_angle value' = angle <- value'
    
    
    

    method getCommand () : string =
        begin
        command
        end
    

    method getTreeNode : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic treeNode)))
        end
    

    method getAngle () : float =
        begin
        angle
        end
    

    method setAngle ((angle_arg : float)) : unit =
        begin
        angle <- angle_arg
        end

    initializer
      begin
        let jskip = !jskip_myCanvasEventSource in jskip_myCanvasEventSource := false;
        angle <- 0.;
        ();
        if not jskip then begin ();
        command <- command_arg;
        treeNode <- Obj.repr (treeNode_arg)
        end
      end
    method jvmBinaryClassName () = "org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventSource"
  end [@@warning "-20"]
(* Java overloaded constructors: an OCaml class has one constructor *)
let jinit_myCanvasEventSource_3 (jself : Obj.t) ((command_arg : string), (angle_arg : float), treeNode_arg) : unit =
  let self : myCanvasEventSource = Obj.magic jself in
        self#set_command (command_arg);
        self#set_treeNode (treeNode_arg);
        (self#setAngle (angle_arg));
  ignore self [@@warning "-26-27-32"]
let () = java_register_constructor "MyCanvasEventSource" (fun arguments -> Obj.repr (new myCanvasEventSource (Obj.obj arguments)))
let new_myCanvasEventSource_3 ((command_arg : string), (angle_arg : float), treeNode_arg) =
  jskip_myCanvasEventSource := true;
  let self = new myCanvasEventSource ((Obj.magic command_arg), (Obj.magic treeNode_arg)) in
        self#set_command (command_arg);
        self#set_treeNode (treeNode_arg);
        (self#setAngle (angle_arg));
  self [@@warning "-26-27"]
let () = java_register_constructor "MyCanvasEventSource:3" (fun arguments -> Obj.repr (new_myCanvasEventSource_3 (Obj.obj arguments)))


