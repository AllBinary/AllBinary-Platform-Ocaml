(* Generated Code Do Not Modify *)
(* package org.allbinary.logic.communication.sql *)

open Allbinary_java [@@warning "-33"]
[@@@warning "-20"]
(* import org.allbinary.logic.string.StringMaker *)
(* import org.allbinary.string.CommonSeps *)

let instance_cell : Obj.t Lazy.t ref = ref (Lazy.from_val java_null)
let get_instance : 'r. unit -> 'r = fun () -> Obj.magic (try Lazy.force !instance_cell with Lazy.Undefined -> java_null)
let set_instance value' = instance_cell := Lazy.from_val (Obj.repr value')
let () = java_register_static "SqlTypeStrings.get_instance" (fun _ -> Obj.repr (get_instance ()))
let () = java_register_static "SqlTypeStrings.set_instance" (fun value' -> set_instance value'; Obj.repr ())
class sqlTypeStrings () =
  object
    val mutable cHAR_COLUMN : string = ""
    method cHAR_COLUMN = cHAR_COLUMN
    method set_cHAR_COLUMN value' = cHAR_COLUMN <- value'
    val mutable iNT_COLUMN : string = ""
    method iNT_COLUMN = iNT_COLUMN
    method set_iNT_COLUMN value' = iNT_COLUMN <- value'
    val mutable mAX_SIZE : string = ""
    method mAX_SIZE = mAX_SIZE
    method set_mAX_SIZE value' = mAX_SIZE <- value'
    val mutable sIXTY_SIZE : string = ""
    method sIXTY_SIZE = sIXTY_SIZE
    method set_sIXTY_SIZE value' = sIXTY_SIZE <- value'
    val mutable nOT_NULL : string = ""
    method nOT_NULL = nOT_NULL
    method set_nOT_NULL value' = nOT_NULL <- value'
    val mutable oNE_SIZE : string = ""
    method oNE_SIZE = oNE_SIZE
    method set_oNE_SIZE value' = oNE_SIZE <- value'
    val mutable tWO_SIZE : string = ""
    method tWO_SIZE = tWO_SIZE
    method set_tWO_SIZE value' = tWO_SIZE <- value'
    val mutable tHREE_SIZE : string = ""
    method tHREE_SIZE = tHREE_SIZE
    method set_tHREE_SIZE value' = tHREE_SIZE <- value'
    val mutable sIX_SIZE : string = ""
    method sIX_SIZE = sIX_SIZE
    method set_sIX_SIZE value' = sIX_SIZE <- value'
    val mutable eLEVEN_SIZE : string = ""
    method eLEVEN_SIZE = eLEVEN_SIZE
    method set_eLEVEN_SIZE value' = eLEVEN_SIZE <- value'
    val mutable tWELVE_SIZE : string = ""
    method tWELVE_SIZE = tWELVE_SIZE
    method set_tWELVE_SIZE value' = tWELVE_SIZE <- value'
    val mutable oNE_KB_CHAR_COLUMN : string = ""
    method oNE_KB_CHAR_COLUMN = oNE_KB_CHAR_COLUMN
    method set_oNE_KB_CHAR_COLUMN value' = oNE_KB_CHAR_COLUMN <- value'
    val mutable mAX_CHAR_COLUMN : string = ""
    method mAX_CHAR_COLUMN = mAX_CHAR_COLUMN
    method set_mAX_CHAR_COLUMN value' = mAX_CHAR_COLUMN <- value'
    val mutable mAX_CHAR_COLUMN_NOT_NULL : string = ""
    method mAX_CHAR_COLUMN_NOT_NULL = mAX_CHAR_COLUMN_NOT_NULL
    method set_mAX_CHAR_COLUMN_NOT_NULL value' = mAX_CHAR_COLUMN_NOT_NULL <- value'
    val mutable sIXTY_CHAR_COLUMN_NOT_NULL : string = ""
    method sIXTY_CHAR_COLUMN_NOT_NULL = sIXTY_CHAR_COLUMN_NOT_NULL
    method set_sIXTY_CHAR_COLUMN_NOT_NULL value' = sIXTY_CHAR_COLUMN_NOT_NULL <- value'
    val mutable oNE_CHAR_COLUMN_NOT_NULL : string = ""
    method oNE_CHAR_COLUMN_NOT_NULL = oNE_CHAR_COLUMN_NOT_NULL
    method set_oNE_CHAR_COLUMN_NOT_NULL value' = oNE_CHAR_COLUMN_NOT_NULL <- value'
    val mutable sIX_CHAR_COLUMN_NOT_NULL : string = ""
    method sIX_CHAR_COLUMN_NOT_NULL = sIX_CHAR_COLUMN_NOT_NULL
    method set_sIX_CHAR_COLUMN_NOT_NULL value' = sIX_CHAR_COLUMN_NOT_NULL <- value'
    val mutable tWELVE_CHAR_COLUMN_NOT_NULL : string = ""
    method tWELVE_CHAR_COLUMN_NOT_NULL = tWELVE_CHAR_COLUMN_NOT_NULL
    method set_tWELVE_CHAR_COLUMN_NOT_NULL value' = tWELVE_CHAR_COLUMN_NOT_NULL <- value'
    val mutable tWO_INT_NOT_NULL : string = ""
    method tWO_INT_NOT_NULL = tWO_INT_NOT_NULL
    method set_tWO_INT_NOT_NULL value' = tWO_INT_NOT_NULL <- value'
    val mutable tHREE_INT_NOT_NULL : string = ""
    method tHREE_INT_NOT_NULL = tHREE_INT_NOT_NULL
    method set_tHREE_INT_NOT_NULL value' = tHREE_INT_NOT_NULL <- value'
    val mutable fOUR_INT_NOT_NULL : string = ""
    method fOUR_INT_NOT_NULL = fOUR_INT_NOT_NULL
    method set_fOUR_INT_NOT_NULL value' = fOUR_INT_NOT_NULL <- value'
    val mutable mAX_INT_NOT_NULL : string = ""
    method mAX_INT_NOT_NULL = mAX_INT_NOT_NULL
    method set_mAX_INT_NOT_NULL value' = mAX_INT_NOT_NULL <- value'
    val mutable mAX_INT_UNSIGNED : string = ""
    method mAX_INT_UNSIGNED = mAX_INT_UNSIGNED
    method set_mAX_INT_UNSIGNED value' = mAX_INT_UNSIGNED <- value'
    val mutable mAX_INT_UNSIGNED_NOT_NULL : string = ""
    method mAX_INT_UNSIGNED_NOT_NULL = mAX_INT_UNSIGNED_NOT_NULL
    method set_mAX_INT_UNSIGNED_NOT_NULL value' = mAX_INT_UNSIGNED_NOT_NULL <- value'
    val mutable mAX_BIG_INT_NOT_NULL : string = ""
    method mAX_BIG_INT_NOT_NULL = mAX_BIG_INT_NOT_NULL
    method set_mAX_BIG_INT_NOT_NULL value' = mAX_BIG_INT_NOT_NULL <- value'
    val mutable mAX_BIG_INT_UNSIGNED : string = ""
    method mAX_BIG_INT_UNSIGNED = mAX_BIG_INT_UNSIGNED
    method set_mAX_BIG_INT_UNSIGNED value' = mAX_BIG_INT_UNSIGNED <- value'
    val mutable mAX_BIG_INT_UNSIGNED_NOT_NULL : string = ""
    method mAX_BIG_INT_UNSIGNED_NOT_NULL = mAX_BIG_INT_UNSIGNED_NOT_NULL
    method set_mAX_BIG_INT_UNSIGNED_NOT_NULL value' = mAX_BIG_INT_UNSIGNED_NOT_NULL <- value'
    val mutable mAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL : string = ""
    method mAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL = mAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL
    method set_mAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL value' = mAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL <- value'
    val mutable lONG_BLOB : string = ""
    method lONG_BLOB = lONG_BLOB
    method set_lONG_BLOB value' = lONG_BLOB <- value'
    val mutable bLOB : string = ""
    method bLOB = bLOB
    method set_bLOB value' = bLOB <- value'
    val mutable bLOB_NOT_NULL : string = ""
    method bLOB_NOT_NULL = bLOB_NOT_NULL
    method set_bLOB_NOT_NULL value' = bLOB_NOT_NULL <- value'

    initializer
      begin
        cHAR_COLUMN <- "VARCHAR";
        iNT_COLUMN <- "VARCHAR";
        mAX_SIZE <- "(255)";
        sIXTY_SIZE <- "(60)";
        nOT_NULL <- "NOT NULL";
        oNE_SIZE <- "(1)";
        tWO_SIZE <- "(2)";
        tHREE_SIZE <- "(3)";
        sIX_SIZE <- "(6)";
        eLEVEN_SIZE <- "(11)";
        tWELVE_SIZE <- "(12)";
        oNE_KB_CHAR_COLUMN <- (java_string_of (Obj.repr (((((new StringMaker.stringMaker ())#append ((CommonSeps.getInstance ())#sPACE))#append (cHAR_COLUMN))#append ("(1024)"))#append ((CommonSeps.getInstance ())#cOMMA_SEP))));
        mAX_CHAR_COLUMN <- (java_string_of (Obj.repr (((((new StringMaker.stringMaker ())#append ((CommonSeps.getInstance ())#sPACE))#append (cHAR_COLUMN))#append (mAX_SIZE))#append ((CommonSeps.getInstance ())#cOMMA_SEP))));
        mAX_CHAR_COLUMN_NOT_NULL <- (java_string_of (Obj.repr (((((((new StringMaker.stringMaker ())#append ((CommonSeps.getInstance ())#sPACE))#append (cHAR_COLUMN))#append (mAX_SIZE))#append ((CommonSeps.getInstance ())#sPACE))#append (nOT_NULL))#append ((CommonSeps.getInstance ())#cOMMA_SEP))));
        sIXTY_CHAR_COLUMN_NOT_NULL <- (java_string_of (Obj.repr ((((((new StringMaker.stringMaker ())#append ((CommonSeps.getInstance ())#sPACE))#append (cHAR_COLUMN))#append (sIXTY_SIZE))#append (nOT_NULL))#append ((CommonSeps.getInstance ())#cOMMA_SEP))));
        oNE_CHAR_COLUMN_NOT_NULL <- (java_string_of (Obj.repr ((((((new StringMaker.stringMaker ())#append ((CommonSeps.getInstance ())#sPACE))#append (cHAR_COLUMN))#append (oNE_SIZE))#append (nOT_NULL))#append ((CommonSeps.getInstance ())#cOMMA_SEP))));
        sIX_CHAR_COLUMN_NOT_NULL <- (java_string_of (Obj.repr ((((((new StringMaker.stringMaker ())#append ((CommonSeps.getInstance ())#sPACE))#append (cHAR_COLUMN))#append (sIX_SIZE))#append (nOT_NULL))#append ((CommonSeps.getInstance ())#cOMMA_SEP))));
        tWELVE_CHAR_COLUMN_NOT_NULL <- (java_string_of (Obj.repr ((((((new StringMaker.stringMaker ())#append ((CommonSeps.getInstance ())#sPACE))#append (cHAR_COLUMN))#append (tWELVE_SIZE))#append (nOT_NULL))#append ((CommonSeps.getInstance ())#cOMMA_SEP))));
        tWO_INT_NOT_NULL <- " INT(2) NOT NULL, ";
        tHREE_INT_NOT_NULL <- " INT(3) NOT NULL, ";
        fOUR_INT_NOT_NULL <- " INT(4) NOT NULL, ";
        mAX_INT_NOT_NULL <- " INT(11) NOT NULL, ";
        mAX_INT_UNSIGNED <- " INT(11) UNSIGNED, ";
        mAX_INT_UNSIGNED_NOT_NULL <- " INT(11) UNSIGNED NOT NULL, ";
        mAX_BIG_INT_NOT_NULL <- " BIGINT(19) NOT NULL, ";
        mAX_BIG_INT_UNSIGNED <- " BIGINT(19) UNSIGNED, ";
        mAX_BIG_INT_UNSIGNED_NOT_NULL <- " BIGINT(19) UNSIGNED NOT NULL, ";
        mAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL <- " BIGINT(19) UNSIGNED AUTO_INCREMENT NOT NULL,";
        lONG_BLOB <- " LONGBLOB, ";
        bLOB <- " BLOB, ";
        bLOB_NOT_NULL <- " BLOB NOT NULL, ";
        ()
      end
    method jvmBinaryClassName () = "org.allbinary.logic.communication.sql.SqlTypeStrings"
  end
let () = java_register_constructor "SqlTypeStrings" (fun arguments -> Obj.repr (new sqlTypeStrings (Obj.obj arguments)))

let getInstance : 'return. unit -> 'return = fun () ->
        begin
        (Obj.magic ((Obj.magic (get_instance ()))))
        end
let () = java_register_static "SqlTypeStrings.getInstance" (fun arguments -> Obj.repr (getInstance (Obj.obj arguments)))

let () = instance_cell := lazy (Obj.repr ((new sqlTypeStrings ())))


