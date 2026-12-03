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
(* package org.allbinary.data.tables.advertisement.areas *)

open Allbinary_java [@@warning "-33"]
(* import java.util.HashMap *)
(* import org.allbinary.util.BasicArrayList *)
(* import org.allbinary.util.BasicArrayListD *)
(* import org.allbinary.business.advertisement.area.AdvertisementAreaInterface *)
(* import org.allbinary.data.tables.BasicDataTableInterface *)

class virtual advertisementAreasEntityInterface =
  object
    inherit BasicDataTableInterface.basicDataTableInterface
    method virtual get : 'return . string -> 'return
    method virtual get_j1 : 'return . string -> 'return
    method virtual get_j2 : 'return . string * string -> 'return
    method virtual delete : string -> unit
    method virtual insert : 'any1 . 'any1 -> unit
    method virtual update : java_hash_map -> unit
  end


