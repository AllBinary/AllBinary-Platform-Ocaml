(*
 
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
*)
(* Generated Code Do Not Modify *)
(* package org.allbinary.android.activity *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import android.view.View *)

let nULL_KEY_INPUT_VIEW_COMPOSITE_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_nULL_KEY_INPUT_VIEW_COMPOSITE : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !nULL_KEY_INPUT_VIEW_COMPOSITE_cell with Lazy.Undefined -> java_null)
let set_nULL_KEY_INPUT_VIEW_COMPOSITE value' = nULL_KEY_INPUT_VIEW_COMPOSITE_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "NullKeyInputViewComposite.get_nULL_KEY_INPUT_VIEW_COMPOSITE" (fun _ -> Obj.repr (get_nULL_KEY_INPUT_VIEW_COMPOSITE ()))
let () = java_register_static "NullKeyInputViewComposite.set_nULL_KEY_INPUT_VIEW_COMPOSITE" (fun value' -> set_nULL_KEY_INPUT_VIEW_COMPOSITE value'; Obj.repr ())
class nullKeyInputViewComposite () =
  object
    

    method setKeyInputView : 'any1. 'any1 -> unit = fun (_keyInputView) ->
        begin
        ()
        end [@@warning "-20"]
    

    method getRootView : 'return. unit -> 'return = fun () ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method getView : 'return. unit -> 'return = fun () ->
        begin
        raise (Allbinary_java_exception.java_exception "RuntimeException" (Obj.repr (())))
        end
    

    method runOnUiThread ((_action : java_runnable)) : unit =
        begin
        ()
        end

    initializer
      begin
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.android.activity.NullKeyInputViewComposite"
  end
let () = java_register_constructor "NullKeyInputViewComposite" (fun arguments -> Obj.repr (new nullKeyInputViewComposite (Obj.obj arguments)))

let () = nULL_KEY_INPUT_VIEW_COMPOSITE_cell := lazy (Obj.repr ((new nullKeyInputViewComposite ())))


