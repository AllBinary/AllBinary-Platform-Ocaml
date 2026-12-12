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
(* package org.allbinary.input.automation.actions.script.condition *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.data.tree.dom.DomSearchHelper *)
(* import org.w3c.dom.Node *)

class profileActionScriptConditionFactory () =
  object
    

    initializer
      begin
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.input.automation.actions.script.condition.ProfileActionScriptConditionFactory"
  end
let () = java_register_constructor "ProfileActionScriptConditionFactory" (fun arguments -> Obj.repr (new profileActionScriptConditionFactory (Obj.obj arguments)))

let getInstance : 'any1 'return. 'any1 -> 'return = fun (node) ->
        let node = Obj.repr node in
        begin
        let profileActionScriptConditionInterface : ProfileActionScriptConditionInterface.profileActionScriptConditionInterface ref = ref (((Obj.magic 0) :> ProfileActionScriptConditionInterface.profileActionScriptConditionInterface)) in ();
        if ((Obj.repr ((DomSearchHelper.getNodeNoThrow ((ColorAtActionScriptConditionData.get_nAME ()), ((Obj.magic node)#getChildNodes ()))))) != (Obj.repr ((Obj.magic 0)))) then begin
            profileActionScriptConditionInterface := ((Obj.obj (java_new "ColorAtActionScriptCondition:1" (Obj.repr ((Obj.magic node))))) :> ProfileActionScriptConditionInterface.profileActionScriptConditionInterface)
        end else if ((Obj.repr ((DomSearchHelper.getNodeNoThrow ((TimeIntervalActionScriptConditionData.get_nAME ()), ((Obj.magic node)#getChildNodes ()))))) != (Obj.repr ((Obj.magic 0)))) then begin
            profileActionScriptConditionInterface := ((Obj.obj (java_new "TimeIntervalActionScriptCondition:1" (Obj.repr ((Obj.magic node))))) :> ProfileActionScriptConditionInterface.profileActionScriptConditionInterface)
        end else if ((Obj.repr ((DomSearchHelper.getNodeNoThrow ((AlwaysActionScriptConditionData.get_nAME ()), ((Obj.magic node)#getChildNodes ()))))) != (Obj.repr ((Obj.magic 0)))) then begin
            profileActionScriptConditionInterface := ((Obj.obj (java_new "AlwaysActionScriptCondition:1" (Obj.repr ((Obj.magic node))))) :> ProfileActionScriptConditionInterface.profileActionScriptConditionInterface)
        end;
        (Obj.magic (!profileActionScriptConditionInterface))
        end [@@warning "-20"]
let () = java_register_static "ProfileActionScriptConditionFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))


