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
(* package org.allbinary.osgi *)

open Allbinary_java [@@warning "-33"]
(* import org.allbinary.logic.util.visitor.VisitorInterface *)

class virtual oSGIServiceVisitorInterface =
  object
    inherit VisitorInterface.visitorInterface
    method virtual visit : 'any1 . 'any1 -> bool
    method virtual visit_j1_OSGIServiceInterface : 'any1 . 'any1 -> bool
  end


