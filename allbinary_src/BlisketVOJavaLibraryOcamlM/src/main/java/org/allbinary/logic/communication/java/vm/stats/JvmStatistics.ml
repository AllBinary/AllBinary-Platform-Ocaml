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
(* package org.allbinary.logic.communication.java.vm.stats *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]

class jvmStatistics () =
  object (self)
    val mutable runtime : Obj.t = Obj.repr 0
    method runtime : 'r. 'r = Obj.magic runtime
    method set_runtime : 'v. 'v -> unit = fun value' -> runtime <- Obj.repr value'
    
    

    method getFreeMemoryBytes () : int =
        begin
        ((Obj.magic runtime)#freeMemory ())
        end
    

    method getFreeMemoryKilobytes () : int =
        begin
        ((self#getFreeMemoryBytes ()) / 1024)
        end
    

    method getFreeMemoryMegabytes () : int =
        begin
        ((self#getFreeMemoryKilobytes ()) / 1024)
        end
    

    method getMaxMemoryBytes () : int =
        begin
        ((Obj.magic runtime)#maxMemory ())
        end
    

    method getMaxMemoryKilobytes () : int =
        begin
        ((self#getMaxMemoryBytes ()) / 1024)
        end
    

    method getMaxMemoryMegabytes () : int =
        begin
        ((self#getMaxMemoryKilobytes ()) / 1024)
        end
    

    method getTotalMemoryBytes () : int =
        begin
        ((Obj.magic runtime)#totalMemory ())
        end
    

    method getTotalMemoryKilobytes () : int =
        begin
        ((self#getTotalMemoryBytes ()) / 1024)
        end
    

    method getTotalMemoryMegabytes () : int =
        begin
        ((self#getTotalMemoryKilobytes ()) / 1024)
        end
    

    method getFreeMemoryBytesLong () : int =
        begin
        (self#getFreeMemoryBytes ())
        end
    

    method getFreeMemoryKilobytesLong () : int =
        begin
        (self#getFreeMemoryKilobytes ())
        end
    

    method getFreeMemoryMegabytesLong () : int =
        begin
        (self#getFreeMemoryMegabytes ())
        end
    

    method getMaxMemoryBytesLong () : int =
        begin
        (self#getMaxMemoryBytes ())
        end
    

    method getMaxMemoryKilobytesLong () : int =
        begin
        (self#getMaxMemoryKilobytes ())
        end
    

    method getMaxMemoryMegabytesLong () : int =
        begin
        (self#getMaxMemoryMegabytes ())
        end
    

    method getTotalMemoryBytesLong () : int =
        begin
        (self#getTotalMemoryBytes ())
        end
    

    method getTotalMemoryKilobytesLong () : int =
        begin
        (self#getTotalMemoryKilobytes ())
        end
    

    method getTotalMemoryMegabytesLong () : int =
        begin
        (self#getTotalMemoryMegabytes ())
        end
    

    method getFreeMemoryBytesString () : string =
        begin
        (string_of_int (self#getFreeMemoryBytesLong ()))
        end
    

    method getFreeMemoryKilobytesString () : string =
        begin
        (string_of_int (self#getFreeMemoryKilobytesLong ()))
        end
    

    method getFreeMemoryMegabytesString () : string =
        begin
        (string_of_int (self#getFreeMemoryMegabytesLong ()))
        end
    

    method getMaxMemoryBytesString () : string =
        begin
        (string_of_int (self#getMaxMemoryBytesLong ()))
        end
    

    method getMaxMemoryKilobytesString () : string =
        begin
        (string_of_int (self#getMaxMemoryKilobytesLong ()))
        end
    

    method getMaxMemoryMegabytesString () : string =
        begin
        (string_of_int (self#getMaxMemoryMegabytesLong ()))
        end
    

    method getTotalMemoryBytesString () : string =
        begin
        (string_of_int (self#getTotalMemoryBytesLong ()))
        end
    

    method getTotalMemoryKilobytesString () : string =
        begin
        (string_of_int (self#getTotalMemoryKilobytesLong ()))
        end
    

    method getTotalMemoryMegabytesString () : string =
        begin
        (string_of_int (self#getTotalMemoryMegabytesLong ()))
        end
    

    method getNumberOfThreads () : int =
        begin
        (Obj.magic (java_call_static "Thread.activeCount" (Obj.repr ())))
        end
    

    method getNumberOfThreadsLong () : int =
        begin
        (self#getNumberOfThreads ())
        end
    

    method getNumberOfThreadsString () : string =
        begin
        (string_of_int (self#getNumberOfThreadsLong ()))
        end
    

    method collectGarbage () : unit =
        begin
        ignore ((Obj.magic runtime)#gc ())
        end

    initializer
      begin
        ();
        runtime <- Obj.repr ((Runtime.getRuntime ()))
      end
    method jvmBinaryClassName () = "org.allbinary.logic.communication.java.vm.stats.JvmStatistics"
  end [@@warning "-20"]
let () = java_register_constructor "JvmStatistics" (fun arguments -> Obj.repr (new jvmStatistics (Obj.obj arguments)))


