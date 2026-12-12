(*
 
  AllBinary Open License Version 1 
  Copyright (c) 2026 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
*)
(* Generated Code Do Not Modify *)
(* package org.allbinary.game.input *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import java.awt.event.KeyEvent *)
(* import jsinterop.annotations.JsType *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "ABKeyEventWrapper.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "ABKeyEventWrapper.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class aBKeyEventWrapper () =
  object
    val mutable vK_ENTER : int = 0
    method vK_ENTER = vK_ENTER
    method set_vK_ENTER value' = vK_ENTER <- value'
    val mutable vK_BACK_SPACE : int = 0
    method vK_BACK_SPACE = vK_BACK_SPACE
    method set_vK_BACK_SPACE value' = vK_BACK_SPACE <- value'
    val mutable vK_TAB : int = 0
    method vK_TAB = vK_TAB
    method set_vK_TAB value' = vK_TAB <- value'
    val mutable vK_CANCEL : int = 0
    method vK_CANCEL = vK_CANCEL
    method set_vK_CANCEL value' = vK_CANCEL <- value'
    val mutable vK_CLEAR : int = 0
    method vK_CLEAR = vK_CLEAR
    method set_vK_CLEAR value' = vK_CLEAR <- value'
    val mutable vK_SHIFT : int = 0
    method vK_SHIFT = vK_SHIFT
    method set_vK_SHIFT value' = vK_SHIFT <- value'
    val mutable vK_CONTROL : int = 0
    method vK_CONTROL = vK_CONTROL
    method set_vK_CONTROL value' = vK_CONTROL <- value'
    val mutable vK_ALT : int = 0
    method vK_ALT = vK_ALT
    method set_vK_ALT value' = vK_ALT <- value'
    val mutable vK_PAUSE : int = 0
    method vK_PAUSE = vK_PAUSE
    method set_vK_PAUSE value' = vK_PAUSE <- value'
    val mutable vK_CAPS_LOCK : int = 0
    method vK_CAPS_LOCK = vK_CAPS_LOCK
    method set_vK_CAPS_LOCK value' = vK_CAPS_LOCK <- value'
    val mutable vK_ESCAPE : int = 0
    method vK_ESCAPE = vK_ESCAPE
    method set_vK_ESCAPE value' = vK_ESCAPE <- value'
    val mutable vK_SPACE : int = 0
    method vK_SPACE = vK_SPACE
    method set_vK_SPACE value' = vK_SPACE <- value'
    val mutable vK_PAGE_UP : int = 0
    method vK_PAGE_UP = vK_PAGE_UP
    method set_vK_PAGE_UP value' = vK_PAGE_UP <- value'
    val mutable vK_PAGE_DOWN : int = 0
    method vK_PAGE_DOWN = vK_PAGE_DOWN
    method set_vK_PAGE_DOWN value' = vK_PAGE_DOWN <- value'
    val mutable vK_END : int = 0
    method vK_END = vK_END
    method set_vK_END value' = vK_END <- value'
    val mutable vK_HOME : int = 0
    method vK_HOME = vK_HOME
    method set_vK_HOME value' = vK_HOME <- value'
    val mutable vK_LEFT : int = 0
    method vK_LEFT = vK_LEFT
    method set_vK_LEFT value' = vK_LEFT <- value'
    val mutable vK_UP : int = 0
    method vK_UP = vK_UP
    method set_vK_UP value' = vK_UP <- value'
    val mutable vK_RIGHT : int = 0
    method vK_RIGHT = vK_RIGHT
    method set_vK_RIGHT value' = vK_RIGHT <- value'
    val mutable vK_DOWN : int = 0
    method vK_DOWN = vK_DOWN
    method set_vK_DOWN value' = vK_DOWN <- value'
    val mutable vK_COMMA : int = 0
    method vK_COMMA = vK_COMMA
    method set_vK_COMMA value' = vK_COMMA <- value'
    val mutable vK_MINUS : int = 0
    method vK_MINUS = vK_MINUS
    method set_vK_MINUS value' = vK_MINUS <- value'
    val mutable vK_PERIOD : int = 0
    method vK_PERIOD = vK_PERIOD
    method set_vK_PERIOD value' = vK_PERIOD <- value'
    val mutable vK_SLASH : int = 0
    method vK_SLASH = vK_SLASH
    method set_vK_SLASH value' = vK_SLASH <- value'
    val mutable vK_0 : int = 0
    method vK_0 = vK_0
    method set_vK_0 value' = vK_0 <- value'
    val mutable vK_1 : int = 0
    method vK_1 = vK_1
    method set_vK_1 value' = vK_1 <- value'
    val mutable vK_2 : int = 0
    method vK_2 = vK_2
    method set_vK_2 value' = vK_2 <- value'
    val mutable vK_3 : int = 0
    method vK_3 = vK_3
    method set_vK_3 value' = vK_3 <- value'
    val mutable vK_4 : int = 0
    method vK_4 = vK_4
    method set_vK_4 value' = vK_4 <- value'
    val mutable vK_5 : int = 0
    method vK_5 = vK_5
    method set_vK_5 value' = vK_5 <- value'
    val mutable vK_6 : int = 0
    method vK_6 = vK_6
    method set_vK_6 value' = vK_6 <- value'
    val mutable vK_7 : int = 0
    method vK_7 = vK_7
    method set_vK_7 value' = vK_7 <- value'
    val mutable vK_8 : int = 0
    method vK_8 = vK_8
    method set_vK_8 value' = vK_8 <- value'
    val mutable vK_9 : int = 0
    method vK_9 = vK_9
    method set_vK_9 value' = vK_9 <- value'
    val mutable vK_SEMICOLON : int = 0
    method vK_SEMICOLON = vK_SEMICOLON
    method set_vK_SEMICOLON value' = vK_SEMICOLON <- value'
    val mutable vK_EQUALS : int = 0
    method vK_EQUALS = vK_EQUALS
    method set_vK_EQUALS value' = vK_EQUALS <- value'
    val mutable vK_A : int = 0
    method vK_A = vK_A
    method set_vK_A value' = vK_A <- value'
    val mutable vK_B : int = 0
    method vK_B = vK_B
    method set_vK_B value' = vK_B <- value'
    val mutable vK_C : int = 0
    method vK_C = vK_C
    method set_vK_C value' = vK_C <- value'
    val mutable vK_D : int = 0
    method vK_D = vK_D
    method set_vK_D value' = vK_D <- value'
    val mutable vK_E : int = 0
    method vK_E = vK_E
    method set_vK_E value' = vK_E <- value'
    val mutable vK_F : int = 0
    method vK_F = vK_F
    method set_vK_F value' = vK_F <- value'
    val mutable vK_G : int = 0
    method vK_G = vK_G
    method set_vK_G value' = vK_G <- value'
    val mutable vK_H : int = 0
    method vK_H = vK_H
    method set_vK_H value' = vK_H <- value'
    val mutable vK_I : int = 0
    method vK_I = vK_I
    method set_vK_I value' = vK_I <- value'
    val mutable vK_J : int = 0
    method vK_J = vK_J
    method set_vK_J value' = vK_J <- value'
    val mutable vK_K : int = 0
    method vK_K = vK_K
    method set_vK_K value' = vK_K <- value'
    val mutable vK_L : int = 0
    method vK_L = vK_L
    method set_vK_L value' = vK_L <- value'
    val mutable vK_M : int = 0
    method vK_M = vK_M
    method set_vK_M value' = vK_M <- value'
    val mutable vK_N : int = 0
    method vK_N = vK_N
    method set_vK_N value' = vK_N <- value'
    val mutable vK_O : int = 0
    method vK_O = vK_O
    method set_vK_O value' = vK_O <- value'
    val mutable vK_P : int = 0
    method vK_P = vK_P
    method set_vK_P value' = vK_P <- value'
    val mutable vK_Q : int = 0
    method vK_Q = vK_Q
    method set_vK_Q value' = vK_Q <- value'
    val mutable vK_R : int = 0
    method vK_R = vK_R
    method set_vK_R value' = vK_R <- value'
    val mutable vK_S : int = 0
    method vK_S = vK_S
    method set_vK_S value' = vK_S <- value'
    val mutable vK_T : int = 0
    method vK_T = vK_T
    method set_vK_T value' = vK_T <- value'
    val mutable vK_U : int = 0
    method vK_U = vK_U
    method set_vK_U value' = vK_U <- value'
    val mutable vK_V : int = 0
    method vK_V = vK_V
    method set_vK_V value' = vK_V <- value'
    val mutable vK_W : int = 0
    method vK_W = vK_W
    method set_vK_W value' = vK_W <- value'
    val mutable vK_X : int = 0
    method vK_X = vK_X
    method set_vK_X value' = vK_X <- value'
    val mutable vK_Y : int = 0
    method vK_Y = vK_Y
    method set_vK_Y value' = vK_Y <- value'
    val mutable vK_Z : int = 0
    method vK_Z = vK_Z
    method set_vK_Z value' = vK_Z <- value'
    val mutable vK_OPEN_BRACKET : int = 0
    method vK_OPEN_BRACKET = vK_OPEN_BRACKET
    method set_vK_OPEN_BRACKET value' = vK_OPEN_BRACKET <- value'
    val mutable vK_BACK_SLASH : int = 0
    method vK_BACK_SLASH = vK_BACK_SLASH
    method set_vK_BACK_SLASH value' = vK_BACK_SLASH <- value'
    val mutable vK_CLOSE_BRACKET : int = 0
    method vK_CLOSE_BRACKET = vK_CLOSE_BRACKET
    method set_vK_CLOSE_BRACKET value' = vK_CLOSE_BRACKET <- value'
    val mutable vK_NUMPAD0 : int = 0
    method vK_NUMPAD0 = vK_NUMPAD0
    method set_vK_NUMPAD0 value' = vK_NUMPAD0 <- value'
    val mutable vK_NUMPAD1 : int = 0
    method vK_NUMPAD1 = vK_NUMPAD1
    method set_vK_NUMPAD1 value' = vK_NUMPAD1 <- value'
    val mutable vK_NUMPAD2 : int = 0
    method vK_NUMPAD2 = vK_NUMPAD2
    method set_vK_NUMPAD2 value' = vK_NUMPAD2 <- value'
    val mutable vK_NUMPAD3 : int = 0
    method vK_NUMPAD3 = vK_NUMPAD3
    method set_vK_NUMPAD3 value' = vK_NUMPAD3 <- value'
    val mutable vK_NUMPAD4 : int = 0
    method vK_NUMPAD4 = vK_NUMPAD4
    method set_vK_NUMPAD4 value' = vK_NUMPAD4 <- value'
    val mutable vK_NUMPAD5 : int = 0
    method vK_NUMPAD5 = vK_NUMPAD5
    method set_vK_NUMPAD5 value' = vK_NUMPAD5 <- value'
    val mutable vK_NUMPAD6 : int = 0
    method vK_NUMPAD6 = vK_NUMPAD6
    method set_vK_NUMPAD6 value' = vK_NUMPAD6 <- value'
    val mutable vK_NUMPAD7 : int = 0
    method vK_NUMPAD7 = vK_NUMPAD7
    method set_vK_NUMPAD7 value' = vK_NUMPAD7 <- value'
    val mutable vK_NUMPAD8 : int = 0
    method vK_NUMPAD8 = vK_NUMPAD8
    method set_vK_NUMPAD8 value' = vK_NUMPAD8 <- value'
    val mutable vK_NUMPAD9 : int = 0
    method vK_NUMPAD9 = vK_NUMPAD9
    method set_vK_NUMPAD9 value' = vK_NUMPAD9 <- value'
    val mutable vK_MULTIPLY : int = 0
    method vK_MULTIPLY = vK_MULTIPLY
    method set_vK_MULTIPLY value' = vK_MULTIPLY <- value'
    val mutable vK_ADD : int = 0
    method vK_ADD = vK_ADD
    method set_vK_ADD value' = vK_ADD <- value'
    val mutable vK_SEPARATER : int = 0
    method vK_SEPARATER = vK_SEPARATER
    method set_vK_SEPARATER value' = vK_SEPARATER <- value'
    val mutable vK_SEPARATOR : int = 0
    method vK_SEPARATOR = vK_SEPARATOR
    method set_vK_SEPARATOR value' = vK_SEPARATOR <- value'
    val mutable vK_SUBTRACT : int = 0
    method vK_SUBTRACT = vK_SUBTRACT
    method set_vK_SUBTRACT value' = vK_SUBTRACT <- value'
    val mutable vK_DECIMAL : int = 0
    method vK_DECIMAL = vK_DECIMAL
    method set_vK_DECIMAL value' = vK_DECIMAL <- value'
    val mutable vK_DIVIDE : int = 0
    method vK_DIVIDE = vK_DIVIDE
    method set_vK_DIVIDE value' = vK_DIVIDE <- value'
    val mutable vK_DELETE : int = 0
    method vK_DELETE = vK_DELETE
    method set_vK_DELETE value' = vK_DELETE <- value'
    val mutable vK_NUM_LOCK : int = 0
    method vK_NUM_LOCK = vK_NUM_LOCK
    method set_vK_NUM_LOCK value' = vK_NUM_LOCK <- value'
    val mutable vK_SCROLL_LOCK : int = 0
    method vK_SCROLL_LOCK = vK_SCROLL_LOCK
    method set_vK_SCROLL_LOCK value' = vK_SCROLL_LOCK <- value'
    val mutable vK_F1 : int = 0
    method vK_F1 = vK_F1
    method set_vK_F1 value' = vK_F1 <- value'
    val mutable vK_F2 : int = 0
    method vK_F2 = vK_F2
    method set_vK_F2 value' = vK_F2 <- value'
    val mutable vK_F3 : int = 0
    method vK_F3 = vK_F3
    method set_vK_F3 value' = vK_F3 <- value'
    val mutable vK_F4 : int = 0
    method vK_F4 = vK_F4
    method set_vK_F4 value' = vK_F4 <- value'
    val mutable vK_F5 : int = 0
    method vK_F5 = vK_F5
    method set_vK_F5 value' = vK_F5 <- value'
    val mutable vK_F6 : int = 0
    method vK_F6 = vK_F6
    method set_vK_F6 value' = vK_F6 <- value'
    val mutable vK_F7 : int = 0
    method vK_F7 = vK_F7
    method set_vK_F7 value' = vK_F7 <- value'
    val mutable vK_F8 : int = 0
    method vK_F8 = vK_F8
    method set_vK_F8 value' = vK_F8 <- value'
    val mutable vK_F9 : int = 0
    method vK_F9 = vK_F9
    method set_vK_F9 value' = vK_F9 <- value'
    val mutable vK_F10 : int = 0
    method vK_F10 = vK_F10
    method set_vK_F10 value' = vK_F10 <- value'
    val mutable vK_F11 : int = 0
    method vK_F11 = vK_F11
    method set_vK_F11 value' = vK_F11 <- value'
    val mutable vK_F12 : int = 0
    method vK_F12 = vK_F12
    method set_vK_F12 value' = vK_F12 <- value'
    val mutable vK_F13 : int = 0
    method vK_F13 = vK_F13
    method set_vK_F13 value' = vK_F13 <- value'
    val mutable vK_F14 : int = 0
    method vK_F14 = vK_F14
    method set_vK_F14 value' = vK_F14 <- value'
    val mutable vK_F15 : int = 0
    method vK_F15 = vK_F15
    method set_vK_F15 value' = vK_F15 <- value'
    val mutable vK_F16 : int = 0
    method vK_F16 = vK_F16
    method set_vK_F16 value' = vK_F16 <- value'
    val mutable vK_F17 : int = 0
    method vK_F17 = vK_F17
    method set_vK_F17 value' = vK_F17 <- value'
    val mutable vK_F18 : int = 0
    method vK_F18 = vK_F18
    method set_vK_F18 value' = vK_F18 <- value'
    val mutable vK_F19 : int = 0
    method vK_F19 = vK_F19
    method set_vK_F19 value' = vK_F19 <- value'
    val mutable vK_F20 : int = 0
    method vK_F20 = vK_F20
    method set_vK_F20 value' = vK_F20 <- value'
    val mutable vK_F21 : int = 0
    method vK_F21 = vK_F21
    method set_vK_F21 value' = vK_F21 <- value'
    val mutable vK_F22 : int = 0
    method vK_F22 = vK_F22
    method set_vK_F22 value' = vK_F22 <- value'
    val mutable vK_F23 : int = 0
    method vK_F23 = vK_F23
    method set_vK_F23 value' = vK_F23 <- value'
    val mutable vK_F24 : int = 0
    method vK_F24 = vK_F24
    method set_vK_F24 value' = vK_F24 <- value'
    val mutable vK_PRINTSCREEN : int = 0
    method vK_PRINTSCREEN = vK_PRINTSCREEN
    method set_vK_PRINTSCREEN value' = vK_PRINTSCREEN <- value'
    val mutable vK_INSERT : int = 0
    method vK_INSERT = vK_INSERT
    method set_vK_INSERT value' = vK_INSERT <- value'
    val mutable vK_HELP : int = 0
    method vK_HELP = vK_HELP
    method set_vK_HELP value' = vK_HELP <- value'
    val mutable vK_META : int = 0
    method vK_META = vK_META
    method set_vK_META value' = vK_META <- value'
    val mutable vK_BACK_QUOTE : int = 0
    method vK_BACK_QUOTE = vK_BACK_QUOTE
    method set_vK_BACK_QUOTE value' = vK_BACK_QUOTE <- value'
    val mutable vK_QUOTE : int = 0
    method vK_QUOTE = vK_QUOTE
    method set_vK_QUOTE value' = vK_QUOTE <- value'
    val mutable vK_KP_UP : int = 0
    method vK_KP_UP = vK_KP_UP
    method set_vK_KP_UP value' = vK_KP_UP <- value'
    val mutable vK_KP_DOWN : int = 0
    method vK_KP_DOWN = vK_KP_DOWN
    method set_vK_KP_DOWN value' = vK_KP_DOWN <- value'
    val mutable vK_KP_LEFT : int = 0
    method vK_KP_LEFT = vK_KP_LEFT
    method set_vK_KP_LEFT value' = vK_KP_LEFT <- value'
    val mutable vK_KP_RIGHT : int = 0
    method vK_KP_RIGHT = vK_KP_RIGHT
    method set_vK_KP_RIGHT value' = vK_KP_RIGHT <- value'
    val mutable vK_DEAD_GRAVE : int = 0
    method vK_DEAD_GRAVE = vK_DEAD_GRAVE
    method set_vK_DEAD_GRAVE value' = vK_DEAD_GRAVE <- value'
    val mutable vK_DEAD_ACUTE : int = 0
    method vK_DEAD_ACUTE = vK_DEAD_ACUTE
    method set_vK_DEAD_ACUTE value' = vK_DEAD_ACUTE <- value'
    val mutable vK_DEAD_CIRCUMFLEX : int = 0
    method vK_DEAD_CIRCUMFLEX = vK_DEAD_CIRCUMFLEX
    method set_vK_DEAD_CIRCUMFLEX value' = vK_DEAD_CIRCUMFLEX <- value'
    val mutable vK_DEAD_TILDE : int = 0
    method vK_DEAD_TILDE = vK_DEAD_TILDE
    method set_vK_DEAD_TILDE value' = vK_DEAD_TILDE <- value'
    val mutable vK_DEAD_MACRON : int = 0
    method vK_DEAD_MACRON = vK_DEAD_MACRON
    method set_vK_DEAD_MACRON value' = vK_DEAD_MACRON <- value'
    val mutable vK_DEAD_BREVE : int = 0
    method vK_DEAD_BREVE = vK_DEAD_BREVE
    method set_vK_DEAD_BREVE value' = vK_DEAD_BREVE <- value'
    val mutable vK_DEAD_ABOVEDOT : int = 0
    method vK_DEAD_ABOVEDOT = vK_DEAD_ABOVEDOT
    method set_vK_DEAD_ABOVEDOT value' = vK_DEAD_ABOVEDOT <- value'
    val mutable vK_DEAD_DIAERESIS : int = 0
    method vK_DEAD_DIAERESIS = vK_DEAD_DIAERESIS
    method set_vK_DEAD_DIAERESIS value' = vK_DEAD_DIAERESIS <- value'
    val mutable vK_DEAD_ABOVERING : int = 0
    method vK_DEAD_ABOVERING = vK_DEAD_ABOVERING
    method set_vK_DEAD_ABOVERING value' = vK_DEAD_ABOVERING <- value'
    val mutable vK_DEAD_DOUBLEACUTE : int = 0
    method vK_DEAD_DOUBLEACUTE = vK_DEAD_DOUBLEACUTE
    method set_vK_DEAD_DOUBLEACUTE value' = vK_DEAD_DOUBLEACUTE <- value'
    val mutable vK_DEAD_CARON : int = 0
    method vK_DEAD_CARON = vK_DEAD_CARON
    method set_vK_DEAD_CARON value' = vK_DEAD_CARON <- value'
    val mutable vK_DEAD_CEDILLA : int = 0
    method vK_DEAD_CEDILLA = vK_DEAD_CEDILLA
    method set_vK_DEAD_CEDILLA value' = vK_DEAD_CEDILLA <- value'
    val mutable vK_DEAD_OGONEK : int = 0
    method vK_DEAD_OGONEK = vK_DEAD_OGONEK
    method set_vK_DEAD_OGONEK value' = vK_DEAD_OGONEK <- value'
    val mutable vK_DEAD_IOTA : int = 0
    method vK_DEAD_IOTA = vK_DEAD_IOTA
    method set_vK_DEAD_IOTA value' = vK_DEAD_IOTA <- value'
    val mutable vK_DEAD_VOICED_SOUND : int = 0
    method vK_DEAD_VOICED_SOUND = vK_DEAD_VOICED_SOUND
    method set_vK_DEAD_VOICED_SOUND value' = vK_DEAD_VOICED_SOUND <- value'
    val mutable vK_DEAD_SEMIVOICED_SOUND : int = 0
    method vK_DEAD_SEMIVOICED_SOUND = vK_DEAD_SEMIVOICED_SOUND
    method set_vK_DEAD_SEMIVOICED_SOUND value' = vK_DEAD_SEMIVOICED_SOUND <- value'
    val mutable vK_AMPERSAND : int = 0
    method vK_AMPERSAND = vK_AMPERSAND
    method set_vK_AMPERSAND value' = vK_AMPERSAND <- value'
    val mutable vK_ASTERISK : int = 0
    method vK_ASTERISK = vK_ASTERISK
    method set_vK_ASTERISK value' = vK_ASTERISK <- value'
    val mutable vK_QUOTEDBL : int = 0
    method vK_QUOTEDBL = vK_QUOTEDBL
    method set_vK_QUOTEDBL value' = vK_QUOTEDBL <- value'
    val mutable vK_LESS : int = 0
    method vK_LESS = vK_LESS
    method set_vK_LESS value' = vK_LESS <- value'
    val mutable vK_GREATER : int = 0
    method vK_GREATER = vK_GREATER
    method set_vK_GREATER value' = vK_GREATER <- value'
    val mutable vK_BRACELEFT : int = 0
    method vK_BRACELEFT = vK_BRACELEFT
    method set_vK_BRACELEFT value' = vK_BRACELEFT <- value'
    val mutable vK_BRACERIGHT : int = 0
    method vK_BRACERIGHT = vK_BRACERIGHT
    method set_vK_BRACERIGHT value' = vK_BRACERIGHT <- value'
    val mutable vK_AT : int = 0
    method vK_AT = vK_AT
    method set_vK_AT value' = vK_AT <- value'
    val mutable vK_COLON : int = 0
    method vK_COLON = vK_COLON
    method set_vK_COLON value' = vK_COLON <- value'
    val mutable vK_CIRCUMFLEX : int = 0
    method vK_CIRCUMFLEX = vK_CIRCUMFLEX
    method set_vK_CIRCUMFLEX value' = vK_CIRCUMFLEX <- value'
    val mutable vK_DOLLAR : int = 0
    method vK_DOLLAR = vK_DOLLAR
    method set_vK_DOLLAR value' = vK_DOLLAR <- value'
    val mutable vK_EURO_SIGN : int = 0
    method vK_EURO_SIGN = vK_EURO_SIGN
    method set_vK_EURO_SIGN value' = vK_EURO_SIGN <- value'
    val mutable vK_EXCLAMATION_MARK : int = 0
    method vK_EXCLAMATION_MARK = vK_EXCLAMATION_MARK
    method set_vK_EXCLAMATION_MARK value' = vK_EXCLAMATION_MARK <- value'
    val mutable vK_INVERTED_EXCLAMATION_MARK : int = 0
    method vK_INVERTED_EXCLAMATION_MARK = vK_INVERTED_EXCLAMATION_MARK
    method set_vK_INVERTED_EXCLAMATION_MARK value' = vK_INVERTED_EXCLAMATION_MARK <- value'
    val mutable vK_LEFT_PARENTHESIS : int = 0
    method vK_LEFT_PARENTHESIS = vK_LEFT_PARENTHESIS
    method set_vK_LEFT_PARENTHESIS value' = vK_LEFT_PARENTHESIS <- value'
    val mutable vK_NUMBER_SIGN : int = 0
    method vK_NUMBER_SIGN = vK_NUMBER_SIGN
    method set_vK_NUMBER_SIGN value' = vK_NUMBER_SIGN <- value'
    val mutable vK_PLUS : int = 0
    method vK_PLUS = vK_PLUS
    method set_vK_PLUS value' = vK_PLUS <- value'
    val mutable vK_RIGHT_PARENTHESIS : int = 0
    method vK_RIGHT_PARENTHESIS = vK_RIGHT_PARENTHESIS
    method set_vK_RIGHT_PARENTHESIS value' = vK_RIGHT_PARENTHESIS <- value'
    val mutable vK_UNDERSCORE : int = 0
    method vK_UNDERSCORE = vK_UNDERSCORE
    method set_vK_UNDERSCORE value' = vK_UNDERSCORE <- value'
    val mutable vK_WINDOWS : int = 0
    method vK_WINDOWS = vK_WINDOWS
    method set_vK_WINDOWS value' = vK_WINDOWS <- value'
    val mutable vK_CONTEXT_MENU : int = 0
    method vK_CONTEXT_MENU = vK_CONTEXT_MENU
    method set_vK_CONTEXT_MENU value' = vK_CONTEXT_MENU <- value'
    val mutable vK_FINAL : int = 0
    method vK_FINAL = vK_FINAL
    method set_vK_FINAL value' = vK_FINAL <- value'
    val mutable vK_CONVERT : int = 0
    method vK_CONVERT = vK_CONVERT
    method set_vK_CONVERT value' = vK_CONVERT <- value'
    val mutable vK_NONCONVERT : int = 0
    method vK_NONCONVERT = vK_NONCONVERT
    method set_vK_NONCONVERT value' = vK_NONCONVERT <- value'
    val mutable vK_ACCEPT : int = 0
    method vK_ACCEPT = vK_ACCEPT
    method set_vK_ACCEPT value' = vK_ACCEPT <- value'
    val mutable vK_MODECHANGE : int = 0
    method vK_MODECHANGE = vK_MODECHANGE
    method set_vK_MODECHANGE value' = vK_MODECHANGE <- value'
    val mutable vK_KANA : int = 0
    method vK_KANA = vK_KANA
    method set_vK_KANA value' = vK_KANA <- value'
    val mutable vK_KANJI : int = 0
    method vK_KANJI = vK_KANJI
    method set_vK_KANJI value' = vK_KANJI <- value'
    val mutable vK_ALPHANUMERIC : int = 0
    method vK_ALPHANUMERIC = vK_ALPHANUMERIC
    method set_vK_ALPHANUMERIC value' = vK_ALPHANUMERIC <- value'
    val mutable vK_KATAKANA : int = 0
    method vK_KATAKANA = vK_KATAKANA
    method set_vK_KATAKANA value' = vK_KATAKANA <- value'
    val mutable vK_HIRAGANA : int = 0
    method vK_HIRAGANA = vK_HIRAGANA
    method set_vK_HIRAGANA value' = vK_HIRAGANA <- value'
    val mutable vK_FULL_WIDTH : int = 0
    method vK_FULL_WIDTH = vK_FULL_WIDTH
    method set_vK_FULL_WIDTH value' = vK_FULL_WIDTH <- value'
    val mutable vK_HALF_WIDTH : int = 0
    method vK_HALF_WIDTH = vK_HALF_WIDTH
    method set_vK_HALF_WIDTH value' = vK_HALF_WIDTH <- value'
    val mutable vK_ROMAN_CHARACTERS : int = 0
    method vK_ROMAN_CHARACTERS = vK_ROMAN_CHARACTERS
    method set_vK_ROMAN_CHARACTERS value' = vK_ROMAN_CHARACTERS <- value'
    val mutable vK_ALL_CANDIDATES : int = 0
    method vK_ALL_CANDIDATES = vK_ALL_CANDIDATES
    method set_vK_ALL_CANDIDATES value' = vK_ALL_CANDIDATES <- value'
    val mutable vK_PREVIOUS_CANDIDATE : int = 0
    method vK_PREVIOUS_CANDIDATE = vK_PREVIOUS_CANDIDATE
    method set_vK_PREVIOUS_CANDIDATE value' = vK_PREVIOUS_CANDIDATE <- value'
    val mutable vK_CODE_INPUT : int = 0
    method vK_CODE_INPUT = vK_CODE_INPUT
    method set_vK_CODE_INPUT value' = vK_CODE_INPUT <- value'
    val mutable vK_JAPANESE_KATAKANA : int = 0
    method vK_JAPANESE_KATAKANA = vK_JAPANESE_KATAKANA
    method set_vK_JAPANESE_KATAKANA value' = vK_JAPANESE_KATAKANA <- value'
    val mutable vK_JAPANESE_HIRAGANA : int = 0
    method vK_JAPANESE_HIRAGANA = vK_JAPANESE_HIRAGANA
    method set_vK_JAPANESE_HIRAGANA value' = vK_JAPANESE_HIRAGANA <- value'
    val mutable vK_JAPANESE_ROMAN : int = 0
    method vK_JAPANESE_ROMAN = vK_JAPANESE_ROMAN
    method set_vK_JAPANESE_ROMAN value' = vK_JAPANESE_ROMAN <- value'
    val mutable vK_KANA_LOCK : int = 0
    method vK_KANA_LOCK = vK_KANA_LOCK
    method set_vK_KANA_LOCK value' = vK_KANA_LOCK <- value'
    val mutable vK_INPUT_METHOD_ON_OFF : int = 0
    method vK_INPUT_METHOD_ON_OFF = vK_INPUT_METHOD_ON_OFF
    method set_vK_INPUT_METHOD_ON_OFF value' = vK_INPUT_METHOD_ON_OFF <- value'
    val mutable vK_CUT : int = 0
    method vK_CUT = vK_CUT
    method set_vK_CUT value' = vK_CUT <- value'
    val mutable vK_COPY : int = 0
    method vK_COPY = vK_COPY
    method set_vK_COPY value' = vK_COPY <- value'
    val mutable vK_PASTE : int = 0
    method vK_PASTE = vK_PASTE
    method set_vK_PASTE value' = vK_PASTE <- value'
    val mutable vK_UNDO : int = 0
    method vK_UNDO = vK_UNDO
    method set_vK_UNDO value' = vK_UNDO <- value'
    val mutable vK_AGAIN : int = 0
    method vK_AGAIN = vK_AGAIN
    method set_vK_AGAIN value' = vK_AGAIN <- value'
    val mutable vK_FIND : int = 0
    method vK_FIND = vK_FIND
    method set_vK_FIND value' = vK_FIND <- value'
    val mutable vK_PROPS : int = 0
    method vK_PROPS = vK_PROPS
    method set_vK_PROPS value' = vK_PROPS <- value'
    val mutable vK_STOP : int = 0
    method vK_STOP = vK_STOP
    method set_vK_STOP value' = vK_STOP <- value'
    val mutable vK_COMPOSE : int = 0
    method vK_COMPOSE = vK_COMPOSE
    method set_vK_COMPOSE value' = vK_COMPOSE <- value'
    val mutable vK_ALT_GRAPH : int = 0
    method vK_ALT_GRAPH = vK_ALT_GRAPH
    method set_vK_ALT_GRAPH value' = vK_ALT_GRAPH <- value'
    val mutable vK_BEGIN : int = 0
    method vK_BEGIN = vK_BEGIN
    method set_vK_BEGIN value' = vK_BEGIN <- value'
    val mutable vK_UNDEFINED : int = 0
    method vK_UNDEFINED = vK_UNDEFINED
    method set_vK_UNDEFINED value' = vK_UNDEFINED <- value'

    initializer
      begin
        vK_ENTER <- (KeyEvent.get_vK_ENTER ());
        vK_BACK_SPACE <- (KeyEvent.get_vK_BACK_SPACE ());
        vK_TAB <- (KeyEvent.get_vK_TAB ());
        vK_CANCEL <- (KeyEvent.get_vK_CANCEL ());
        vK_CLEAR <- (KeyEvent.get_vK_CLEAR ());
        vK_SHIFT <- (KeyEvent.get_vK_SHIFT ());
        vK_CONTROL <- (KeyEvent.get_vK_CONTROL ());
        vK_ALT <- (KeyEvent.get_vK_ALT ());
        vK_PAUSE <- (KeyEvent.get_vK_PAUSE ());
        vK_CAPS_LOCK <- (KeyEvent.get_vK_CAPS_LOCK ());
        vK_ESCAPE <- (KeyEvent.get_vK_ESCAPE ());
        vK_SPACE <- (KeyEvent.get_vK_SPACE ());
        vK_PAGE_UP <- (KeyEvent.get_vK_PAGE_UP ());
        vK_PAGE_DOWN <- (KeyEvent.get_vK_PAGE_DOWN ());
        vK_END <- (KeyEvent.get_vK_END ());
        vK_HOME <- (KeyEvent.get_vK_HOME ());
        vK_LEFT <- (KeyEvent.get_vK_LEFT ());
        vK_UP <- (KeyEvent.get_vK_UP ());
        vK_RIGHT <- (KeyEvent.get_vK_RIGHT ());
        vK_DOWN <- (KeyEvent.get_vK_DOWN ());
        vK_COMMA <- (KeyEvent.get_vK_COMMA ());
        vK_MINUS <- (KeyEvent.get_vK_MINUS ());
        vK_PERIOD <- (KeyEvent.get_vK_PERIOD ());
        vK_SLASH <- (KeyEvent.get_vK_SLASH ());
        vK_0 <- (KeyEvent.get_vK_0 ());
        vK_1 <- (KeyEvent.get_vK_1 ());
        vK_2 <- (KeyEvent.get_vK_2 ());
        vK_3 <- (KeyEvent.get_vK_3 ());
        vK_4 <- (KeyEvent.get_vK_4 ());
        vK_5 <- (KeyEvent.get_vK_5 ());
        vK_6 <- (KeyEvent.get_vK_6 ());
        vK_7 <- (KeyEvent.get_vK_7 ());
        vK_8 <- (KeyEvent.get_vK_8 ());
        vK_9 <- (KeyEvent.get_vK_9 ());
        vK_SEMICOLON <- (KeyEvent.get_vK_SEMICOLON ());
        vK_EQUALS <- (KeyEvent.get_vK_EQUALS ());
        vK_A <- (KeyEvent.get_vK_A ());
        vK_B <- (KeyEvent.get_vK_B ());
        vK_C <- (KeyEvent.get_vK_C ());
        vK_D <- (KeyEvent.get_vK_D ());
        vK_E <- (KeyEvent.get_vK_E ());
        vK_F <- (KeyEvent.get_vK_F ());
        vK_G <- (KeyEvent.get_vK_G ());
        vK_H <- (KeyEvent.get_vK_H ());
        vK_I <- (KeyEvent.get_vK_I ());
        vK_J <- (KeyEvent.get_vK_J ());
        vK_K <- (KeyEvent.get_vK_K ());
        vK_L <- (KeyEvent.get_vK_L ());
        vK_M <- (KeyEvent.get_vK_M ());
        vK_N <- (KeyEvent.get_vK_N ());
        vK_O <- (KeyEvent.get_vK_O ());
        vK_P <- (KeyEvent.get_vK_P ());
        vK_Q <- (KeyEvent.get_vK_Q ());
        vK_R <- (KeyEvent.get_vK_R ());
        vK_S <- (KeyEvent.get_vK_S ());
        vK_T <- (KeyEvent.get_vK_T ());
        vK_U <- (KeyEvent.get_vK_U ());
        vK_V <- (KeyEvent.get_vK_V ());
        vK_W <- (KeyEvent.get_vK_W ());
        vK_X <- (KeyEvent.get_vK_X ());
        vK_Y <- (KeyEvent.get_vK_Y ());
        vK_Z <- (KeyEvent.get_vK_Z ());
        vK_OPEN_BRACKET <- (KeyEvent.get_vK_OPEN_BRACKET ());
        vK_BACK_SLASH <- (KeyEvent.get_vK_BACK_SLASH ());
        vK_CLOSE_BRACKET <- (KeyEvent.get_vK_CLOSE_BRACKET ());
        vK_NUMPAD0 <- (KeyEvent.get_vK_NUMPAD0 ());
        vK_NUMPAD1 <- (KeyEvent.get_vK_NUMPAD1 ());
        vK_NUMPAD2 <- (KeyEvent.get_vK_NUMPAD2 ());
        vK_NUMPAD3 <- (KeyEvent.get_vK_NUMPAD3 ());
        vK_NUMPAD4 <- (KeyEvent.get_vK_NUMPAD4 ());
        vK_NUMPAD5 <- (KeyEvent.get_vK_NUMPAD5 ());
        vK_NUMPAD6 <- (KeyEvent.get_vK_NUMPAD6 ());
        vK_NUMPAD7 <- (KeyEvent.get_vK_NUMPAD7 ());
        vK_NUMPAD8 <- (KeyEvent.get_vK_NUMPAD8 ());
        vK_NUMPAD9 <- (KeyEvent.get_vK_NUMPAD9 ());
        vK_MULTIPLY <- (KeyEvent.get_vK_MULTIPLY ());
        vK_ADD <- (KeyEvent.get_vK_ADD ());
        vK_SEPARATER <- (KeyEvent.get_vK_SEPARATER ());
        vK_SEPARATOR <- (KeyEvent.get_vK_SEPARATOR ());
        vK_SUBTRACT <- (KeyEvent.get_vK_SUBTRACT ());
        vK_DECIMAL <- (KeyEvent.get_vK_DECIMAL ());
        vK_DIVIDE <- (KeyEvent.get_vK_DIVIDE ());
        vK_DELETE <- (KeyEvent.get_vK_DELETE ());
        vK_NUM_LOCK <- (KeyEvent.get_vK_NUM_LOCK ());
        vK_SCROLL_LOCK <- (KeyEvent.get_vK_SCROLL_LOCK ());
        vK_F1 <- (KeyEvent.get_vK_F1 ());
        vK_F2 <- (KeyEvent.get_vK_F2 ());
        vK_F3 <- (KeyEvent.get_vK_F3 ());
        vK_F4 <- (KeyEvent.get_vK_F4 ());
        vK_F5 <- (KeyEvent.get_vK_F5 ());
        vK_F6 <- (KeyEvent.get_vK_F6 ());
        vK_F7 <- (KeyEvent.get_vK_F7 ());
        vK_F8 <- (KeyEvent.get_vK_F8 ());
        vK_F9 <- (KeyEvent.get_vK_F9 ());
        vK_F10 <- (KeyEvent.get_vK_F10 ());
        vK_F11 <- (KeyEvent.get_vK_F11 ());
        vK_F12 <- (KeyEvent.get_vK_F12 ());
        vK_F13 <- (KeyEvent.get_vK_F13 ());
        vK_F14 <- (KeyEvent.get_vK_F14 ());
        vK_F15 <- (KeyEvent.get_vK_F15 ());
        vK_F16 <- (KeyEvent.get_vK_F16 ());
        vK_F17 <- (KeyEvent.get_vK_F17 ());
        vK_F18 <- (KeyEvent.get_vK_F18 ());
        vK_F19 <- (KeyEvent.get_vK_F19 ());
        vK_F20 <- (KeyEvent.get_vK_F20 ());
        vK_F21 <- (KeyEvent.get_vK_F21 ());
        vK_F22 <- (KeyEvent.get_vK_F22 ());
        vK_F23 <- (KeyEvent.get_vK_F23 ());
        vK_F24 <- (KeyEvent.get_vK_F24 ());
        vK_PRINTSCREEN <- (KeyEvent.get_vK_PRINTSCREEN ());
        vK_INSERT <- (KeyEvent.get_vK_INSERT ());
        vK_HELP <- (KeyEvent.get_vK_HELP ());
        vK_META <- (KeyEvent.get_vK_META ());
        vK_BACK_QUOTE <- (KeyEvent.get_vK_BACK_QUOTE ());
        vK_QUOTE <- (KeyEvent.get_vK_QUOTE ());
        vK_KP_UP <- (KeyEvent.get_vK_KP_UP ());
        vK_KP_DOWN <- (KeyEvent.get_vK_KP_DOWN ());
        vK_KP_LEFT <- (KeyEvent.get_vK_KP_LEFT ());
        vK_KP_RIGHT <- (KeyEvent.get_vK_KP_RIGHT ());
        vK_DEAD_GRAVE <- (KeyEvent.get_vK_DEAD_GRAVE ());
        vK_DEAD_ACUTE <- (KeyEvent.get_vK_DEAD_ACUTE ());
        vK_DEAD_CIRCUMFLEX <- (KeyEvent.get_vK_DEAD_CIRCUMFLEX ());
        vK_DEAD_TILDE <- (KeyEvent.get_vK_DEAD_TILDE ());
        vK_DEAD_MACRON <- (KeyEvent.get_vK_DEAD_MACRON ());
        vK_DEAD_BREVE <- (KeyEvent.get_vK_DEAD_BREVE ());
        vK_DEAD_ABOVEDOT <- (KeyEvent.get_vK_DEAD_ABOVEDOT ());
        vK_DEAD_DIAERESIS <- (KeyEvent.get_vK_DEAD_DIAERESIS ());
        vK_DEAD_ABOVERING <- (KeyEvent.get_vK_DEAD_ABOVERING ());
        vK_DEAD_DOUBLEACUTE <- (KeyEvent.get_vK_DEAD_DOUBLEACUTE ());
        vK_DEAD_CARON <- (KeyEvent.get_vK_DEAD_CARON ());
        vK_DEAD_CEDILLA <- (KeyEvent.get_vK_DEAD_CEDILLA ());
        vK_DEAD_OGONEK <- (KeyEvent.get_vK_DEAD_OGONEK ());
        vK_DEAD_IOTA <- (KeyEvent.get_vK_DEAD_IOTA ());
        vK_DEAD_VOICED_SOUND <- (KeyEvent.get_vK_DEAD_VOICED_SOUND ());
        vK_DEAD_SEMIVOICED_SOUND <- (KeyEvent.get_vK_DEAD_SEMIVOICED_SOUND ());
        vK_AMPERSAND <- (KeyEvent.get_vK_AMPERSAND ());
        vK_ASTERISK <- (KeyEvent.get_vK_ASTERISK ());
        vK_QUOTEDBL <- (KeyEvent.get_vK_QUOTEDBL ());
        vK_LESS <- (KeyEvent.get_vK_LESS ());
        vK_GREATER <- (KeyEvent.get_vK_GREATER ());
        vK_BRACELEFT <- (KeyEvent.get_vK_BRACELEFT ());
        vK_BRACERIGHT <- (KeyEvent.get_vK_BRACERIGHT ());
        vK_AT <- (KeyEvent.get_vK_AT ());
        vK_COLON <- (KeyEvent.get_vK_COLON ());
        vK_CIRCUMFLEX <- (KeyEvent.get_vK_CIRCUMFLEX ());
        vK_DOLLAR <- (KeyEvent.get_vK_DOLLAR ());
        vK_EURO_SIGN <- (KeyEvent.get_vK_EURO_SIGN ());
        vK_EXCLAMATION_MARK <- (KeyEvent.get_vK_EXCLAMATION_MARK ());
        vK_INVERTED_EXCLAMATION_MARK <- (KeyEvent.get_vK_INVERTED_EXCLAMATION_MARK ());
        vK_LEFT_PARENTHESIS <- (KeyEvent.get_vK_LEFT_PARENTHESIS ());
        vK_NUMBER_SIGN <- (KeyEvent.get_vK_NUMBER_SIGN ());
        vK_PLUS <- (KeyEvent.get_vK_PLUS ());
        vK_RIGHT_PARENTHESIS <- (KeyEvent.get_vK_RIGHT_PARENTHESIS ());
        vK_UNDERSCORE <- (KeyEvent.get_vK_UNDERSCORE ());
        vK_WINDOWS <- (KeyEvent.get_vK_WINDOWS ());
        vK_CONTEXT_MENU <- (KeyEvent.get_vK_CONTEXT_MENU ());
        vK_FINAL <- (KeyEvent.get_vK_FINAL ());
        vK_CONVERT <- (KeyEvent.get_vK_CONVERT ());
        vK_NONCONVERT <- (KeyEvent.get_vK_NONCONVERT ());
        vK_ACCEPT <- (KeyEvent.get_vK_ACCEPT ());
        vK_MODECHANGE <- (KeyEvent.get_vK_MODECHANGE ());
        vK_KANA <- (KeyEvent.get_vK_KANA ());
        vK_KANJI <- (KeyEvent.get_vK_KANJI ());
        vK_ALPHANUMERIC <- (KeyEvent.get_vK_ALPHANUMERIC ());
        vK_KATAKANA <- (KeyEvent.get_vK_KATAKANA ());
        vK_HIRAGANA <- (KeyEvent.get_vK_HIRAGANA ());
        vK_FULL_WIDTH <- (KeyEvent.get_vK_FULL_WIDTH ());
        vK_HALF_WIDTH <- (KeyEvent.get_vK_HALF_WIDTH ());
        vK_ROMAN_CHARACTERS <- (KeyEvent.get_vK_ROMAN_CHARACTERS ());
        vK_ALL_CANDIDATES <- (KeyEvent.get_vK_ALL_CANDIDATES ());
        vK_PREVIOUS_CANDIDATE <- (KeyEvent.get_vK_PREVIOUS_CANDIDATE ());
        vK_CODE_INPUT <- (KeyEvent.get_vK_CODE_INPUT ());
        vK_JAPANESE_KATAKANA <- (KeyEvent.get_vK_JAPANESE_KATAKANA ());
        vK_JAPANESE_HIRAGANA <- (KeyEvent.get_vK_JAPANESE_HIRAGANA ());
        vK_JAPANESE_ROMAN <- (KeyEvent.get_vK_JAPANESE_ROMAN ());
        vK_KANA_LOCK <- (KeyEvent.get_vK_KANA_LOCK ());
        vK_INPUT_METHOD_ON_OFF <- (KeyEvent.get_vK_INPUT_METHOD_ON_OFF ());
        vK_CUT <- (KeyEvent.get_vK_CUT ());
        vK_COPY <- (KeyEvent.get_vK_COPY ());
        vK_PASTE <- (KeyEvent.get_vK_PASTE ());
        vK_UNDO <- (KeyEvent.get_vK_UNDO ());
        vK_AGAIN <- (KeyEvent.get_vK_AGAIN ());
        vK_FIND <- (KeyEvent.get_vK_FIND ());
        vK_PROPS <- (KeyEvent.get_vK_PROPS ());
        vK_STOP <- (KeyEvent.get_vK_STOP ());
        vK_COMPOSE <- (KeyEvent.get_vK_COMPOSE ());
        vK_ALT_GRAPH <- (KeyEvent.get_vK_ALT_GRAPH ());
        vK_BEGIN <- (KeyEvent.get_vK_BEGIN ());
        vK_UNDEFINED <- (KeyEvent.get_vK_UNDEFINED ());
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.game.input.ABKeyEventWrapper"
  end
let () = java_register_constructor "ABKeyEventWrapper" (fun arguments -> Obj.repr (new aBKeyEventWrapper (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "ABKeyEventWrapper.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new aBKeyEventWrapper ())))


