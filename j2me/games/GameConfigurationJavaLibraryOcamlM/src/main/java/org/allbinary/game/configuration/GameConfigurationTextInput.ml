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
(* package org.allbinary.game.configuration *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import javax.microedition.lcdui.TextField *)
(* import org.allbinary.logic.StdUtil *)
(* import org.allbinary.logic.string.StringUtil *)
(* import org.allbinary.util.ABHashtable *)

let hashtable_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_hashtable : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !hashtable_cell with Lazy.Undefined -> java_null)
let set_hashtable value' = hashtable_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "GameConfigurationTextInput.get_hashtable" (fun _ -> Obj.repr (get_hashtable ()))
let () = java_register_static "GameConfigurationTextInput.set_hashtable" (fun value' -> set_hashtable value'; Obj.repr ())
let sIMULATOR_IP_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_sIMULATOR_IP : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !sIMULATOR_IP_cell with Lazy.Undefined -> java_null)
let set_sIMULATOR_IP value' = sIMULATOR_IP_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "GameConfigurationTextInput.get_sIMULATOR_IP" (fun _ -> Obj.repr (get_sIMULATOR_IP ()))
let () = java_register_static "GameConfigurationTextInput.set_sIMULATOR_IP" (fun value' -> set_sIMULATOR_IP value'; Obj.repr ())
let sIMULATOR_PORT_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_sIMULATOR_PORT : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !sIMULATOR_PORT_cell with Lazy.Undefined -> java_null)
let set_sIMULATOR_PORT value' = sIMULATOR_PORT_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "GameConfigurationTextInput.get_sIMULATOR_PORT" (fun _ -> Obj.repr (get_sIMULATOR_PORT ()))
let () = java_register_static "GameConfigurationTextInput.set_sIMULATOR_PORT" (fun value' -> set_sIMULATOR_PORT value'; Obj.repr ())
class gameConfigurationTextInput ((label_arg : string), (text_arg : string)) =
  object (self)
    val mutable label : string = ""
    method label = label
    method set_label value' = label <- value'
    val mutable text : string = ""
    method text = text
    method set_text value' = text <- value'
    
    

    method setText ((text_arg : string)) : unit =
        begin
        text <- text_arg
        end
    

    method getText () : string =
        begin
        text
        end
    

    method setLabel ((label_arg : string)) : unit =
        begin
        label <- label_arg
        end
    

    method getLabel () : string =
        begin
        label
        end

    initializer
      begin
        label <- (StringUtil.getInstance ())#eMPTY_STRING;
        text <- (StringUtil.getInstance ())#eMPTY_STRING;
        ();
        (self#setText (text_arg));
        (self#setLabel (label_arg));
        ignore ((Obj.magic (get_hashtable ()))#put ((self#getLabel ()), (Obj.magic self)))
      end
    method jvmBinaryClassName () = "org.allbinary.game.configuration.GameConfigurationTextInput"
  end
let () = java_register_constructor "GameConfigurationTextInput" (fun arguments -> Obj.repr (new gameConfigurationTextInput (Obj.obj arguments)))

let update : 'any1. 'any1 -> unit = fun (textField) ->
        let textField = Obj.repr textField in
        begin
        let anyType : Obj.t ref = ref ((Obj.repr (Obj.magic ((Obj.magic textField)#getLabel ())))) in ();
        let gameConfigurationTextInput : Obj.t ref = ref ((Obj.repr (Obj.magic ((Obj.magic (get_hashtable ()))#get (!anyType))))) in ();
        ignore ((Obj.magic (!gameConfigurationTextInput))#setText (((Obj.magic textField)#getString ())))
        end [@@warning "-20"]

and getHashtable : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_hashtable ()))))
        end
let () = java_register_static "GameConfigurationTextInput.update" (fun arguments -> Obj.repr (update (Obj.obj arguments)))
let () = java_register_static "GameConfigurationTextInput.getHashtable" (fun arguments -> Obj.repr (getHashtable (Obj.obj arguments)))

let () = hashtable_cell := lazy (Obj.repr (((Obj.magic (Allbinary_java_null.java_non_null "StdUtil.getInstance" (java_call_static "StdUtil.getInstance" (Obj.repr ()))))#createHashtable ())))

let () = sIMULATOR_IP_cell := lazy (Obj.repr ((new gameConfigurationTextInput ("IP: ", "192.168.1.3"))))

let () = sIMULATOR_PORT_cell := lazy (Obj.repr ((new gameConfigurationTextInput ("Port: ", "8010"))))


