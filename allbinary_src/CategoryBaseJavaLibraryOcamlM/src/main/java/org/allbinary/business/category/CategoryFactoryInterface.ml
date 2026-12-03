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
(* package org.allbinary.business.category *)

open Allbinary_java [@@warning "-33"]
(* import java.util.HashMap *)
(* import org.allbinary.logic.io.path.AbPath *)
(* import org.w3c.dom.Node *)

class virtual categoryFactoryInterface =
  object
    method virtual getRootInstance : 'return . unit -> 'return
    method virtual getRootInstance_j0 : 'return . unit -> 'return
    method virtual getRootInstance_j1 : 'any1 'return . 'any1 -> 'return
    method virtual getRootInstanceFromNode : 'any1 'return . 'any1 -> 'return
    method virtual getInstance : 'any1 'any2 'return . 'any1 * 'any2 * string -> 'return
    method virtual getInstance_j3_CategoryInterface_CategoryInterface_String : 'any1 'any2 'return . 'any1 * 'any2 * string -> 'return
    method virtual getInstance_j3_CategoryInterface_CategoryInterface_Node : 'any1 'any2 'any3 'return . 'any1 * 'any2 * 'any3 -> 'return
    method virtual getInstance_j3_CategoryInterface_CategoryInterface_HashMap : 'any1 'any2 'return . 'any1 * 'any2 * java_hash_map -> 'return
  end


