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
(* package org.allbinary.logic.visual.transform.info.objectConfig.generator *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.logic.communication.log.LogUtil *)
(* import org.allbinary.logic.io.InputOutputTypeData *)
(* import org.allbinary.logic.visual.transform.info.TransformInfoInterface *)
(* import org.allbinary.string.CommonStrings *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory *)
(* import org.allbinary.logic.communication.log.config.type.LogConfigTypes *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "TransformInfoObjectConfigGeneratorFactory.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "TransformInfoObjectConfigGeneratorFactory.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class transformInfoObjectConfigGeneratorFactory () =
  object (self)
    val mutable logUtil : Obj.t = Obj.repr 0
    method logUtil : 'r. 'r = Obj.magic logUtil
    method set_logUtil : 'v. 'v -> unit = fun value' -> logUtil <- Obj.repr value'
    
    

    method getInstance : 'any1 'return. 'any1 -> 'return = fun (transformInfoInterface) ->
        let transformInfoInterface = Obj.repr transformInfoInterface in
        try
        begin
        let type_ : string ref = ref ((Obj.magic (((Obj.magic transformInfoInterface)#getObjectConfigInterface ())#getOutputTypeName ()))) in ();
        if ((Obj.magic (Allbinary_java_null.java_non_null "LogConfigTypes.get_lOGGING" (java_call_static "LogConfigTypes.get_lOGGING" (Obj.repr ()))))#contains ((Obj.magic (java_call_static "LogConfigTypeFactory.getInstance" (Obj.repr ())))#vIEW)) then begin
            let commonStrings : CommonStrings.commonStrings ref = ref (((CommonStrings.getInstance ()) :> CommonStrings.commonStrings)) in ();
            ignore ((Obj.magic logUtil)#putF (("Generating Instance for type: " ^ !type_), (Obj.magic self), (!commonStrings)#gET_INSTANCE))
        end;
        if ((((Obj.repr (!type_)) == (Obj.repr ((Obj.magic 0)))) || ((String.compare (!type_) ((InputOutputTypeData.getInstance ())#rESPONSE)) == 0)) || ((Obj.magic transformInfoInterface)#isChild ())) then begin
            raise (Java_return (Obj.repr ((new BasicGenerator.basicGenerator ()))))
        end else if ((String.compare (!type_) ((InputOutputTypeData.getInstance ())#fILE)) == 0) then begin
            raise (Java_return (Obj.repr ((new StoreFileGenerator.storeFileGenerator ((Obj.magic transformInfoInterface))))))
        end else begin
            raise (Allbinary_java_exception.java_exception "Exception" (Obj.repr ("No Such TransformInfoObjectConfigGenerator Type")))
        end
        end
        with Java_return value -> Obj.obj value [@@warning "-20"]

    initializer
      begin
        logUtil <- (Obj.repr (Obj.magic (java_call_static "LogUtil.getInstance" (Obj.repr ()))));
        ();
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.visual.transform.info.objectConfig.generator.TransformInfoObjectConfigGeneratorFactory"
  end [@@warning "-20"]
let () = java_register_constructor "TransformInfoObjectConfigGeneratorFactory" (fun arguments -> Obj.repr (new transformInfoObjectConfigGeneratorFactory (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "TransformInfoObjectConfigGeneratorFactory.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new transformInfoObjectConfigGeneratorFactory ())))


