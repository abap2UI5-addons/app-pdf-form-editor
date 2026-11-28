CLASS z2ui5_cl_pdf_context DEFINITION
  PUBLIC
  CREATE PUBLIC.

  PUBLIC SECTION.

    " Environment-abstracted character/format constants. Callers must read
    " these from z2ui5_cl_util instead of referencing cl_abap_char_utilities /
    " cl_abap_format directly, so the dependency on those SAP standard classes
    " lives in exactly one place (this class' class_constructor) and can be
    " ported once for non-ABAP runtimes (e.g. transpiled JS).
    CLASS-DATA cv_char_util_newline        TYPE c LENGTH 1 READ-ONLY.

    CLASS-DATA cv_char_util_cr_lf          TYPE c LENGTH 2 READ-ONLY.

    CLASS-DATA cv_char_util_horizontal_tab TYPE c LENGTH 1 READ-ONLY.

    " the three elementary kinds whose JSON form is not their ABAP form
    " (ISO date/time strings, ISO timestamps) - what a caller converting a
    " scalar between the two representations has to branch on
    CLASS-DATA cv_typedescr_typekind_date    TYPE c LENGTH 1 READ-ONLY.

    CLASS-DATA cv_typedescr_typekind_time    TYPE c LENGTH 1 READ-ONLY.

    " the elementary kinds a caller has to tell apart to write a value into
    " a file and to read it back (the XLSX reader and writer): text, a
    " NUMC with its leading zeros, bytes
    CLASS-DATA cv_typedescr_typekind_char    TYPE c LENGTH 1 READ-ONLY.

    CLASS-DATA cv_typedescr_typekind_string  TYPE c LENGTH 1 READ-ONLY.

    CLASS-DATA cv_objectdescr_public         TYPE c LENGTH 1 READ-ONLY.

    CLASS-METHODS class_constructor.

    TYPES:
      BEGIN OF ty_s_name_value,
        n TYPE string,
        v TYPE string,
      END OF ty_s_name_value.

    TYPES ty_t_name_value TYPE STANDARD TABLE OF ty_s_name_value WITH DEFAULT KEY.

    TYPES:
      BEGIN OF ty_s_msg,
        text       TYPE string,
        id         TYPE string,
        no         TYPE string,
        type       TYPE string,
        v1         TYPE string,
        v2         TYPE string,
        v3         TYPE string,
        v4         TYPE string,
        timestampl TYPE timestampl,
        t_meta     TYPE ty_t_name_value,
      END OF ty_s_msg,
      ty_t_msg TYPE STANDARD TABLE OF ty_s_msg WITH DEFAULT KEY.

    CLASS-METHODS msg_get_t
      IMPORTING
        !val          TYPE any
        !val2         TYPE any OPTIONAL
      RETURNING
        VALUE(result) TYPE ty_t_msg.

    " depth guards the mutual recursion between these two (an include whose
    " expansion reaches itself would otherwise be an unbounded stack).
    " Optional and last in the list, so every existing caller is unaffected
    CLASS-METHODS rtti_get_t_attri_by_include
      IMPORTING
        !type         TYPE REF TO cl_abap_datadescr
        depth         TYPE i DEFAULT 0
      RETURNING
        VALUE(result) TYPE abap_component_tab.

    CLASS-METHODS expand_components
      IMPORTING
        val           TYPE abap_component_tab
        depth         TYPE i DEFAULT 0
      RETURNING
        VALUE(result) TYPE abap_component_tab.

    CLASS-METHODS rtti_get_classname_by_ref
      IMPORTING
        val           TYPE REF TO object
      RETURNING
        VALUE(result) TYPE string.

    CLASS-METHODS x_raise
      IMPORTING
        v TYPE clike DEFAULT `CX_SY_SUBRC`.

    "! The current time stamp in whole seconds, as GET TIME STAMP fills a
    "! TIMESTAMP: truncated. time_get_timestampl assigned to a TIMESTAMP
    "! field rounds instead, and can land a second in the future.
    CLASS-METHODS time_get_timestamp
      RETURNING
        VALUE(result) TYPE timestamp.

    CLASS-METHODS c_trim
      IMPORTING
        val           TYPE any
      RETURNING
        VALUE(result) TYPE string.

    CLASS-METHODS rtti_get_t_attri_by_oref
      IMPORTING
        val           TYPE any
      RETURNING
        VALUE(result) TYPE abap_attrdescr_tab.

    CLASS-METHODS rtti_get_t_attri_by_any
      IMPORTING
        val           TYPE any
      RETURNING
        VALUE(result) TYPE cl_abap_structdescr=>component_table.

    " A type as a table of nodes, for a caller that reads or builds a type
    " without RTTI: the type itself is the node with parent 0, every other
    " node names the one it belongs to - a component its structure, the row
    " its table
    TYPES:
      BEGIN OF ty_s_type_node,
        "! 1, 2, 3 ... - the type itself has the first
        id       TYPE i,
        "! the structure or table the node belongs to; 0 for the type itself
        parent   TYPE i,
        "! the name of a component; empty for the type itself and a row
        name     TYPE string,
        "! S a structure, T a table, E an elementary type - and, for
        "! rtti_create_data_by_nodes, D a type of the dictionary by its name
        "! in type
        kind     TYPE string,
        "! of an elementary type its type of the language: C N D T P F I
        "! INT1 INT2 INT8 X STRING XSTRING DECFLOAT16 DECFLOAT34 UTCLONG -
        "! empty for one of another kind
        type     TYPE string,
        "! characters of C and N, bytes of P and X
        length   TYPE i,
        decimals TYPE i,
      END OF ty_s_type_node.

    TYPES ty_t_type_node TYPE STANDARD TABLE OF ty_s_type_node WITH DEFAULT KEY.

    "! A type of the dictionary - a data element, a structure, a table type
    "! - or of a class (ZCL_X=>TY_S_ROW) as nodes. The components of an
    "! include are components of the structure; a reference is left out.
    "! Empty where the system has no such data type, as a runtime without a
    "! dictionary has none
    "! @parameter val   | the name of the type
    "! @parameter depth | the levels of structures and tables read below the
    "!                    type itself
    CLASS-METHODS rtti_get_t_type_node_by_name
      IMPORTING
        val           TYPE clike
        depth         TYPE i DEFAULT 4
      RETURNING
        VALUE(result) TYPE ty_t_type_node.

    "! Data of a type given as nodes, as rtti_get_t_type_node_by_name reads
    "! them or a caller builds them: a structure of its components, a table
    "! of its row, an elementary type of its type, length and decimals - a
    "! type without a length gets the default of the language, P 8 with its
    "! decimals. A structure without a component, a D the system does not
    "! know and an elementary type it cannot create are a STRING. Unbound
    "! without a node of parent 0
    CLASS-METHODS rtti_create_data_by_nodes
      IMPORTING
        val           TYPE ty_t_type_node
      RETURNING
        VALUE(result) TYPE REF TO data.

    CLASS-METHODS rtti_get_type_kind
      IMPORTING
        val           TYPE any
      RETURNING
        VALUE(result) TYPE string.

    CLASS-METHODS rtti_check_clike
      IMPORTING
        val           TYPE any
      RETURNING
        VALUE(result) TYPE abap_bool.

    "! whether a type kind is a number: i, int1, int2, int8, p, f,
    "! decfloat16, decfloat34 - the one list the number checks share. int8
    "! by its value `8`, a constant lower releases do not have. Public for
    "! a caller that holds the type kind of a component, not its value
    CLASS-METHODS rtti_check_typekind_number
      IMPORTING
        val           TYPE clike
      RETURNING
        VALUE(result) TYPE abap_bool.

    " ========== String Extras ==========

    CLASS-METHODS c_pad_left
      IMPORTING
        val           TYPE clike
        len           TYPE i
        pad           TYPE c DEFAULT '0'
      RETURNING
        VALUE(result) TYPE string.

    " ========== Barcodes (GS1) ==========

    TYPES:
      "! one element string of a GS1 barcode (GS1-128, GS1 DataMatrix, GS1 QR)
      BEGIN OF ty_s_gs1,
        "! application identifier, e.g. `01`, `10`, `3103`
        ai       TYPE string,
        "! GS1 data title, e.g. `GTIN`, `BATCH/LOT`, `NET WEIGHT (kg)`
        title    TYPE string,
        "! the data field as scanned, without AI and separator
        value    TYPE string,
        "! implied decimal places of a measure or amount AI (31nn-36nn, 39nn)
        decimals TYPE i,
        "! the value as a date for the date AIs (11, 12, 13, 15, 16, 17, 7006)
        date     TYPE d,
      END OF ty_s_gs1.

    TYPES ty_t_gs1 TYPE STANDARD TABLE OF ty_s_gs1 WITH DEFAULT KEY.

    "! Builds a GS1 element string from AI/value pairs - the inverse of
    "! barcode_gs1_parse. A group separator is inserted after every
    "! variable-length field that is followed by another field.
    "! @parameter separator      | separator instead of GS (ASCII 29)
    "! @parameter human_readable | abap_true: `(01)...(10)...` for the label text
    CLASS-METHODS barcode_gs1_build
      IMPORTING
        t_gs1          TYPE ty_t_gs1
        separator      TYPE clike     OPTIONAL
        human_readable TYPE abap_bool DEFAULT abap_false
      RETURNING
        VALUE(result)  TYPE string.

    "! The GS1 check digit (modulo 10, weights 3-1 from the right) for the
    "! digits of a GTIN-8/12/13/14, GLN, SSCC etc. without the check digit.
    CLASS-METHODS barcode_gs1_calc_check_digit
      IMPORTING
        val           TYPE clike
      RETURNING
        VALUE(result) TYPE string.

    CLASS-METHODS check_abap_cloud
      RETURNING
        VALUE(result) TYPE abap_bool.

    " the system fields sy_get hands out, in the types SYST gives them
    TYPES:
      BEGIN OF ty_s_sy,
        datum TYPE d,
        uzeit TYPE t,
        uname TYPE c LENGTH 12,
        sysid TYPE c LENGTH 8,
        saprl TYPE c LENGTH 4,
      END OF ty_s_sy.

    " THE one place that reads a system field for its VALUE - date, time,
    " user, system id, release. Every other class asks here
    " (sy_get( )-uname), for two reasons: ABAP for Cloud Development reports
    " the old system fields on every statement that names one ("The old
    " variant of SY-DATUM should not be used ..."), so one reader is one
    " finding per field instead of one per use; and the day one of them
    " has to come from another API, it changes here and nowhere else.
    " Not meant: sy-subrc, sy-tabix and sy-index - those are the result of
    " the statement before them and have to be read where it stands
    CLASS-METHODS sy_get
      RETURNING
        VALUE(result) TYPE ty_s_sy.

    CLASS-METHODS uuid_get_c32
      RETURNING
        VALUE(result) TYPE string.

    CLASS-METHODS conv_decode_x_base64
      IMPORTING
        val           TYPE string
      RETURNING
        VALUE(result) TYPE xstring.

    CLASS-METHODS conv_encode_x_base64
      IMPORTING
        val           TYPE xstring
      RETURNING
        VALUE(result) TYPE string.

    CLASS-METHODS conv_get_string_by_xstring
      IMPORTING
        val           TYPE xstring
      RETURNING
        VALUE(result) TYPE string.

    CLASS-METHODS conv_get_xstring_by_string
      IMPORTING
        val           TYPE string
      RETURNING
        VALUE(result) TYPE xstring.

    " abap_true for values that can be rendered into a text without a
    " conversion dump - the elementary types. Anything structured (struct,
    " table, reference) must be excluded before a generic `|{ val }|`.
    CLASS-METHODS rtti_check_printable
      IMPORTING
        val           TYPE any
      RETURNING
        VALUE(result) TYPE abap_bool.

    " The source-code position an exception was raised at, as
    " `<program> / <include> / line <n>`; empty when the runtime supplies
    " none. Wraps cx_root->get_source_position so the dependency on the SAP
    " standard exception API stays inside this class. This is what identifies
    " the failing method for exceptions that carry no text of their own -
    " a CX_SY_MOVE_CAST_ERROR only says which types did not match, the
    " position says where.
    CLASS-METHODS error_get_source_position
      IMPORTING
        val           TYPE REF TO cx_root
      RETURNING
        VALUE(result) TYPE string.

    " Every public, non-static, non-constant attribute of an exception that
    " has a printable value - the class-specific payload the text alone does
    " not carry (source/target type of a cast error, the offending value of a
    " conversion error, DB object of an SQL error, ...). The general cx_root
    " attributes (PREVIOUS, TEXTID, IS_RESUMABLE, KERNEL_ERRID) are skipped -
    " the caller renders them itself or they carry no information.
    CLASS-METHODS error_get_attributes
      IMPORTING
        val           TYPE REF TO cx_root
      RETURNING
        VALUE(result) TYPE ty_t_name_value.

    CLASS-METHODS msg_map
      IMPORTING
        name          TYPE clike
        val           TYPE data
        msg           TYPE ty_s_msg
      RETURNING
        VALUE(result) TYPE ty_s_msg.

    "! DEFLATE (RFC 1951) of bytes, without any header - what CL_ABAP_GZIP
    "! writes. The class is released on ABAP Cloud and there on every
    "! release down to 7.02
    CLASS-METHODS gzip_compress
      IMPORTING
        val           TYPE xstring
      RETURNING
        VALUE(result) TYPE xstring.

    "! The bytes of a DEFLATE stream (RFC 1951, no header)
    CLASS-METHODS gzip_decompress
      IMPORTING
        val           TYPE xstring
      RETURNING
        VALUE(result) TYPE xstring.

    "! A zlib stream (RFC 1950): the two header bytes 78 9C, the DEFLATE
    "! data and the Adler-32 of the input. This is what a PDF stream with
    "! the filter FlateDecode and the IDAT chunks of a PNG hold
    CLASS-METHODS zlib_compress
      IMPORTING
        val           TYPE xstring
      RETURNING
        VALUE(result) TYPE xstring.

    "! The bytes of a zlib stream (RFC 1950). The checksum at its end is
    "! not verified
    CLASS-METHODS zlib_decompress
      IMPORTING
        val           TYPE xstring
      RETURNING
        VALUE(result) TYPE xstring.

    "! Adler-32 of bytes, as four bytes in network byte order - the
    "! checksum that ends a zlib stream. Plain ABAP
    CLASS-METHODS hash_adler32
      IMPORTING
        val           TYPE xstring
      RETURNING
        VALUE(result) TYPE xstring.

    TYPES ty_t_codepoint TYPE STANDARD TABLE OF i WITH DEFAULT KEY.

    "! The Unicode code points of a text, one row per character. A
    "! character outside the Basic Multilingual Plane, which a string
    "! holds as two UTF-16 code units, is one row
    CLASS-METHODS c_get_codepoints
      IMPORTING
        val           TYPE clike
      RETURNING
        VALUE(result) TYPE ty_t_codepoint.

    "! Escape a text for an XML attribute value: `&`, `<`, `>`, `"` as
    "! entities, LF, CR and TAB as character references (attribute-value
    "! normalization would turn them into blanks), and the control
    "! characters XML 1.0 forbids outright dropped. Degrades when the
    "! codepage API is missing - see the method.
    CLASS-METHODS c_escape_xml
      IMPORTING
        val           TYPE clike
      RETURNING
        VALUE(result) TYPE string.

    CLASS-METHODS num_round
      IMPORTING
        val           TYPE decfloat34
        decimals      TYPE i DEFAULT 0
        mode          TYPE clike DEFAULT `HALF_UP`
      RETURNING
        VALUE(result) TYPE decfloat34.

    CLASS-METHODS cur_get_decimals
      IMPORTING
        val           TYPE clike
      RETURNING
        VALUE(result) TYPE i.

    CLASS-METHODS cur_amount_to_external
      IMPORTING
        val           TYPE decfloat34
        currency      TYPE clike OPTIONAL
        decimals      TYPE i DEFAULT -1
      RETURNING
        VALUE(result) TYPE decfloat34.

    "! A value as the current user reads it: a date or a time in the
    "! user's format (DATE = USER, TIME = USER), a number with the user's
    "! separators (NUMBER = USER). With a currency the value is an amount
    "! as the database keeps it (two decimals, cur_amount_to_external) and
    "! is shown with the currency's decimals; with a unit a quantity is
    "! shown with the unit's decimals, or without the zeros at its end
    "! when the unit is not known. decimals overrides both. A text, or a
    "! number of a type that is no number, comes back as it is.
    CLASS-METHODS conv_get_text_by_user
      IMPORTING
        val           TYPE any
        currency      TYPE clike OPTIONAL
        unit          TYPE clike OPTIONAL
        decimals      TYPE i DEFAULT -1
      RETURNING
        VALUE(result) TYPE string.

    CLASS-METHODS hash_calculate
      IMPORTING
        val           TYPE clike
        algorithm     TYPE clike DEFAULT `SHA256`
      RETURNING
        VALUE(result) TYPE string.

    "! The hash of bytes, as bytes - MD5, SHA1, SHA256, ... as
    "! CL_ABAP_MESSAGE_DIGEST knows them; raises HASH_CALCULATION_FAILED
    CLASS-METHODS hash_calculate_raw
      IMPORTING
        val           TYPE xstring
        algorithm     TYPE clike DEFAULT `SHA256`
      RETURNING
        VALUE(result) TYPE xstring.

    " abap_true when the class exists AND implements the interface. The
    " question to ask before a CREATE OBJECT ... TYPE (name) whose name came
    " from outside (a URL parameter, a hash route, a typed-in class name):
    " answered from the class descriptor, which loads and instantiates
    " nothing, so a class that is no app is refused before its class pool
    " is ever touched. The descriptor's list carries the interfaces a
    " superclass implements as well, so an app that inherits its
    " z2ui5_if_app passes. abap_false for a name that is not a class at all
    " (an interface, a data type, nothing)
    CLASS-METHODS rtti_check_class_impl_intf
      IMPORTING
        class         TYPE clike
        intf          TYPE clike
      RETURNING
        VALUE(result) TYPE abap_bool.

    " the name of the class or interface an UNBOUND object reference
    " variable is typed with, upper case: `DATA li TYPE REF TO zif_any.`
    " answers `ZIF_ANY`. The way to hand an object name to a dynamic lookup
    " without spelling it as a string literal - the declaration is a
    " reference the compiler, abaplint and a namespace rename (`abaplint
    " --rename`) all see and rewrite, a literal is none of the three. Pass
    " the variable unbound: the transpiled runtime describes a bound one by
    " the class of the object it points to
    CLASS-METHODS rtti_get_ref_type_name
      IMPORTING
        val           TYPE any
      RETURNING
        VALUE(result) TYPE string.

    "! The decimals a unit of measure is shown with: T006-DECAN on premise,
    "! I_UnitOfMeasure on ABAP Cloud - -1 for a unit the system does not
    "! list, or that cannot be read.
    CLASS-METHODS unit_get_decimals
      IMPORTING
        unit          TYPE clike
      RETURNING
        VALUE(result) TYPE i.

  PROTECTED SECTION.

    CLASS-METHODS msg_get_internal
      IMPORTING
        val           TYPE any
        " the RAP-shape check of a structure is a property of its TYPE - a
        " table decides it once for its rows (msg_get_internal_tab) and hands
        " the answer down, instead of asking for every row
        iv_check_rap  TYPE abap_bool DEFAULT abap_true
      RETURNING
        VALUE(result) TYPE ty_t_msg.

    CLASS-METHODS msg_get_by_oref
      IMPORTING
        val           TYPE any
      RETURNING
        VALUE(result) TYPE ty_t_msg.

    CLASS-METHODS check_is_rap_struct
      IMPORTING
        val           TYPE any
      RETURNING
        VALUE(result) TYPE abap_bool.

    CLASS-METHODS msg_get_rap
      IMPORTING
        val           TYPE any
        entity_name   TYPE string OPTIONAL
      RETURNING
        VALUE(result) TYPE ty_t_msg.

    CLASS-METHODS msg_get_rap_row
      IMPORTING
        val         TYPE any
        entity_name TYPE string OPTIONAL
      EXPORTING
        messages    TYPE ty_t_msg
        is_row      TYPE abap_bool.

    CLASS-METHODS msg_get_rap_element
      IMPORTING
        val           TYPE any
      RETURNING
        VALUE(result) TYPE string.

    CLASS-METHODS msg_get_rap_state_area
      IMPORTING
        val           TYPE any
      RETURNING
        VALUE(result) TYPE string.

    CLASS-METHODS msg_get_rap_action
      IMPORTING
        val           TYPE any
      RETURNING
        VALUE(result) TYPE string.

    CLASS-METHODS msg_get_rap_pid
      IMPORTING
        val           TYPE any
      RETURNING
        VALUE(result) TYPE string.

    CLASS-METHODS msg_get_rap_cid
      IMPORTING
        val           TYPE any
      RETURNING
        VALUE(result) TYPE string.

    CLASS-METHODS msg_get_rap_tky
      IMPORTING
        val           TYPE any
      RETURNING
        VALUE(result) TYPE string.

    CLASS-METHODS msg_get_rap_flatten
      IMPORTING
        val           TYPE any
      RETURNING
        VALUE(result) TYPE string.

    CLASS-METHODS get_comp_str
      IMPORTING
        val           TYPE any
        comp          TYPE clike
      RETURNING
        VALUE(result) TYPE string.

    CLASS-METHODS scan_flag_prefix
      IMPORTING
        val           TYPE any
        prefix        TYPE clike
      RETURNING
        VALUE(result) TYPE string_table.

    CLASS-METHODS msg_get_rap_meta
      IMPORTING
        val           TYPE any
      RETURNING
        VALUE(result) TYPE ty_t_name_value.

    CLASS-METHODS msg_get_rap_fail_text
      IMPORTING
        cause         TYPE i
      RETURNING
        VALUE(result) TYPE string.

    " The base value of an IF_ABAP_BEHV=>T_FAIL_CAUSE value, from its name;
    " -1 for a name this release does not know.
    CLASS-METHODS msg_get_rap_cause_value
      IMPORTING
        name          TYPE clike
      RETURNING
        VALUE(result) TYPE i.

  PRIVATE SECTION.

    " a type and what it is made of as nodes, behind the nodes there are
    CLASS-METHODS rtti_type_node_add
      IMPORTING
        type   TYPE REF TO cl_abap_datadescr
        parent TYPE i
        name   TYPE string
        depth  TYPE i
      CHANGING
        result TYPE ty_t_type_node.

    " the components of a structure as nodes of the parent - those of an
    " include too
    CLASS-METHODS rtti_type_node_comps
      IMPORTING
        type   TYPE REF TO cl_abap_structdescr
        parent TYPE i
        depth  TYPE i
      CHANGING
        result TYPE ty_t_type_node.

    " the run time type of a node and of the nodes below it
    CLASS-METHODS rtti_type_node_descr
      IMPORTING
        val           TYPE ty_t_type_node
        id            TYPE i
      RETURNING
        VALUE(result) TYPE REF TO cl_abap_datadescr.

    " barcode_gs1_*: one row per application identifier (or per three-digit
    " prefix of the four-digit measure/amount AIs)
    TYPES:
      BEGIN OF ty_s_gs1_rule,
        prefix   TYPE string,
        ai_len   TYPE i,
        " fixed length of the data field, or its maximum when var = abap_true
        len      TYPE i,
        var      TYPE abap_bool,
        numeric  TYPE abap_bool,
        title    TYPE string,
        is_date  TYPE abap_bool,
        " the fourth AI digit is the number of implied decimal places
        decimals TYPE abap_bool,
        " the data field is a GS1 key ending with a check digit
        check    TYPE abap_bool,
      END OF ty_s_gs1_rule.

    TYPES ty_t_gs1_rule TYPE STANDARD TABLE OF ty_s_gs1_rule WITH DEFAULT KEY.

    CLASS-DATA gt_gs1_rule TYPE ty_t_gs1_rule.

    CLASS-METHODS barcode_gs1_get_rules
      RETURNING
        VALUE(result) TYPE ty_t_gs1_rule.

    " the rule of the AI val starts with, initial if there is none
    CLASS-METHODS barcode_gs1_find_rule
      IMPORTING
        val           TYPE string
      RETURNING
        VALUE(result) TYPE ty_s_gs1_rule.

    " rtti_check_class_impl_intf, cached per class and interface the way
    " the existence check is: it is asked on every app start, and each
    " answer was TWO describes of the same class (the existence check and
    " its own) - one describe now, and none on the next start of the same
    " app in this roll area
    TYPES:
      BEGIN OF ty_s_class_impl_intf,
        name   TYPE string,
        intf   TYPE string,
        result TYPE abap_bool,
      END OF ty_s_class_impl_intf.

    CLASS-DATA gt_class_impl_intf TYPE HASHED TABLE OF ty_s_class_impl_intf WITH UNIQUE KEY name intf.

    " the character set c_escape_xml guards against, concatenated once per
    " roll area instead of once per attribute value. Lazily filled on first
    " use - a public class_constructor is the alternative and a known trap
    CLASS-DATA gv_xml_escape_specials TYPE string.

    CLASS-DATA gv_xml_escape_controls TYPE string.

    TYPES:
      BEGIN OF ty_s_attri_cache,
        absolute_name TYPE string,
        o_struct      TYPE REF TO cl_abap_structdescr,
        t_attri       TYPE cl_abap_structdescr=>component_table,
      END OF ty_s_attri_cache.

    CLASS-DATA mt_attri_cache TYPE HASHED TABLE OF ty_s_attri_cache WITH UNIQUE KEY absolute_name.

    CLASS-DATA gv_check_cloud TYPE abap_bool.

    CLASS-DATA gv_check_cloud_cached TYPE abap_bool.

    " Guards uuid_get_c32 against re-entering itself through the exception it
    " raises (z2ui5_cx_pdf_error reads a uuid for its full report).
    CLASS-DATA gv_uuid_failed TYPE abap_bool.

    CLASS-METHODS check_msg_container
      IMPORTING
        val           TYPE any
      RETURNING
        VALUE(result) TYPE abap_bool.

    "! the public attributes of an object that carry a message part (TEXT,
    "! TYPE, MSGV1 ...), mapped over is_msg - see msg_map
    CLASS-METHODS msg_get_by_oref_attri
      IMPORTING
        io_obj        TYPE REF TO object
        is_msg        TYPE ty_s_msg
      RETURNING
        VALUE(result) TYPE ty_s_msg.

    "! the rows of a table, the RAP shape decided on the first structured row
    CLASS-METHODS msg_get_internal_tab
      IMPORTING
        it_tab        TYPE ANY TABLE
      RETURNING
        VALUE(result) TYPE ty_t_msg.

    " codepage: the IANA name CL_ABAP_CONV_CODEPAGE takes; encoding: the
    " name or SAP code page number CL_ABAP_CONV_IN_CE takes. invalid is set
    " when a converter ran and rejected the bytes; no converter at all
    " raises UNSUPPORTED_CODEPAGE_API.
    CLASS-METHODS conv_get_string_by_xstring_cp
      IMPORTING
        val      TYPE xstring
        codepage TYPE string
        encoding TYPE string
      EXPORTING
        result   TYPE string
        invalid  TYPE abap_bool.

ENDCLASS.

CLASS z2ui5_cl_pdf_context IMPLEMENTATION.

  METHOD class_constructor.

    cv_char_util_newline        = cl_abap_char_utilities=>newline.
    cv_char_util_cr_lf          = cl_abap_char_utilities=>cr_lf.
    cv_char_util_horizontal_tab = cl_abap_char_utilities=>horizontal_tab.

    cv_typedescr_typekind_date       = cl_abap_typedescr=>typekind_date.
    cv_typedescr_typekind_time       = cl_abap_typedescr=>typekind_time.
    cv_typedescr_typekind_char       = cl_abap_typedescr=>typekind_char.
    cv_typedescr_typekind_string     = cl_abap_typedescr=>typekind_string.
    cv_objectdescr_public            = cl_abap_objectdescr=>public.

  ENDMETHOD.

  METHOD c_trim.
      DATA lv_before LIKE result.

    result = val.
    " spaces and tabs alternate at either end (`\t \tx`) - one pass of each
    " leaves the inner layer standing, so strip until nothing changes. No
    " fixed number of passes: ten left the eleventh layer of a padded value
    " standing. Every pass that changes something shortens the string, so
    " the loop ends
    DO.

      lv_before = result.
      result = shift_left( shift_right( result ) ).
      result = shift_right( val = result
                            sub = cv_char_util_horizontal_tab ).
      result = shift_left( val = result
                           sub = cv_char_util_horizontal_tab ).
      IF result = lv_before.
        EXIT.
      ENDIF.
    ENDDO.

  ENDMETHOD.

  METHOD rtti_get_classname_by_ref.

    " an unbound reference has no class - answer with an empty name instead
    " of letting the RTTI call fail. Callers ask this while rendering (error
    " context, response header), where a half-built object graph is normal
    IF val IS NOT BOUND.
      RETURN.
    ENDIF.

    result = substring_after( val = cl_abap_classdescr=>get_class_name( val )
                              sub = `\CLASS=` ).

  ENDMETHOD.

  METHOD rtti_get_type_kind.

    result = cl_abap_datadescr=>get_data_type_kind( val ).

  ENDMETHOD.

  METHOD rtti_get_t_attri_by_include.

    " `type` IS the include's descriptor - the component the caller took it
    " from (as_include = abap_true) carries the structure descriptor, and
    " RTTI descriptors are singletons. It used to be re-described by name,
    " an RTTI lookup per include on the binding path that could only hand
    " back the object already in hand - or fail for a local include type
    " whose absolute name does not resolve, where the direct cast cannot
    DATA sdescr TYPE REF TO cl_abap_structdescr.
        DATA lx_cast TYPE REF TO cx_sy_move_cast_error.
    TRY.
        sdescr ?= type.

      CATCH cx_sy_move_cast_error INTO lx_cast.
        RAISE EXCEPTION TYPE z2ui5_cx_pdf_error
          EXPORTING
            val      = |Include type '{ type->absolute_name }' is not a structure|
            previous = lx_cast.
    ENDTRY.
    result = expand_components( val   = sdescr->get_components( )
                                depth = depth ).

  ENDMETHOD.

  METHOD expand_components.
    DATA temp218 LIKE LINE OF val.
    DATA lr_comp LIKE REF TO temp218.
        DATA lt_include TYPE abap_component_tab.
          DATA temp219 LIKE LINE OF lt_include.
          DATA lr_include LIKE REF TO temp219.

    " see the declaration: bounded so a cyclic include chain surfaces as a
    " readable error instead of a stack-overflow dump. 16 nested include
    " levels is far beyond any real DDIC structure
    IF depth > 16.
      RAISE EXCEPTION TYPE z2ui5_cx_pdf_error
        EXPORTING
          val = `RTTI_INCLUDE_RECURSION - include expansion exceeded 16 levels (cyclic include?)`.
    ENDIF.



    LOOP AT val REFERENCE INTO lr_comp.
      IF lr_comp->as_include = abap_true.
        " INCLUDE ... RENAMING WITH SUFFIX: the structure's components are
        " named <component><suffix>, and every nested level adds its own -
        " the bare include names do not exist on the structure, so a
        " binding path or ASSIGN COMPONENT built from them fails

        lt_include = rtti_get_t_attri_by_include( type  = lr_comp->type
                                                        depth = depth + 1 ).
        IF lr_comp->suffix IS NOT INITIAL.


          LOOP AT lt_include REFERENCE INTO lr_include.
            lr_include->name = lr_include->name && lr_comp->suffix.
          ENDLOOP.
        ENDIF.
        INSERT LINES OF lt_include INTO TABLE result.
      ELSE.
        INSERT lr_comp->* INTO TABLE result.
      ENDIF.
    ENDLOOP.

  ENDMETHOD.

  METHOD rtti_get_t_attri_by_oref.

    DATA lo_descr TYPE REF TO cl_abap_typedescr.
    DATA temp220 TYPE REF TO cl_abap_classdescr.

    " describe_by_object_ref raises the classic exception REFERENCE_IS_INITIAL
    " for an initial reference - called functionally that is a runtime error no
    " CATCH reaches
    cl_abap_objectdescr=>describe_by_object_ref( EXPORTING  p_object_ref         = val
                                                 RECEIVING p_descr_ref           = lo_descr
                                                 EXCEPTIONS reference_is_initial = 1
                                                            OTHERS               = 2 ).
    IF sy-subrc <> 0.
      RAISE EXCEPTION TYPE z2ui5_cx_pdf_error
        EXPORTING
          val = `RTTI_REFERENCE_IS_INITIAL`.
    ENDIF.

    temp220 ?= lo_descr.
    result = temp220->attributes.

  ENDMETHOD.

  METHOD rtti_get_t_attri_by_any.

    DATA lo_struct        TYPE REF TO cl_abap_structdescr.
    DATA lo_type          TYPE REF TO cl_abap_typedescr.
    " declared, not CONV string( ) - see error_get_attributes
    DATA lv_absolute_name TYPE string.
        DATA temp221 TYPE REF TO cl_abap_structdescr.
        DATA temp222 TYPE REF TO cl_abap_structdescr.
        DATA temp674 TYPE REF TO cl_abap_tabledescr.
    FIELD-SYMBOLS <ls_attri_cache> TYPE z2ui5_cl_pdf_context=>ty_s_attri_cache.
      DATA temp223 TYPE z2ui5_cl_pdf_context=>ty_s_attri_cache.

    " describe_by_data never fails for a data object, and the reference case
    " is the one branch. The fallback chain that used to sit here - a second
    " describe_by_data_ref, then describe_by_name( val ) - could rescue no
    " input: the first only re-raised what the branch above had raised, and
    " a data object is no type name
    lo_type = cl_abap_typedescr=>describe_by_data( val ).
    IF lo_type->kind = cl_abap_typedescr=>kind_ref.
      " REFERENCE_IS_INITIAL - see rtti_get_t_attri_by_oref
      cl_abap_typedescr=>describe_by_data_ref( EXPORTING  p_data_ref           = val
                                               RECEIVING p_descr_ref           = lo_type
                                               EXCEPTIONS reference_is_initial = 1
                                                          OTHERS               = 2 ).
      IF sy-subrc <> 0.
        RAISE EXCEPTION TYPE z2ui5_cx_pdf_error
          EXPORTING
            val = `RTTI_REFERENCE_IS_INITIAL`.
      ENDIF.
    ENDIF.

    CASE lo_type->kind.
      WHEN cl_abap_typedescr=>kind_struct.

        temp221 ?= lo_type.
        lo_struct = temp221.
      WHEN cl_abap_typedescr=>kind_table.


        temp674 ?= lo_type.
        temp222 ?= temp674->get_table_line_type( ).
        lo_struct = temp222.
      WHEN OTHERS.
        lo_struct ?= lo_type.
    ENDCASE.

    " descriptor instances are singletons per type, so the identity check
    " guards against absolute names reused by other (local/anonymous) types
    lv_absolute_name = lo_struct->absolute_name.

    READ TABLE mt_attri_cache WITH KEY absolute_name = lv_absolute_name ASSIGNING <ls_attri_cache>.
    IF <ls_attri_cache> IS ASSIGNED AND <ls_attri_cache>-o_struct = lo_struct.
      result = <ls_attri_cache>-t_attri.
      RETURN.
    ENDIF.

    result = expand_components( lo_struct->get_components( ) ).

    IF <ls_attri_cache> IS ASSIGNED.
      <ls_attri_cache>-o_struct = lo_struct.
      <ls_attri_cache>-t_attri  = result.
    ELSE.

      CLEAR temp223.
      temp223-absolute_name = lv_absolute_name.
      temp223-o_struct = lo_struct.
      temp223-t_attri = result.
      INSERT temp223 INTO TABLE mt_attri_cache.
    ENDIF.

  ENDMETHOD.

  METHOD time_get_timestamp.
    GET TIME STAMP FIELD result.
  ENDMETHOD.

  METHOD x_raise.

    RAISE EXCEPTION TYPE z2ui5_cx_pdf_error
      EXPORTING
        val = v.

  ENDMETHOD.

  METHOD msg_get_t.

    result = msg_get_internal( val ).
    IF result IS INITIAL AND val2 IS NOT INITIAL.
      result = msg_get_internal( val2 ).
    ENDIF.

  ENDMETHOD.

  METHOD rtti_check_clike.

    CASE rtti_get_type_kind( val ).
      " typekind_clike/_csequence are generic kinds of formal parameters and
      " can never be returned for a concrete data object - list the concrete
      " character-like kinds (c, string, n, d, t) instead
      WHEN cl_abap_datadescr=>typekind_char OR
          cl_abap_datadescr=>typekind_string OR
          cl_abap_datadescr=>typekind_num OR
          cl_abap_datadescr=>typekind_date OR
          cl_abap_datadescr=>typekind_time.
        result = abap_true.
    ENDCASE.

  ENDMETHOD.

  METHOD rtti_check_printable.
    DATA lv_type_kind TYPE string.
    DATA temp9 TYPE xsdboolean.

    IF rtti_check_clike( val ) = abap_true.
      result = abap_true.
      RETURN.
    ENDIF.


    lv_type_kind = rtti_get_type_kind( val ).

    temp9 = boolc( lv_type_kind = cl_abap_datadescr=>typekind_hex OR rtti_check_typekind_number( lv_type_kind ) = abap_true ).
    result = temp9.

  ENDMETHOD.

  METHOD error_get_source_position.

    " typed like the EXPORTING parameters of get_source_position (syrepid is
    " CHAR40) - they are passed by reference, so a string would not be
    " type-compatible here
    DATA lv_program TYPE c LENGTH 40.
    DATA lv_include TYPE c LENGTH 40.
    DATA lv_line    TYPE i.

    IF val IS NOT BOUND.
      RETURN.
    ENDIF.

    " open-abap - the transpiled JS runtime behind the node tests - implements
    " get_source_position by reading a field that only the RAISE statement
    " writes, and fails with a JS TypeError for every other exception (a
    " runtime-thrown one, or one built with NEW). That error is not an ABAP
    " exception, so the TRY below cannot intercept it and the caller would go
    " down instead of reporting the error it was diagnosing. sy-saprl is
    " `OPEN` on that runtime and a real release everywhere else.
    IF sy_get( )-saprl = `OPEN`.
      RETURN.
    ENDIF.

    TRY.
        val->get_source_position( IMPORTING program_name = lv_program
                                            include_name = lv_include
                                            source_line  = lv_line ).
      CATCH cx_root ##NO_HANDLER.
        " never let the diagnostic be the reason a caller fails
    ENDTRY.

    IF lv_program IS INITIAL AND lv_line IS INITIAL.
      RETURN.
    ENDIF.

    result = c_trim( lv_program ).
    " the include is the interesting part for a class (...CM001 = the method
    " that raised); repeating it when it equals the program adds nothing
    IF lv_include IS NOT INITIAL AND lv_include <> lv_program.
      result = |{ result } / { c_trim( lv_include ) }|.
    ENDIF.
    IF lv_line IS NOT INITIAL.
      result = |{ result } / line { lv_line }|.
    ENDIF.

  ENDMETHOD.

  METHOD error_get_attributes.

    " declared, NOT `DATA(lv_name) = CONV string( lr_attri->name )`: a CONV
    " that is the whole right-hand side of an assignment is "Redundant
    " conversion for type STRING" in SLIN - the assignment converts by
    " itself. The variable stays a string on purpose: the RTTI name is a
    " CHAR field whose trailing blanks have no business in the rendered name
    DATA lv_name TYPE string.

    FIELD-SYMBOLS <comp> TYPE any.
        DATA lt_attri TYPE abap_attrdescr_tab.
    DATA temp256 LIKE LINE OF lt_attri.
    DATA lr_attri LIKE REF TO temp256.
      DATA temp257 TYPE z2ui5_cl_pdf_context=>ty_s_name_value.

    IF val IS NOT BOUND.
      RETURN.
    ENDIF.

    TRY.

        lt_attri = rtti_get_t_attri_by_oref( val ).
      CATCH cx_root.
        RETURN.
    ENDTRY.



    LOOP AT lt_attri REFERENCE INTO lr_attri "#EC CI_SORTSEQ
         WHERE visibility  = cv_objectdescr_public
           AND is_constant = abap_false
           AND is_class    = abap_false.

      CASE lr_attri->name.
          " rendered by the caller (PREVIOUS as the next chain entry,
          " KERNEL_ERRID as its own line) or without information value
        WHEN `PREVIOUS` OR `TEXTID` OR `IS_RESUMABLE` OR `KERNEL_ERRID`.
          CONTINUE.
      ENDCASE.

      lv_name = lr_attri->name.
      " UNASSIGN + IS ASSIGNED, not sy-subrc - see unassign_data for the
      " release behaviour (#1937). INSIDE A LOOP the stale-subrc reading is
      " not just "skipped one attribute": a failed ASSIGN leaves the symbol
      " on the PREVIOUS iteration's attribute, so a stale 0 renders that
      " value under this attribute's name - a wrong value in the error dump,
      " which is the one place a reader has nothing else to go by
      UNASSIGN <comp>.
      ASSIGN val->(lv_name) TO <comp>.
      IF <comp> IS NOT ASSIGNED.
        CONTINUE.
      ENDIF.
      IF rtti_check_printable( <comp> ) = abap_false OR <comp> IS INITIAL.
        CONTINUE.
      ENDIF.


      CLEAR temp257.
      temp257-n = lv_name.
      temp257-v = c_trim( |{ <comp> }| ).
      INSERT temp257 INTO TABLE result.
    ENDLOOP.

  ENDMETHOD.

  METHOD rtti_get_t_type_node_by_name.

    DATA lv_name TYPE string.
    DATA lo_type TYPE REF TO cl_abap_typedescr.
    DATA lo_data TYPE REF TO cl_abap_datadescr.

    lv_name = to_upper( condense( val ) ).
    IF lv_name IS INITIAL.
      RETURN.
    ENDIF.
    " the non-functional form: an unknown name comes back as sy-subrc
    cl_abap_typedescr=>describe_by_name( EXPORTING  p_name         = lv_name
                                         RECEIVING  p_descr_ref    = lo_type
                                         EXCEPTIONS type_not_found = 1
                                                    OTHERS         = 2 ).
    IF sy-subrc <> 0 OR lo_type IS NOT BOUND.
      RETURN.
    ENDIF.
    IF    lo_type->kind <> cl_abap_typedescr=>kind_elem
      AND lo_type->kind <> cl_abap_typedescr=>kind_struct
      AND lo_type->kind <> cl_abap_typedescr=>kind_table.
      RETURN.
    ENDIF.
    lo_data ?= lo_type.
    rtti_type_node_add( EXPORTING type   = lo_data
                                  parent = 0
                                  name   = ``
                                  depth  = depth
                        CHANGING  result = result ).

  ENDMETHOD.

  METHOD rtti_type_node_add.

    DATA ls_node      TYPE ty_s_type_node.
    DATA lo_structure TYPE REF TO cl_abap_structdescr.
    DATA lo_table     TYPE REF TO cl_abap_tabledescr.
    DATA lo_element   TYPE REF TO cl_abap_elemdescr.

    CASE type->kind.

      WHEN cl_abap_typedescr=>kind_struct.
        ls_node-id     = lines( result ) + 1.
        ls_node-parent = parent.
        ls_node-name   = name.
        ls_node-kind   = `S`.
        INSERT ls_node INTO TABLE result.
        IF depth < 0.
          RETURN.
        ENDIF.
        lo_structure ?= type.
        rtti_type_node_comps( EXPORTING type   = lo_structure
                                        parent = ls_node-id
                                        depth  = depth - 1
                              CHANGING  result = result ).

      WHEN cl_abap_typedescr=>kind_table.
        ls_node-id     = lines( result ) + 1.
        ls_node-parent = parent.
        ls_node-name   = name.
        ls_node-kind   = `T`.
        INSERT ls_node INTO TABLE result.
        IF depth < 0.
          RETURN.
        ENDIF.
        lo_table ?= type.
        rtti_type_node_add( EXPORTING type   = lo_table->get_table_line_type( )
                                      parent = ls_node-id
                                      name   = ``
                                      depth  = depth - 1
                            CHANGING  result = result ).

      WHEN cl_abap_typedescr=>kind_elem.
        lo_element ?= type.
        ls_node-id       = lines( result ) + 1.
        ls_node-parent   = parent.
        ls_node-name     = name.
        ls_node-kind     = `E`.
        ls_node-decimals = lo_element->decimals.
        CASE lo_element->type_kind.
          WHEN cl_abap_typedescr=>typekind_char.
            ls_node-type   = `C`.
            ls_node-length = lo_element->output_length.
          WHEN cl_abap_typedescr=>typekind_num.
            ls_node-type   = `N`.
            ls_node-length = lo_element->output_length.
          WHEN cl_abap_typedescr=>typekind_packed.
            ls_node-type   = `P`.
            ls_node-length = lo_element->length.
          WHEN cl_abap_typedescr=>typekind_hex.
            ls_node-type   = `X`.
            ls_node-length = lo_element->length.
          WHEN cl_abap_typedescr=>typekind_date.
            ls_node-type = `D`.
          WHEN cl_abap_typedescr=>typekind_time.
            ls_node-type = `T`.
          WHEN cl_abap_typedescr=>typekind_float.
            ls_node-type = `F`.
          WHEN cl_abap_typedescr=>typekind_int.
            ls_node-type = `I`.
          WHEN cl_abap_typedescr=>typekind_int1.
            ls_node-type = `INT1`.
          WHEN cl_abap_typedescr=>typekind_int2.
            ls_node-type = `INT2`.
          WHEN cl_abap_typedescr=>typekind_string.
            ls_node-type = `STRING`.
          WHEN cl_abap_typedescr=>typekind_xstring.
            ls_node-type = `XSTRING`.
          WHEN cl_abap_typedescr=>typekind_decfloat16.
            ls_node-type = `DECFLOAT16`.
          WHEN cl_abap_typedescr=>typekind_decfloat34.
            ls_node-type = `DECFLOAT34`.
          " the kinds of INT8 and UTCLONG by their value: their constants
          " are younger than release 7.02
          WHEN '8'.
            ls_node-type = `INT8`.
          WHEN 'p'.
            ls_node-type = `UTCLONG`.
          WHEN OTHERS.
            CLEAR ls_node-type.
        ENDCASE.
        INSERT ls_node INTO TABLE result.

    ENDCASE.

  ENDMETHOD.

  METHOD rtti_type_node_comps.

    DATA lt_component TYPE cl_abap_structdescr=>component_table.
    DATA ls_component TYPE LINE OF cl_abap_structdescr=>component_table.
    DATA lo_include   TYPE REF TO cl_abap_structdescr.

    lt_component = type->get_components( ).
    LOOP AT lt_component INTO ls_component.
      IF ls_component-as_include = abap_true.
        " the components of an include are those of the structure
        lo_include ?= ls_component-type.
        rtti_type_node_comps( EXPORTING type   = lo_include
                                        parent = parent
                                        depth  = depth
                              CHANGING  result = result ).
      ELSE.
        rtti_type_node_add( EXPORTING type   = ls_component-type
                                      parent = parent
                                      name   = ls_component-name
                                      depth  = depth
                            CHANGING  result = result ).
      ENDIF.
    ENDLOOP.

  ENDMETHOD.

  METHOD rtti_create_data_by_nodes.

    DATA ls_node TYPE ty_s_type_node.
    DATA lo_type TYPE REF TO cl_abap_datadescr.

    LOOP AT val INTO ls_node WHERE parent = 0.
      EXIT.
    ENDLOOP.
    IF ls_node-id IS INITIAL.
      RETURN.
    ENDIF.
    lo_type = rtti_type_node_descr( val = val
                                    id  = ls_node-id ).
    CREATE DATA result TYPE HANDLE lo_type.

  ENDMETHOD.

  METHOD rtti_type_node_descr.

    DATA ls_node      TYPE ty_s_type_node.
    DATA ls_child     TYPE ty_s_type_node.
    DATA lt_component TYPE cl_abap_structdescr=>component_table.
    DATA ls_component TYPE LINE OF cl_abap_structdescr=>component_table.
    DATA lo_type      TYPE REF TO cl_abap_typedescr.
    DATA lv_length    TYPE i.
    DATA lv_type      TYPE string.

    DATA temp259 LIKE sy-subrc.
    DATA temp260 LIKE sy-subrc.
    FIELD-SYMBOLS <temp261> LIKE LINE OF val.
    DATA temp262 LIKE sy-tabix.
          DATA temp263 TYPE string.
          DATA temp676 LIKE sy-subrc.
          DATA temp677 LIKE sy-subrc.
    temp260 = sy-subrc.
    READ TABLE val WITH KEY id = id TRANSPORTING NO FIELDS.
    temp259 = sy-subrc.
    sy-subrc = temp260.
    IF NOT temp259 = 0.
      result = cl_abap_elemdescr=>get_string( ).
      RETURN.
    ENDIF.


    temp262 = sy-tabix.
    READ TABLE val WITH KEY id = id ASSIGNING <temp261>.
    sy-tabix = temp262.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    ls_node = <temp261>.

    CASE ls_node-kind.

      WHEN `S`.
        LOOP AT val INTO ls_child WHERE parent = ls_node-id.

          temp263 = to_upper( ls_child-name ).


          temp677 = sy-subrc.
          READ TABLE lt_component WITH KEY name = temp263 TRANSPORTING NO FIELDS.
          temp676 = sy-subrc.
          sy-subrc = temp677.
          IF ls_child-name IS INITIAL OR temp676 = 0.
            CONTINUE.
          ENDIF.
          CLEAR ls_component.
          ls_component-name = to_upper( ls_child-name ).
          ls_component-type = rtti_type_node_descr( val = val
                                                    id  = ls_child-id ).
          INSERT ls_component INTO TABLE lt_component.
        ENDLOOP.
        IF lt_component IS INITIAL.
          result = cl_abap_elemdescr=>get_string( ).
        ELSE.
          result = cl_abap_structdescr=>create( lt_component ).
        ENDIF.

      WHEN `T`.
        CLEAR ls_child.
        LOOP AT val INTO ls_child WHERE parent = ls_node-id.
          EXIT.
        ENDLOOP.
        IF ls_child-id IS NOT INITIAL.
          result = cl_abap_tabledescr=>create( rtti_type_node_descr( val = val
                                                                     id  = ls_child-id ) ).
        ELSE.
          result = cl_abap_tabledescr=>create( cl_abap_elemdescr=>get_string( ) ).
        ENDIF.

      WHEN `D`.
        lv_type = to_upper( ls_node-type ).
        cl_abap_typedescr=>describe_by_name( EXPORTING  p_name         = lv_type
                                             RECEIVING  p_descr_ref    = lo_type
                                             EXCEPTIONS type_not_found = 1
                                                        OTHERS         = 2 ).
        IF sy-subrc = 0 AND lo_type IS BOUND
            AND ( lo_type->kind = cl_abap_typedescr=>kind_elem
               OR lo_type->kind = cl_abap_typedescr=>kind_struct
               OR lo_type->kind = cl_abap_typedescr=>kind_table ).
          result ?= lo_type.
        ELSE.
          result = cl_abap_elemdescr=>get_string( ).
        ENDIF.

      WHEN OTHERS.
        lv_length = ls_node-length.
        lv_type = to_upper( ls_node-type ).
        CASE lv_type.
          WHEN `C`.
            IF lv_length <= 0.
              lv_length = 1.
            ENDIF.
            result = cl_abap_elemdescr=>get_c( lv_length ).
          WHEN `N`.
            IF lv_length <= 0.
              lv_length = 1.
            ENDIF.
            result = cl_abap_elemdescr=>get_n( lv_length ).
          WHEN `X`.
            IF lv_length <= 0.
              lv_length = 1.
            ENDIF.
            result = cl_abap_elemdescr=>get_x( lv_length ).
          WHEN `P`.
            IF lv_length <= 0.
              lv_length = 8.
            ENDIF.
            result = cl_abap_elemdescr=>get_p( p_length   = lv_length
                                               p_decimals = ls_node-decimals ).
          WHEN `D`.
            result = cl_abap_elemdescr=>get_d( ).
          WHEN `T`.
            result = cl_abap_elemdescr=>get_t( ).
          WHEN `F`.
            result = cl_abap_elemdescr=>get_f( ).
          WHEN `I` OR `INT1` OR `INT2` OR `INT8`.
            result = cl_abap_elemdescr=>get_i( ).
          WHEN `XSTRING`.
            result = cl_abap_elemdescr=>get_xstring( ).
          WHEN OTHERS.
            result = cl_abap_elemdescr=>get_string( ).
        ENDCASE.

    ENDCASE.

  ENDMETHOD.

  METHOD rtti_check_typekind_number.

    CASE val.
      WHEN cl_abap_typedescr=>typekind_int
          OR cl_abap_typedescr=>typekind_int1
          OR cl_abap_typedescr=>typekind_int2
          OR cl_abap_typedescr=>typekind_packed
          OR cl_abap_typedescr=>typekind_float
          OR cl_abap_typedescr=>typekind_decfloat16
          OR cl_abap_typedescr=>typekind_decfloat34
          OR `8`.
        result = abap_true.
    ENDCASE.

  ENDMETHOD.

  METHOD c_pad_left.
    DATA lv_missing TYPE i.
    DATA temp311 TYPE string.
    DATA temp681 TYPE string.
    DATA lv_pad LIKE temp681.
    result = val.

    lv_missing = len - strlen( result ).
    IF lv_missing <= 0.
      RETURN.
    ENDIF.
    " pad is TYPE c - space value would be trimmed by && (same as c_pad_right fix)

    temp311 = pad.

    IF pad IS INITIAL.
      temp681 = ` `.
    ELSE.
      temp681 = temp311.
    ENDIF.

    lv_pad = temp681.
    " exactly the missing characters, also for a pad of several characters
    result = substring( val = repeat( val = lv_pad
                                      occ = lv_missing )
                        len = lv_missing ) && result.
  ENDMETHOD.

  METHOD check_abap_cloud.

    IF gv_check_cloud_cached = abap_true.
      result = gv_check_cloud.
      RETURN.
    ENDIF.

    TRY.
        cl_abap_typedescr=>describe_by_name( `T100` ).
        gv_check_cloud = abap_false.
      CATCH cx_root.
        gv_check_cloud = abap_true.
    ENDTRY.
    gv_check_cloud_cached = abap_true.
    result = gv_check_cloud.

  ENDMETHOD.

  METHOD sy_get.

    result-datum = sy-datum.
    result-uzeit = sy-uzeit.
    result-uname = sy-uname.
    result-sysid = sy-sysid.
    result-saprl = sy-saprl.

  ENDMETHOD.

  METHOD conv_decode_x_base64.
    DATA lv_web_http_name TYPE c LENGTH 19.
    DATA classname        TYPE c LENGTH 15.
    DATA lx_first         TYPE REF TO cx_root.

    TRY.

        lv_web_http_name = `CL_WEB_HTTP_UTILITY`.
        CALL METHOD (lv_web_http_name)=>(`DECODE_X_BASE64`)
          EXPORTING
            encoded = val
          RECEIVING
            decoded = result.
        RETURN.

      CATCH cx_root INTO lx_first ##NO_HANDLER.
        " the cause is chained below if the classic API fails too - the
        " two-TRY shape of conv_get_string_by_xstring, reasoning there
    ENDTRY.

    TRY.

        classname = `CL_HTTP_UTILITY`.
        CALL METHOD (classname)=>(`DECODE_X_BASE64`)
          EXPORTING
            encoded = val
          RECEIVING
            decoded = result.

      CATCH cx_root.
        RAISE EXCEPTION TYPE z2ui5_cx_pdf_error
          EXPORTING
            val      = `UNSUPPORTED_BASE64_API - neither CL_WEB_HTTP_UTILITY nor CL_HTTP_UTILITY could decode here`
            previous = lx_first.
    ENDTRY.

  ENDMETHOD.

  METHOD conv_encode_x_base64.
    DATA lv_web_http_name TYPE c LENGTH 19.
    DATA classname        TYPE c LENGTH 15.
    DATA lx_first         TYPE REF TO cx_root.

    TRY.

        lv_web_http_name = `CL_WEB_HTTP_UTILITY`.
        CALL METHOD (lv_web_http_name)=>(`ENCODE_X_BASE64`)
          EXPORTING
            unencoded = val
          RECEIVING
            encoded   = result.
        RETURN.

      CATCH cx_root INTO lx_first ##NO_HANDLER.
        " see conv_decode_x_base64
    ENDTRY.

    TRY.

        classname = `CL_HTTP_UTILITY`.
        CALL METHOD (classname)=>(`ENCODE_X_BASE64`)
          EXPORTING
            unencoded = val
          RECEIVING
            encoded   = result.

      CATCH cx_root.
        RAISE EXCEPTION TYPE z2ui5_cx_pdf_error
          EXPORTING
            val      = `UNSUPPORTED_BASE64_API - neither CL_WEB_HTTP_UTILITY nor CL_HTTP_UTILITY could encode here`
            previous = lx_first.
    ENDTRY.

  ENDMETHOD.

  METHOD conv_get_string_by_xstring.

    DATA lv_invalid TYPE abap_bool.

    " UTF-8 through the code-page method: one implementation of the two
    " conversion APIs and their fallback, not two
    conv_get_string_by_xstring_cp( EXPORTING val      = val
                                             codepage = `UTF-8`
                                             encoding = `UTF-8`
                                   IMPORTING result   = result
                                             invalid  = lv_invalid ).
    IF lv_invalid = abap_true.
      RAISE EXCEPTION TYPE z2ui5_cx_pdf_error
        EXPORTING
          val = `INVALID_UTF8 - the bytes are no valid UTF-8`.
    ENDIF.

  ENDMETHOD.

  METHOD conv_get_xstring_by_string.

    DATA conv           TYPE REF TO object.
    DATA conv_codepage  TYPE c LENGTH 21.
    DATA conv_out_class TYPE c LENGTH 19.
    DATA lx_first       TYPE REF TO cx_root.

    TRY.

        conv_codepage = `CL_ABAP_CONV_CODEPAGE`.
        CALL METHOD (conv_codepage)=>create_out
          RECEIVING
            instance = conv.

        CALL METHOD conv->(`IF_ABAP_CONV_OUT~CONVERT`)
          EXPORTING
            source = val
          RECEIVING
            result = result.
        RETURN.

      CATCH cx_root INTO lx_first ##NO_HANDLER.
        " deliberate, same as conv_get_string_by_xstring: the capture is the
        " handling, the fall-through is the point
    ENDTRY.

    " Guarded for the same reason as its counterpart above: an unguarded
    " fallback let a raw dynamic-call exception out of a utility method.
    TRY.

        conv_out_class = `CL_ABAP_CONV_OUT_CE`.
        CALL METHOD (conv_out_class)=>create
          EXPORTING
            encoding = `UTF-8`
          RECEIVING
            conv     = conv.

        CALL METHOD conv->(`CONVERT`)
          EXPORTING
            data   = val
          IMPORTING
            buffer = result.

      CATCH cx_root.
        RAISE EXCEPTION TYPE z2ui5_cx_pdf_error
          EXPORTING
            val      = |UNSUPPORTED_CODEPAGE_API - neither CL_ABAP_CONV_CODEPAGE | &&
                       |nor CL_ABAP_CONV_OUT_CE could convert here|
            previous = lx_first.
    ENDTRY.

  ENDMETHOD.

  METHOD uuid_get_c32.
    DATA lv_uuid      TYPE c LENGTH 32.
    DATA lv_classname TYPE string.
    DATA lv_fm        TYPE string.
        DATA lx_uuid TYPE REF TO cx_root.

    TRY.

        TRY.

            lv_classname = `CL_SYSTEM_UUID`.
            CALL METHOD (lv_classname)=>if_system_uuid_static~create_uuid_c32
              RECEIVING
                uuid = lv_uuid.

          CATCH cx_root.

            lv_fm = `GUID_CREATE`.
            " error_message: a message the module sends would otherwise end
            " the request, which no CATCH reaches
            CALL FUNCTION lv_fm
              IMPORTING
                ev_guid_32    = lv_uuid
              EXCEPTIONS
                error_message = 1
                OTHERS        = 2.
            IF sy-subrc <> 0.
              RAISE EXCEPTION TYPE z2ui5_cx_pdf_error
                EXPORTING
                  val = `GUID_CREATE_FAILED`.
            ENDIF.

        ENDTRY.

        result = lv_uuid.


      CATCH cx_root INTO lx_uuid.
        " both UUID mechanisms failed - raise the framework exception so the
        " consumer's single top-level catch can turn it into a handled error.
        " ASSERT would raise the uncatchable ASSERTION_FAILED and bypass that
        " catch (short dump instead of a handled error response).
        " z2ui5_cx_pdf_error reads a uuid when it renders its full report,
        " so a renderer running while the raise below is on its way would
        " re-enter this method. gv_uuid_failed makes that nested call return an
        " empty UUID instead of raising again.
        IF gv_uuid_failed = abap_true.
          RETURN.
        ENDIF.
        gv_uuid_failed = abap_true.
        TRY.
            RAISE EXCEPTION TYPE z2ui5_cx_pdf_error
              EXPORTING
                val = lx_uuid.
          CLEANUP.
            CLEAR gv_uuid_failed.
        ENDTRY.
    ENDTRY.
  ENDMETHOD.

  METHOD msg_get_internal.
        FIELD-SYMBOLS <tab> TYPE ANY TABLE.
        DATA lt_attri TYPE abap_component_tab.
        DATA temp345 TYPE ty_s_msg.
        DATA ls_result LIKE temp345.
        DATA temp346 LIKE LINE OF lt_attri.
        DATA ls_attri LIKE REF TO temp346.
          FIELD-SYMBOLS <comp> TYPE any.
          DATA temp347 TYPE z2ui5_cl_pdf_context=>ty_s_msg.

    CASE rtti_get_type_kind( val ).

      WHEN cl_abap_datadescr=>typekind_table.

        " guarded like data_render_tab and data_get_headline - handing an
        " UNASSIGNED symbol to the method below is a GETWA_NOT_ASSIGNED
        " dump. No messages then, which is what "nothing in here is a
        " message" means to the caller: it falls back to the data renderer
        ASSIGN val TO <tab>.
        IF <tab> IS NOT ASSIGNED.
          RETURN.
        ENDIF.
        result = msg_get_internal_tab( <tab> ).

      WHEN cl_abap_datadescr=>typekind_struct1 OR cl_abap_datadescr=>typekind_struct2.

        IF val IS INITIAL.
          RETURN.
        ENDIF.

        IF iv_check_rap = abap_true AND check_is_rap_struct( val ) = abap_true.
          result = msg_get_rap( val ).
          RETURN.
        ENDIF.


        lt_attri = rtti_get_t_attri_by_any( val ).


        CLEAR temp345.

        ls_result = temp345.


        LOOP AT lt_attri REFERENCE INTO ls_attri.

          ASSIGN COMPONENT ls_attri->name OF STRUCTURE val TO <comp>.
          IF sy-subrc <> 0.
            CONTINUE.
          ENDIF.

          " only an ITEM that can HOLD messages is the envelope's payload -
          " a table, a structure or an object (the BALI item). A plain
          " ITEM field (a position number) became the whole message and
          " dropped the structure's other fields
          IF ls_attri->name = `ITEM` AND check_msg_container( <comp> ) = abap_true.
            result = msg_get_internal( <comp> ).
            RETURN.
          ENDIF.
          ls_result = msg_map( name = ls_attri->name
                               val  = <comp>
                               msg  = ls_result ).

        ENDLOOP.
        " a T100 message is a class AND a number. A component called ID
        " alone is the key column of any business row - built into a
        " message, it gave `I:0001:` (a missing class still answers a text)
        " and the data never reached the data renderer it was meant for
        IF ls_result-text IS INITIAL AND ls_result-id IS NOT INITIAL AND ls_result-no IS NOT INITIAL.
          ls_result-id = to_upper( ls_result-id ).
          MESSAGE ID ls_result-id TYPE `I` NUMBER ls_result-no
                  WITH ls_result-v1 ls_result-v2 ls_result-v3 ls_result-v4
                  INTO ls_result-text.
        ENDIF.
        INSERT ls_result INTO TABLE result.

      WHEN cl_abap_datadescr=>typekind_oref.
        " an unbound reference carries no message - guarded like the struct
        " and table branches guard theirs. Unguarded it fell through the
        " three handlers of msg_get_by_oref into a describe on the null
        " reference, and message_box_display( unbound ) ended in a 500
        " instead of the documented silence
        IF val IS NOT INITIAL.
          result = msg_get_by_oref( val ).
        ENDIF.

      WHEN OTHERS.

        " skip an empty character value like the struct branch does -
        " otherwise msg_get_t's val2 fallback can never take over and the
        " caller renders a message box with blank text
        IF rtti_check_clike( val ) IS NOT INITIAL AND val IS NOT INITIAL.

          CLEAR temp347.
          temp347-text = val.
          INSERT temp347 INTO TABLE result.
        ENDIF.
    ENDCASE.

  ENDMETHOD.

  METHOD msg_get_by_oref.
        DATA temp348 TYPE REF TO cx_root.
        DATA lx LIKE temp348.
        DATA temp349 TYPE z2ui5_cl_pdf_context=>ty_s_msg.
    DATA obj TYPE REF TO object.
    DATA lr_tab TYPE REF TO data.
    FIELD-SYMBOLS <tab> TYPE any.
    DATA temp350 TYPE z2ui5_cl_pdf_context=>ty_s_msg.

    " four shapes, tried in turn and each on its own level - the nested
    " TRY/CATCH pyramid this used to be carried the attribute mapping twice,
    " three CATCH blocks deep, one fix away from drifting. Every attempt
    " that fails falls through to the next; the last one cannot fail
    " quietly, it maps whatever public attributes the object has

    " 1. an exception: its text, and its public attributes over it
    TRY.

        temp348 ?= val.

        lx = temp348.

        CLEAR temp349.
        temp349-type = `E`.
        temp349-text = lx->get_text( ).
        INSERT msg_get_by_oref_attri( io_obj = lx
                                      is_msg = temp349 ) INTO TABLE result.
        RETURN.
      CATCH cx_root ##NO_HANDLER.
    ENDTRY.


    obj = val.



    " 2. an application log (IF_BALI_LOG)
    TRY.
        CREATE DATA lr_tab TYPE (`if_bali_log=>ty_item_table`).
        ASSIGN lr_tab->* TO <tab>.
        CALL METHOD obj->(`IF_BALI_LOG~GET_ALL_ITEMS`)
          RECEIVING
            item_table = <tab>.
        INSERT LINES OF msg_get_internal( <tab> ) INTO TABLE result.
        RETURN.
      CATCH cx_root ##NO_HANDLER.
    ENDTRY.

    " 3. a logger (ZIF_LOGGER)
    TRY.
        CREATE DATA lr_tab TYPE (`BAPIRETTAB`).
        ASSIGN lr_tab->* TO <tab>.
        CALL METHOD obj->(`ZIF_LOGGER~EXPORT_TO_TABLE`)
          RECEIVING
            rt_bapiret = <tab>.
        INSERT LINES OF msg_get_internal( <tab> ) INTO TABLE result.
        RETURN.
      CATCH cx_root ##NO_HANDLER.
    ENDTRY.

    " 4. any object: whatever public attributes carry a message part

    CLEAR temp350.
    INSERT msg_get_by_oref_attri( io_obj = obj
                                  is_msg = temp350 ) INTO TABLE result.

  ENDMETHOD.

  METHOD msg_map.

    result = msg.

    " The value is a component of an ARBITRARY structure: msg_get_internal
    " walks whatever an app hands to message_box_display( ) and maps every
    " component BY NAME. A business structure with a component that happens
    " to be called TEXT, ID, TYPE or V1 and is a TABLE, a nested structure
    " or a reference is not a message part - and the assignments below are
    " no class-based exception for it, they are a MOVE type conflict
    " (OBJECTS_MOVE_NOT_SUPPORTED on a system, "table, no header line" in
    " the transpiled runtime). So the box that was supposed to REPORT a
    " problem was the crash: nothing between here and the app's own main( )
    " catches it, and the roundtrip ended as a 500.
    " Decided BEFORE anything is assigned, which is the same rule
    " z2ui5_cl_ui5_srv_model=>delta_apply_field follows for the same reason
    " - a runtime error cannot be caught after the fact. A skipped component
    " simply is not a message part: the entry ends up without a text,
    " ui5_msg_box_format drops it, and the caller falls back to the DATA
    " renderer, which shows the whole structure including that component
    IF rtti_check_printable( val ) = abap_false.
      RETURN.
    ENDIF.

    CASE name.
      WHEN `ID` OR `MSGID` OR `ARBGB`.
        result-id = val.
      WHEN `NO` OR `NUMBER` OR `MSGNO` OR `TXTNR`.
        result-no = val.
      WHEN `MESSAGE` OR `TEXT`.
        result-text = val.
      WHEN `TYPE` OR `MSGTY` OR `M_SEVERITY`.
        result-type = val.
      WHEN `MESSAGE_V1` OR `MSGV1` OR `V1`.
        result-v1 = val.
      WHEN `MESSAGE_V2` OR `MSGV2` OR `V2`.
        result-v2 = val.
      WHEN `MESSAGE_V3` OR `MSGV3` OR `V3`.
        result-v3 = val.
      WHEN `MESSAGE_V4` OR `MSGV4` OR `V4`.
        result-v4 = val.
      WHEN `TIME_STMP`.
        " the one target that is not a string: a printable but non-numeric
        " value (`2026-09-16 10:00` in a char field of that name) converts
        " into the packed timestamp with CX_SY_CONVERSION_NO_NUMBER, which
        " is catchable where the MOVE conflict above is not - caught, and
        " the entry keeps no timestamp rather than costing the whole box
        TRY.
            result-timestampl = val.
          CATCH cx_root ##NO_HANDLER.
        ENDTRY.
    ENDCASE.

  ENDMETHOD.

  METHOD check_is_rap_struct.

    DATA lt_attri TYPE abap_component_tab.
    DATA temp351 LIKE LINE OF lt_attri.
    DATA ls_attri LIKE REF TO temp351.
          DATA temp352 TYPE REF TO cl_abap_tabledescr.
          DATA lo_line TYPE REF TO cl_abap_datadescr.
          DATA temp353 TYPE REF TO cl_abap_structdescr.
          DATA lt_comps TYPE abap_component_tab.
          DATA temp354 LIKE LINE OF lt_comps.
          DATA ls_comp LIKE REF TO temp354.
    lt_attri = rtti_get_t_attri_by_any( val ).



    LOOP AT lt_attri REFERENCE INTO ls_attri.
      CASE ls_attri->name.
        WHEN `%MSG` OR `%FAIL` OR `%OTHER`.
          result = abap_true.
          RETURN.
      ENDCASE.
    ENDLOOP.

    LOOP AT lt_attri REFERENCE INTO ls_attri.
      " the component's descriptor is already in the attribute table - no
      " ASSIGN and no describe_by_data per component
      IF ls_attri->type->kind <> cl_abap_typedescr=>kind_table.
        CONTINUE.
      ENDIF.

      TRY.

          temp352 ?= ls_attri->type.

          lo_line = temp352->get_table_line_type( ).
          IF lo_line->kind <> cl_abap_typedescr=>kind_struct.
            CONTINUE.
          ENDIF.

          temp353 ?= lo_line.

          lt_comps = temp353->get_components( ).


          LOOP AT lt_comps REFERENCE INTO ls_comp.
            IF ls_comp->name = `%MSG` OR ls_comp->name = `%FAIL`.
              result = abap_true.
              RETURN.
            ENDIF.
          ENDLOOP.
        CATCH cx_root ##NO_HANDLER.
      ENDTRY.
    ENDLOOP.

  ENDMETHOD.

  METHOD msg_get_rap.

    DATA lv_kind TYPE string.
    DATA lv_is_row TYPE abap_bool.
    DATA lt_attri TYPE abap_component_tab.
    DATA temp355 LIKE LINE OF lt_attri.
    DATA ls_attri LIKE REF TO temp355.
      FIELD-SYMBOLS <tab> TYPE any.
      FIELD-SYMBOLS <ftab> TYPE ANY TABLE.
      DATA temp356 TYPE REF TO cl_abap_tabledescr.
      DATA lo_line TYPE REF TO cl_abap_datadescr.
      FIELD-SYMBOLS <row> TYPE ANY.
    lv_kind = rtti_get_type_kind( val ).
    IF lv_kind <> cl_abap_datadescr=>typekind_struct1
        AND lv_kind <> cl_abap_datadescr=>typekind_struct2.
      RETURN.
    ENDIF.


    msg_get_rap_row( EXPORTING val         = val
                               entity_name = entity_name
                     IMPORTING messages    = result
                               is_row      = lv_is_row ).
    IF lv_is_row = abap_true.
      RETURN.
    ENDIF.


    lt_attri = rtti_get_t_attri_by_any( val ).


    LOOP AT lt_attri REFERENCE INTO ls_attri.

      ASSIGN COMPONENT ls_attri->name OF STRUCTURE val TO <tab>.
      IF sy-subrc <> 0.
        CONTINUE.
      ENDIF.
      IF rtti_get_type_kind( <tab> ) <> cl_abap_datadescr=>typekind_table.
        CONTINUE.
      ENDIF.

      " guarded like data_render_tab, msg_get_internal and
      " data_get_headline - and here the symbol is LOOP-CARRIED, so an
      " ASSIGN that fails leaves it on the PREVIOUS component's table and
      " the rows below would be read out of that one

      UNASSIGN <ftab>.
      ASSIGN <tab> TO <ftab>.
      IF <ftab> IS NOT ASSIGNED.
        CONTINUE.
      ENDIF.

      " the row kind is a property of the table TYPE - decided once per
      " table, not asked of every row (same idea as msg_get_internal_tab)

      temp356 ?= ls_attri->type.

      lo_line = temp356->get_table_line_type( ).

      LOOP AT <ftab> ASSIGNING <row>.
        IF lo_line->type_kind = cl_abap_datadescr=>typekind_oref.
          IF <row> IS NOT INITIAL.
            TRY.
                INSERT LINES OF msg_get_t( <row> ) INTO TABLE result.
              CATCH cx_root ##NO_HANDLER.
            ENDTRY.
          ENDIF.
        ELSE.
          INSERT LINES OF msg_get_rap( val         = <row>
                                       entity_name = ls_attri->name ) INTO TABLE result.
        ENDIF.
      ENDLOOP.
    ENDLOOP.

  ENDMETHOD.

  METHOD msg_get_rap_row.
    DATA lv_meta_built TYPE abap_bool.
    DATA lt_meta TYPE ty_t_name_value.
    FIELD-SYMBOLS <msg> TYPE any.
            DATA lt_one TYPE z2ui5_cl_pdf_context=>ty_t_msg.
            FIELD-SYMBOLS <m> LIKE LINE OF lt_one.
    FIELD-SYMBOLS <fail> TYPE any.
      FIELD-SYMBOLS <cause> TYPE any.
        DATA lv_cause TYPE i.
        DATA lv_text TYPE string.
        DATA temp357 TYPE z2ui5_cl_pdf_context=>ty_s_msg.
    CLEAR messages.
    is_row = abap_false.

    " the meta block is built LAZILY: msg_get_rap_meta walks the row's
    " components three times over (element/action/tky scans), and the
    " common row in a RAP response table carries neither a filled %MSG nor
    " a %FAIL - building the block up front threw that work away per row




    ASSIGN COMPONENT `%MSG` OF STRUCTURE val TO <msg>.
    IF sy-subrc = 0.
      is_row = abap_true.
      IF <msg> IS NOT INITIAL.
        lt_meta = msg_get_rap_meta( val ).
        lv_meta_built = abap_true.
        TRY.

            lt_one = msg_get_t( <msg> ).

            LOOP AT lt_one ASSIGNING <m>.
              <m>-t_meta = lt_meta.
            ENDLOOP.
            INSERT LINES OF lt_one INTO TABLE messages.
          CATCH cx_root ##NO_HANDLER.
        ENDTRY.
      ENDIF.
    ENDIF.


    ASSIGN COMPONENT `%FAIL` OF STRUCTURE val TO <fail>.
    IF sy-subrc = 0.
      is_row = abap_true.

      ASSIGN COMPONENT `CAUSE` OF STRUCTURE <fail> TO <cause>.
      IF sy-subrc = 0.
        IF lv_meta_built = abap_false.
          lt_meta = msg_get_rap_meta( val ).
        ENDIF.
        " %FAIL-CAUSE is the enumeration IF_ABAP_BEHV=>T_FAIL_CAUSE (base
        " type i). An enumerated value does not convert to i - a plain MOVE
        " is the runtime error UC_OBJECTS_NOT_CONVERTIBLE - so it is read by
        " its name (a string template writes the name) and mapped to the
        " base value. Type kind `k` is the enumeration (literal: the
        " constant typekind_enum does not exist on 7.02).

        IF cl_abap_typedescr=>describe_by_data( <cause> )->type_kind = `k`.
          lv_cause = msg_get_rap_cause_value( |{ <cause> }| ).
        ELSE.
          lv_cause = <cause>.
        ENDIF.

        lv_text = msg_get_rap_fail_text( lv_cause ).
        IF entity_name IS NOT INITIAL.
          lv_text = |{ entity_name }: { lv_text }|.
        ENDIF.

        CLEAR temp357.
        temp357-type = `E`.
        temp357-text = lv_text.
        temp357-t_meta = lt_meta.
        INSERT temp357 INTO TABLE messages.
      ENDIF.
    ENDIF.
  ENDMETHOD.

  METHOD get_comp_str.

    " printable first, then the assignment: the component comes out of a
    " structure this class did not declare, and a table or a nested
    " structure into a string is a MOVE type conflict, not an exception -
    " see msg_map, which learnt it the expensive way.
    " One chained AND and not the nested IFs z2ui5_cl_ui5_handler=>
    " request_context_info argues for: abaplint's if_in_if refuses the
    " nesting here (nothing sits between the two tests), and the second
    " operand is safe on a failed ASSIGN either way - ABAP evaluates a
    " logical expression left to right and stops once the result is decided
    FIELD-SYMBOLS <comp> TYPE any.
    ASSIGN COMPONENT comp OF STRUCTURE val TO <comp>.
    IF sy-subrc = 0 AND rtti_check_printable( <comp> ) = abap_true.
      result = <comp>.
    ENDIF.

  ENDMETHOD.

  METHOD scan_flag_prefix.

    DATA lv_kind TYPE string.
    DATA temp358 TYPE string.
    DATA lv_prefix LIKE temp358.
    DATA lv_off TYPE i.
      FIELD-SYMBOLS <sub> TYPE any.
    DATA lv_len TYPE i.
    DATA lt_attri TYPE abap_component_tab.
    DATA temp359 LIKE LINE OF lt_attri.
    DATA ls_attri LIKE REF TO temp359.
      FIELD-SYMBOLS <flag> TYPE any.
    lv_kind = rtti_get_type_kind( val ).
    IF lv_kind <> cl_abap_datadescr=>typekind_struct1
        AND lv_kind <> cl_abap_datadescr=>typekind_struct2.
      RETURN.
    ENDIF.

    " a `-` in the prefix is a path, not part of a component name - no
    " component name can contain one: %ELEMENT-<field> and
    " %OP-%ACTION-<name> are components of the NESTED structures %ELEMENT
    " and %OP-%ACTION. Compared against the row's own component names, the
    " two RAP prefixes never matched, and no message ever carried its
    " element or action

    temp358 = prefix.

    lv_prefix = temp358.

    lv_off = find( val = lv_prefix
                         sub = `-` ).
    IF lv_off >= 0.

      ASSIGN COMPONENT lv_prefix(lv_off) OF STRUCTURE val TO <sub>.
      IF sy-subrc <> 0.
        RETURN.
      ENDIF.
      result = scan_flag_prefix( val    = <sub>
                                 prefix = substring( val = lv_prefix
                                                     off = lv_off + 1 ) ).
      RETURN.
    ENDIF.


    lv_len = strlen( lv_prefix ).

    lt_attri = rtti_get_t_attri_by_any( val ).


    LOOP AT lt_attri REFERENCE INTO ls_attri.
      IF strlen( ls_attri->name ) <= lv_len.
        CONTINUE.
      ENDIF.
      IF NOT ( lv_len = 0 OR ls_attri->name(lv_len) = lv_prefix ).
        CONTINUE.
      ENDIF.

      ASSIGN COMPONENT ls_attri->name OF STRUCTURE val TO <flag>.
      IF sy-subrc <> 0 OR <flag> IS INITIAL.
        CONTINUE.
      ENDIF.
      INSERT ls_attri->name+lv_len INTO TABLE result.
    ENDLOOP.

  ENDMETHOD.

  METHOD msg_get_rap_element.

    DATA lt_suffix TYPE string_table.
    lt_suffix = scan_flag_prefix( val       = val
                                        prefix = `%ELEMENT-` ).
    result = concat_lines_of( table = lt_suffix
                              sep   = `, ` ).

  ENDMETHOD.

  METHOD msg_get_rap_state_area.

    result = get_comp_str( val     = val
                           comp = `%STATE_AREA` ).

  ENDMETHOD.

  METHOD msg_get_rap_action.

    DATA lt_suffix TYPE string_table.
    DATA temp360 TYPE string.
    DATA temp361 TYPE string.
    lt_suffix = scan_flag_prefix( val       = val
                                        prefix = `%OP-%ACTION-` ).

    CLEAR temp360.

    READ TABLE lt_suffix INTO temp361 INDEX 1.
    IF sy-subrc = 0.
      temp360 = temp361.
    ENDIF.
    result = temp360.

  ENDMETHOD.

  METHOD msg_get_rap_pid.

    result = get_comp_str( val     = val
                           comp = `%PID` ).

  ENDMETHOD.

  METHOD msg_get_rap_cid.

    result = get_comp_str( val     = val
                           comp = `%CID` ).

  ENDMETHOD.

  METHOD msg_get_rap_tky.

    FIELD-SYMBOLS <tky> TYPE any.
    ASSIGN COMPONENT `%TKY` OF STRUCTURE val TO <tky>.
    IF sy-subrc <> 0 OR <tky> IS INITIAL.
      RETURN.
    ENDIF.
    result = msg_get_rap_flatten( <tky> ).

  ENDMETHOD.

  METHOD msg_get_rap_flatten.

    DATA lv_kind TYPE string.
    DATA lt_attri TYPE abap_component_tab.
    DATA lt_part TYPE string_table.
    DATA temp362 LIKE LINE OF lt_attri.
    DATA ls_attri LIKE REF TO temp362.
      FIELD-SYMBOLS <comp> TYPE any.
      DATA lv_sub_kind TYPE string.
        DATA lv_sub TYPE string.
            DATA lv_str TYPE string.
            DATA temp363 LIKE LINE OF lt_part.
    lv_kind = rtti_get_type_kind( val ).
    IF lv_kind <> cl_abap_datadescr=>typekind_struct1
        AND lv_kind <> cl_abap_datadescr=>typekind_struct2.
      RETURN.
    ENDIF.


    lt_attri = rtti_get_t_attri_by_any( val ).




    LOOP AT lt_attri REFERENCE INTO ls_attri.

      ASSIGN COMPONENT ls_attri->name OF STRUCTURE val TO <comp>.
      IF sy-subrc <> 0.
        CONTINUE.
      ENDIF.


      lv_sub_kind = rtti_get_type_kind( <comp> ).
      IF lv_sub_kind = cl_abap_datadescr=>typekind_struct1
          OR lv_sub_kind = cl_abap_datadescr=>typekind_struct2.

        lv_sub = msg_get_rap_flatten( <comp> ).
        IF lv_sub IS NOT INITIAL.
          INSERT lv_sub INTO TABLE lt_part.
        ENDIF.
      ELSEIF <comp> IS NOT INITIAL AND rtti_check_printable( <comp> ) = abap_true.
        " the printable test does what the TRY around this could not: a
        " TABLE component into the string below is a MOVE type conflict and
        " therefore a runtime error, which no CATCH takes (see msg_map). The
        " TRY stays for the conversions that ARE class-based - a character
        " value the packed/numeric target refuses
        TRY.

            lv_str = <comp>.

            temp363 = |{ ls_attri->name }={ lv_str }|.
            INSERT temp363 INTO TABLE lt_part.
          CATCH cx_root ##NO_HANDLER.
        ENDTRY.
      ENDIF.
    ENDLOOP.

    result = concat_lines_of( table = lt_part
                              sep   = `, ` ).

  ENDMETHOD.

  METHOD msg_get_rap_meta.

    DATA lv TYPE string.
      DATA temp364 TYPE z2ui5_cl_pdf_context=>ty_s_name_value.
      DATA temp365 TYPE z2ui5_cl_pdf_context=>ty_s_name_value.
      DATA temp366 TYPE z2ui5_cl_pdf_context=>ty_s_name_value.
      DATA temp367 TYPE z2ui5_cl_pdf_context=>ty_s_name_value.
      DATA temp368 TYPE z2ui5_cl_pdf_context=>ty_s_name_value.
      DATA temp369 TYPE z2ui5_cl_pdf_context=>ty_s_name_value.

    lv = msg_get_rap_element( val ).
    IF lv IS NOT INITIAL.

      CLEAR temp364.
      temp364-n = `element`.
      temp364-v = lv.
      INSERT temp364 INTO TABLE result.
    ENDIF.

    lv = msg_get_rap_state_area( val ).
    IF lv IS NOT INITIAL.

      CLEAR temp365.
      temp365-n = `state_area`.
      temp365-v = lv.
      INSERT temp365 INTO TABLE result.
    ENDIF.

    lv = msg_get_rap_action( val ).
    IF lv IS NOT INITIAL.

      CLEAR temp366.
      temp366-n = `action`.
      temp366-v = lv.
      INSERT temp366 INTO TABLE result.
    ENDIF.

    lv = msg_get_rap_pid( val ).
    IF lv IS NOT INITIAL.

      CLEAR temp367.
      temp367-n = `pid`.
      temp367-v = lv.
      INSERT temp367 INTO TABLE result.
    ENDIF.

    lv = msg_get_rap_cid( val ).
    IF lv IS NOT INITIAL.

      CLEAR temp368.
      temp368-n = `cid`.
      temp368-v = lv.
      INSERT temp368 INTO TABLE result.
    ENDIF.

    lv = msg_get_rap_tky( val ).
    IF lv IS NOT INITIAL.

      CLEAR temp369.
      temp369-n = `tky`.
      temp369-v = lv.
      INSERT temp369 INTO TABLE result.
    ENDIF.

  ENDMETHOD.

  METHOD msg_get_rap_fail_text.
    " the base values of IF_ABAP_BEHV=>T_FAIL_CAUSE, read on an S/4HANA
    " system (2026-11-13) - HTTP-like codes, not a running number
    DATA temp370 TYPE string.
    CASE cause.
      WHEN 0.
        temp370 = `Operation failed`.
      WHEN 401.
        temp370 = `Authorization failure`.
      WHEN 404.
        temp370 = `Entity not found`.
      WHEN 409.
        temp370 = `Concurrent modification`.
      WHEN 423.
        temp370 = `Entity is locked`.
      WHEN 424.
        temp370 = `Dependent operation failed`.
      WHEN 501.
        temp370 = `Operation not implemented`.
      WHEN 4221.
        temp370 = `Operation disabled`.
      WHEN 4222.
        temp370 = `Entity is read-only`.
      WHEN OTHERS.
        temp370 = |Operation failed (cause code { cause })|.
    ENDCASE.
    result = temp370.
  ENDMETHOD.

  METHOD gzip_compress.

    DATA lv_class TYPE c LENGTH 12.
        DATA x TYPE REF TO cx_root.

    TRY.

        lv_class = `CL_ABAP_GZIP`.
        CALL METHOD (lv_class)=>compress_binary
          EXPORTING
            raw_in   = val
          IMPORTING
            gzip_out = result.


      CATCH cx_root INTO x.
        RAISE EXCEPTION TYPE z2ui5_cx_pdf_error EXPORTING val = x.
    ENDTRY.

  ENDMETHOD.

  METHOD gzip_decompress.

    DATA lv_class TYPE c LENGTH 12.
        DATA x TYPE REF TO cx_root.

    TRY.

        lv_class = `CL_ABAP_GZIP`.
        CALL METHOD (lv_class)=>decompress_binary
          EXPORTING
            gzip_in = val
          IMPORTING
            raw_out = result.


      CATCH cx_root INTO x.
        RAISE EXCEPTION TYPE z2ui5_cx_pdf_error EXPORTING val = x.
    ENDTRY.

  ENDMETHOD.

  METHOD zlib_compress.

    " an xstring has no append operator: the three parts in hex, then one
    " conversion (conv_get_xstring_by_bintab does the same)
    DATA lv_hex TYPE string.

    DATA temp460 TYPE string.
    DATA temp700 TYPE string.
    temp460 = gzip_compress( val ).

    temp700 = hash_adler32( val ).
    lv_hex = `789C` && temp460 && temp700.
    result = lv_hex.

  ENDMETHOD.

  METHOD zlib_decompress.

    DATA lv_cmf TYPE i.
    DATA lv_flg TYPE i.
    DATA lv_off TYPE i VALUE 2.

    DATA lv_len TYPE i.
    DATA lv_deflate TYPE xstring.
    lv_len = xstrlen( val ).
    IF lv_len < 6.
      RAISE EXCEPTION TYPE z2ui5_cx_pdf_error
        EXPORTING
          val = `ZLIB_DECOMPRESS: not a zlib stream`.
    ENDIF.

    " CMF: the low four bits name the method, 8 is DEFLATE. FLG: bit 5
    " announces a preset dictionary id of four bytes, and the two bytes
    " together are a multiple of 31
    lv_cmf = val(1).
    lv_flg = val+1(1).
    IF lv_cmf MOD 16 <> 8 OR ( lv_cmf * 256 + lv_flg ) MOD 31 <> 0.
      RAISE EXCEPTION TYPE z2ui5_cx_pdf_error
        EXPORTING
          val = `ZLIB_DECOMPRESS: not a zlib stream`.
    ENDIF.
    IF ( lv_flg DIV 32 ) MOD 2 = 1.
      lv_off = 6.
    ENDIF.

    lv_len = lv_len - lv_off - 4.
    IF lv_len <= 0.
      RETURN.
    ENDIF.

    lv_deflate = val+lv_off(lv_len).
    result = gzip_decompress( lv_deflate ).

  ENDMETHOD.

  METHOD hash_adler32.

    DATA lv_a    TYPE i VALUE 1.
    DATA lv_b    TYPE i.
    DATA lv_byte TYPE i.
    DATA lv_off  TYPE i.
    DATA lv_xa   TYPE x LENGTH 2.
    DATA lv_xb   TYPE x LENGTH 2.
    DATA lv_hex  TYPE string.

    " the modulo only every 2000 bytes: until then both sums stay below
    " 2^31 (b grows by at most 2000 * 575520), and the loop is half as long
    DATA lv_len TYPE i.
    DATA temp461 TYPE string.
    DATA temp701 TYPE string.
    lv_len = xstrlen( val ).
    WHILE lv_off < lv_len.
      lv_byte = val+lv_off(1).
      lv_a = lv_a + lv_byte.
      lv_b = lv_b + lv_a.
      lv_off = lv_off + 1.
      IF lv_off MOD 2000 = 0.
        lv_a = lv_a MOD 65521.
        lv_b = lv_b MOD 65521.
      ENDIF.
    ENDWHILE.

    lv_xa = lv_a MOD 65521.
    lv_xb = lv_b MOD 65521.

    temp461 = lv_xb.

    temp701 = lv_xa.
    lv_hex = temp461 && temp701.
    result = lv_hex.

  ENDMETHOD.

  METHOD c_get_codepoints.

    DATA lv_x     TYPE xstring.
    DATA lv_byte  TYPE i.
    DATA lv_cp    TYPE i.
    DATA lv_more  TYPE i.
    DATA lv_off   TYPE i.
    DATA lv_high  TYPE i.
    DATA lv_lines TYPE i.

    " the UTF-8 bytes, decoded by hand: the one conversion every release
    " and the transpiler have, and no character-code API is needed
    DATA temp462 TYPE string.
    DATA lv_len TYPE i.
    temp462 = val.
    lv_x = conv_get_xstring_by_string( temp462 ).

    lv_len = xstrlen( lv_x ).

    WHILE lv_off < lv_len.

      lv_byte = lv_x+lv_off(1).
      lv_off = lv_off + 1.
      IF lv_byte < 128.
        lv_cp = lv_byte.
        lv_more = 0.
      ELSEIF lv_byte < 224.
        lv_cp = lv_byte MOD 32.
        lv_more = 1.
      ELSEIF lv_byte < 240.
        lv_cp = lv_byte MOD 16.
        lv_more = 2.
      ELSE.
        lv_cp = lv_byte MOD 8.
        lv_more = 3.
      ENDIF.

      DO lv_more TIMES.
        IF lv_off >= lv_len.
          EXIT.
        ENDIF.
        lv_byte = lv_x+lv_off(1).
        lv_off = lv_off + 1.
        lv_cp = lv_cp * 64 + ( lv_byte MOD 64 ).
      ENDDO.

      " a converter that writes a surrogate pair as two three-byte
      " sequences (CESU-8): the low half joins the high half before it
      IF lv_cp >= 56320 AND lv_cp <= 57343 AND lv_high > 0.
        lv_cp = 65536 + ( lv_high - 55296 ) * 1024 + ( lv_cp - 56320 ).
        lv_lines = lines( result ).
        DELETE result INDEX lv_lines.
      ENDIF.
      IF lv_cp >= 55296 AND lv_cp <= 56319.
        lv_high = lv_cp.
      ELSE.
        lv_high = 0.
      ENDIF.

      INSERT lv_cp INTO TABLE result.

    ENDWHILE.

  ENDMETHOD.

  METHOD c_escape_xml.
          DATA temp476 TYPE xstring.
      DATA lv_off TYPE i.
      DATA lv_len TYPE i.

    " one CA scan up front: replace( occ = 0 ) copies the whole string on
    " every call even when nothing matches, and a value without any special
    " character is the COMMON case - that made every attribute value pay for
    " seven full copies. A value that does carry one still runs all seven
    " replaces below, unchanged
    IF gv_xml_escape_specials IS INITIAL.
      " the XML-illegal control characters as one string, so the CA scan
      " stays a single statement; built from their UTF-8 bytes. Behind them
      " the two non-characters U+FFFE and U+FFFF (EF BF BE, EF BF BF): a
      " legacy long text through a broken codepage conversion carries them,
      " and the XMLView parser refuses the whole document for one of them
      TRY.

          temp476 = `000102030405060708` && `0B0C` && `0E0F101112131415161718191A1B1C1D1E1F` && `EFBFBE` && `EFBFBF`.
          gv_xml_escape_controls = conv_get_string_by_xstring(
              temp476 ).
        CATCH z2ui5_cx_pdf_error.
          " No codepage API here (UNSUPPORTED_CODEPAGE_API). Degrade instead of
          " failing: the set stays empty, the CA scan below then matches no
          " control character and the drop loop never runs, while `&`, `<`, `>`,
          " `"`, newline, CR and tab are escaped exactly as before. Dropping
          " those 30 exotic bytes is a repair for legacy long texts, not a
          " correctness requirement of the view - so losing it must not cost
          " the render. Before this, a missing class raised out of the utility
          " and took down every view on the first escape of the process.
          CLEAR gv_xml_escape_controls.
      ENDTRY.
      gv_xml_escape_specials = `&<>"`
          && cv_char_util_newline
          && cv_char_util_cr_lf(1)
          && cv_char_util_horizontal_tab
          && gv_xml_escape_controls.
    ENDIF.
    result = val.
    IF result NA gv_xml_escape_specials.
      RETURN.
    ENDIF.

    result = replace( val  = result
                      sub  = `&`
                      with = `&amp;`
                      occ  = 0 ).
    result = replace( val  = result
                      sub  = `<`
                      with = `&lt;`
                      occ  = 0 ).
    result = replace( val  = result
                      sub  = `>`
                      with = `&gt;`
                      occ  = 0 ).
    result = replace( val  = result
                      sub  = `"`
                      with = `&quot;`
                      occ  = 0 ).
    " whitespace as character references - a literal LF/CR/TAB in an attribute
    " value is turned into a plain space by XML attribute-value normalization,
    " so line breaks (e.g. a two-line noDataText) would silently disappear
    result = replace( val  = result
                      sub  = cv_char_util_newline
                      with = `&#xA;`
                      occ  = 0 ).
    result = replace( val  = result
                      sub  = cv_char_util_cr_lf(1)
                      with = `&#xD;`
                      occ  = 0 ).
    result = replace( val  = result
                      sub  = cv_char_util_horizontal_tab
                      with = `&#x9;`
                      occ  = 0 ).

    " what is left of the control range is illegal in XML 1.0 outright -
    " U+0000-U+0008, U+000B, U+000C, U+000E-U+001F cannot even be written
    " as character references, and UI5's XMLView parser rejects the whole
    " document over one such byte (a form feed or record separator out of a
    " legacy long text blanks the view). They carry no meaning in an
    " attribute value, so they are dropped. Only reached for a value that
    " passed the CA scan above - see gv_xml_escape_specials
    IF result CA gv_xml_escape_controls.
      " one replace per character, no regex: [[:cntrl:]] is not a class every
      " runtime this code runs on knows (the transpiled one left every byte
      " in place), and this branch is the rare one

      lv_off = 0.

      lv_len = strlen( gv_xml_escape_controls ).
      WHILE lv_off < lv_len.
        result = replace( val  = result
                          sub  = gv_xml_escape_controls+lv_off(1)
                          with = ``
                          occ  = 0 ).
        lv_off = lv_off + 1.
      ENDWHILE.
    ENDIF.

  ENDMETHOD.

  METHOD num_round.

    DATA lv_factor TYPE decfloat34 VALUE 1.
    DATA lv_sign TYPE decfloat34 VALUE 1.
    DATA lv_abs TYPE decfloat34.
    DATA lv_rounded TYPE decfloat34.
    DATA lv_half TYPE decfloat34 VALUE '0.5'.
    DATA temp502 TYPE string.
    DATA lv_mode TYPE string.
    DATA lv_frac TYPE decfloat34.

    DO decimals TIMES.
      lv_factor = lv_factor * 10.
    ENDDO.


    IF val < 0.
      lv_sign = -1.
    ENDIF.


    lv_abs = val * lv_sign * lv_factor.



    temp502 = mode.

    lv_mode = to_upper( temp502 ).

    lv_rounded = trunc( lv_abs ).


    lv_frac = frac( lv_abs ).

    CASE lv_mode.
      WHEN `UP`.
        IF lv_frac > 0.
          lv_rounded = lv_rounded + 1.
        ENDIF.
      WHEN `DOWN`.
        " truncation is already rounding toward zero
      WHEN `CEILING`.
        " toward plus infinity: away from zero for a positive value only
        IF lv_frac > 0 AND lv_sign > 0.
          lv_rounded = lv_rounded + 1.
        ENDIF.
      WHEN `FLOOR`.
        " toward minus infinity: away from zero for a negative value only
        IF lv_frac > 0 AND lv_sign < 0.
          lv_rounded = lv_rounded + 1.
        ENDIF.
      WHEN `HALF_DOWN`.
        IF lv_frac > lv_half.
          lv_rounded = lv_rounded + 1.
        ENDIF.
      WHEN `HALF_EVEN`.
        " the tie goes to the even neighbour
        IF lv_frac > lv_half
            OR ( lv_frac = lv_half AND frac( lv_rounded / 2 ) <> 0 ).
          lv_rounded = lv_rounded + 1.
        ENDIF.
      WHEN OTHERS.
        IF lv_frac >= lv_half.
          lv_rounded = lv_rounded + 1.
        ENDIF.
    ENDCASE.

    " no minus sign on a result that rounded to zero
    IF lv_rounded = 0.
      result = 0.
      RETURN.
    ENDIF.

    result = lv_rounded * lv_sign / lv_factor.

  ENDMETHOD.

  METHOD cur_get_decimals.

    DATA lv_tab TYPE string.

    DATA lv_curr TYPE string.
    lv_curr = to_upper( c_trim( val ) ).
    result = 2.

    TRY.
        lv_tab = `TCURX`.
        SELECT SINGLE currdec FROM (lv_tab) INTO result WHERE currkey = lv_curr .
        IF sy-subrc <> 0.
          result = 2.
        ENDIF.
      CATCH cx_root.
        TRY.
            lv_tab = `I_CURRENCY`.
            SELECT SINGLE decimals FROM (lv_tab) INTO result WHERE currency = lv_curr .
            IF sy-subrc <> 0.
              result = 2.
            ENDIF.
          CATCH cx_root.
            result = 2.
        ENDTRY.
    ENDTRY.

  ENDMETHOD.

  METHOD cur_amount_to_external.

    DATA lv_dec LIKE decimals.
    DATA lv_factor TYPE decfloat34 VALUE 1.
    lv_dec = decimals.
    IF lv_dec < 0.
      lv_dec = cur_get_decimals( currency ).
    ENDIF.



    IF lv_dec < 2.
      DO 2 - lv_dec TIMES.
        lv_factor = lv_factor * 10.
      ENDDO.
      result = val * lv_factor.
    ELSEIF lv_dec > 2.
      DO lv_dec - 2 TIMES.
        lv_factor = lv_factor * 10.
      ENDDO.
      result = val / lv_factor.
    ELSE.
      result = val * lv_factor.
    ENDIF.

  ENDMETHOD.

  METHOD conv_get_text_by_user.

    DATA lv_value    TYPE decfloat34.
    DATA lv_decimals TYPE i.
    DATA lv_text     TYPE string.
    DATA lr_number   TYPE REF TO data.

    FIELD-SYMBOLS <number> TYPE any.

    DATA lv_kind TYPE string.
      DATA lv_date TYPE d.
      DATA lv_time TYPE t.
      DATA lv_dot TYPE i.
    lv_kind = rtti_get_type_kind( val ).

    IF lv_kind = cv_typedescr_typekind_date.

      lv_date = val.
      IF lv_date IS NOT INITIAL.
        result = |{ lv_date DATE = USER }|.
      ENDIF.
      RETURN.
    ENDIF.

    IF lv_kind = cv_typedescr_typekind_time.

      lv_time = val.
      result = |{ lv_time TIME = USER }|.
      RETURN.
    ENDIF.

    " a number, or a text that is one: what is no number stays as it is
    IF val IS INITIAL AND ( lv_kind = cv_typedescr_typekind_char OR lv_kind = cv_typedescr_typekind_string ).
      RETURN.
    ENDIF.
    TRY.
        lv_value = val.
      CATCH cx_root.
        result = |{ val }|.
        RETURN.
    ENDTRY.

    lv_decimals = decimals.
    IF currency IS NOT INITIAL.
      lv_value = cur_amount_to_external( val      = lv_value
                                         currency = currency ).
      IF lv_decimals < 0.
        lv_decimals = cur_get_decimals( currency ).
      ENDIF.
    ELSEIF unit IS NOT INITIAL AND lv_decimals < 0.
      lv_decimals = unit_get_decimals( unit ).
    ENDIF.

    IF lv_decimals < 0.
      " as many decimals as the value has, without the zeros at its end
      lv_text = |{ lv_value }|.

      lv_dot = find( val = lv_text
                           sub = `.` ).
      lv_decimals = 0.
      IF lv_dot >= 0 AND find( val = lv_text
                               sub = `E` ) < 0.
        lv_decimals = strlen( lv_text ) - lv_dot - 1.
      ENDIF.
    ENDIF.
    IF lv_decimals > 14.
      lv_decimals = 14.
    ENDIF.

    " a packed number of that many decimals: NUMBER = USER shows all of
    " them, with the separators of the user
    CREATE DATA lr_number TYPE p LENGTH 16 DECIMALS lv_decimals.
    ASSIGN lr_number->* TO <number>.
    <number> = num_round( val      = lv_value
                          decimals = lv_decimals ).
    result = |{ <number> NUMBER = USER }|.

  ENDMETHOD.

  METHOD unit_get_decimals.

    DATA lr_row TYPE REF TO data.
    FIELD-SYMBOLS <row>  TYPE any.
    FIELD-SYMBOLS <comp> TYPE any.
    DATA lv_key TYPE string.
          DATA lv_tab TYPE string.

    result = -1.

    lv_key = to_upper( c_trim( unit ) ).
    IF lv_key IS INITIAL.
      RETURN.
    ENDIF.

    TRY.
        IF check_abap_cloud( ) = abap_true.

          lv_tab = `I_UNITOFMEASURE`.
        ELSE.
          lv_tab = `T006`.
        ENDIF.
        CREATE DATA lr_row TYPE (lv_tab).
        ASSIGN lr_row->* TO <row>.
        IF check_abap_cloud( ) = abap_true.
          SELECT SINGLE *
            FROM (lv_tab) INTO CORRESPONDING FIELDS OF <row>
            WHERE unitofmeasure = lv_key
            .
        ELSE.
          SELECT SINGLE *
            FROM (lv_tab) INTO CORRESPONDING FIELDS OF <row>
            WHERE msehi = lv_key
            .
        ENDIF.
        IF sy-subrc <> 0.
          RETURN.
        ENDIF.
        " the decimals for display - the view names them one way, T006 another
        ASSIGN COMPONENT `UNITOFMEASUREDSPNMBROFDCMLS` OF STRUCTURE <row> TO <comp>.
        IF <comp> IS NOT ASSIGNED.
          ASSIGN COMPONENT `DECAN` OF STRUCTURE <row> TO <comp>.
        ENDIF.
        IF <comp> IS ASSIGNED.
          result = <comp>.
        ENDIF.
      CATCH cx_root ##NO_HANDLER.
        " no table to read - unknown
    ENDTRY.

  ENDMETHOD.

  METHOD hash_calculate.

    DATA lv_class TYPE string.
    DATA lv_alg   TYPE c LENGTH 10.
    DATA lv_data  TYPE string.

    lv_alg = to_upper( c_trim( algorithm ) ).
    lv_data = val.

    TRY.
        lv_class = `CL_ABAP_MESSAGE_DIGEST`.
        CALL METHOD (lv_class)=>(`CALCULATE_HASH_FOR_CHAR`)
          EXPORTING
            if_algorithm  = lv_alg
            if_data       = lv_data
          IMPORTING
            ef_hashstring = result.
      CATCH cx_root.
        x_raise( `HASH_CALCULATION_FAILED` ).
    ENDTRY.

  ENDMETHOD.

  METHOD hash_calculate_raw.

    DATA lv_class TYPE string.
    DATA lv_alg   TYPE c LENGTH 10.

    lv_alg = to_upper( c_trim( algorithm ) ).
    TRY.
        lv_class = `CL_ABAP_MESSAGE_DIGEST`.
        CALL METHOD (lv_class)=>(`CALCULATE_HASH_FOR_RAW`)
          EXPORTING
            if_algorithm   = lv_alg
            if_data        = val
          IMPORTING
            ef_hashxstring = result.
      CATCH cx_root.
        x_raise( `HASH_CALCULATION_FAILED` ).
    ENDTRY.

  ENDMETHOD.

  METHOD check_msg_container.

    DATA lv_kind TYPE string.
    DATA temp39 TYPE xsdboolean.
    lv_kind = rtti_get_type_kind( val ).

    temp39 = boolc( lv_kind = cl_abap_datadescr=>typekind_table OR lv_kind = cl_abap_datadescr=>typekind_struct1 OR lv_kind = cl_abap_datadescr=>typekind_struct2 OR lv_kind = cl_abap_datadescr=>typekind_oref ).
    result = temp39.

  ENDMETHOD.

  METHOD msg_get_by_oref_attri.

    FIELD-SYMBOLS <comp> TYPE any.
    DATA lt_attri_o TYPE abap_attrdescr_tab.
    DATA temp516 LIKE LINE OF lt_attri_o.
    DATA ls_attri_o LIKE REF TO temp516.

    result = is_msg.

    lt_attri_o = rtti_get_t_attri_by_oref( io_obj ).


    LOOP AT lt_attri_o REFERENCE INTO ls_attri_o "#EC CI_SORTSEQ
         WHERE visibility = cv_objectdescr_public.
      " UNASSIGN + IS ASSIGNED, not sy-subrc - the loop-carried case (see
      " error_get_attributes). Here a stale 0 maps the PREVIOUS attribute's
      " value onto this one's name, i.e. a message id, number or placeholder
      " taken from the wrong attribute
      UNASSIGN <comp>.
      ASSIGN io_obj->(ls_attri_o->name) TO <comp>.
      IF <comp> IS NOT ASSIGNED.
        CONTINUE.
      ENDIF.
      result = msg_map( name = ls_attri_o->name
                        val  = <comp>
                        msg  = result ).
    ENDLOOP.

  ENDMETHOD.

  METHOD msg_get_internal_tab.

    " the RAP shape is a property of the ROW TYPE: decided on the first
    " structured row and handed down, not asked of every row - the check
    " describes every table component of a row, which a business table of a
    " few thousand rows paid a few thousand times before the box even
    " decided it carries no message at all
    DATA lv_rap LIKE abap_false.
    DATA lv_first LIKE abap_true.
    FIELD-SYMBOLS <row> TYPE ANY.
        DATA lv_row_kind TYPE string.
    lv_rap = abap_false.

    lv_first = abap_true.

    LOOP AT it_tab ASSIGNING <row>.
      IF lv_first = abap_true.
        lv_first = abap_false.

        lv_row_kind = rtti_get_type_kind( <row> ).
        IF lv_row_kind = cl_abap_datadescr=>typekind_struct1
            OR lv_row_kind = cl_abap_datadescr=>typekind_struct2.
          lv_rap = check_is_rap_struct( <row> ).
        ENDIF.
      ENDIF.
      IF lv_rap = abap_true AND <row> IS NOT INITIAL.
        INSERT LINES OF msg_get_rap( <row> ) INTO TABLE result.
      ELSE.
        INSERT LINES OF msg_get_internal( val          = <row>
                                          iv_check_rap = abap_false ) INTO TABLE result.
      ENDIF.
    ENDLOOP.

  ENDMETHOD.

  METHOD rtti_check_class_impl_intf.

    DATA lo_typedescr  TYPE REF TO cl_abap_typedescr.
    DATA lo_classdescr TYPE REF TO cl_abap_classdescr.
    DATA lv_class      TYPE string.
    DATA lv_intf       TYPE string.
    FIELD-SYMBOLS <ls_hit> TYPE z2ui5_cl_pdf_context=>ty_s_class_impl_intf.
          DATA temp517 LIKE sy-subrc.
          DATA temp40 TYPE xsdboolean.
    DATA temp518 TYPE z2ui5_cl_pdf_context=>ty_s_class_impl_intf.

    " cached per pair - see gt_class_impl_intf at the declaration
    lv_class = to_upper( class ).
    lv_intf  = to_upper( intf ).


    READ TABLE gt_class_impl_intf WITH KEY name = lv_class intf = lv_intf ASSIGNING <ls_hit>.
    IF sy-subrc = 0.
      result = <ls_hit>-result.
      RETURN.
    ENDIF.

    " ONE describe: the non-functional form answers "no such class" with
    " sy-subrc rather than an exception, so the separate existence check
    " that used to run first (its own describe of the same class) is not
    " needed here
    TRY.
        cl_abap_classdescr=>describe_by_name( EXPORTING p_name          = lv_class
                                              RECEIVING p_descr_ref     = lo_typedescr
                                              EXCEPTIONS type_not_found = 1 ).
        IF sy-subrc = 0.
          " an interface or a data type carries the name too - the cast is
          " what says "class", and a failed one is a plain abap_false
          lo_classdescr ?= lo_typedescr.
          " a handful of rows per class - the read is not the cost here

          READ TABLE lo_classdescr->interfaces WITH KEY name = lv_intf TRANSPORTING NO FIELDS.
          temp517 = sy-subrc.

          temp40 = boolc( temp517 = 0 ).
          result = temp40. "#EC CI_SORTSEQ
        ENDIF.

      CATCH cx_sy_move_cast_error ##NO_HANDLER.
        " an interface or a data type - no class, a plain abap_false
      CATCH cx_root.
        " the descriptor failed - not cached, so a class fixed meanwhile is
        " checked anew; rtti_get_class_load_error( ) says why
        RETURN.
    ENDTRY.


    CLEAR temp518.
    temp518-name = lv_class.
    temp518-intf = lv_intf.
    temp518-result = result.
    INSERT temp518 INTO TABLE gt_class_impl_intf.

  ENDMETHOD.

  METHOD rtti_get_ref_type_name.

    DATA lo_refdescr TYPE REF TO cl_abap_refdescr.
        DATA lx TYPE REF TO cx_root.

    TRY.
        " the relative name, not the absolute one: `\INTERFACE=ZIF_ANY` on a
        " system, `\CLASS=ZIF_ANY` in the transpiled runtime - the relative
        " name is `ZIF_ANY` on both
        lo_refdescr ?= cl_abap_typedescr=>describe_by_data( val ).
        result = lo_refdescr->get_referenced_type( )->get_relative_name( ).

      CATCH cx_root INTO lx.
        " not a reference variable - a programming error at the caller
        RAISE EXCEPTION TYPE z2ui5_cx_pdf_error
          EXPORTING
            val      = `RTTI_NOT_AN_OBJECT_REFERENCE`
            previous = lx.
    ENDTRY.

  ENDMETHOD.

  METHOD barcode_gs1_build.

    DATA lv_need_sep TYPE abap_bool.

    DATA temp534 TYPE string.
    DATA lv_sep LIKE temp534.
      DATA temp535 TYPE xstring.
    DATA ls_gs1 LIKE LINE OF t_gs1.
      DATA ls_rule TYPE z2ui5_cl_pdf_context=>ty_s_gs1_rule.
    temp534 = separator.

    lv_sep = temp534.
    IF lv_sep IS INITIAL.

      temp535 = `1D`.
      lv_sep = conv_get_string_by_xstring( temp535 ).
    ENDIF.


    LOOP AT t_gs1 INTO ls_gs1.
      IF human_readable = abap_true.
        result = |{ result }({ ls_gs1-ai }){ ls_gs1-value }|.
        CONTINUE.
      ENDIF.

      ls_rule = barcode_gs1_find_rule( ls_gs1-ai ).
      IF ls_rule IS INITIAL OR ls_rule-ai_len <> strlen( ls_gs1-ai ).
        RAISE EXCEPTION TYPE z2ui5_cx_pdf_error
          EXPORTING
            val = |GS1: unknown application identifier ({ ls_gs1-ai })|.
      ENDIF.
      IF lv_need_sep = abap_true.
        result = result && lv_sep.
      ENDIF.
      result = result && ls_gs1-ai && ls_gs1-value.
      lv_need_sep = ls_rule-var.
    ENDLOOP.

  ENDMETHOD.

  METHOD barcode_gs1_calc_check_digit.

    DATA lv_sum TYPE i.

    DATA temp551 TYPE string.
    DATA lv_val TYPE string.
    DATA lv_weight TYPE i.
    DATA lv_pos TYPE i.
      DATA temp552 TYPE i.
    temp551 = val.

    lv_val = c_trim( temp551 ).
    IF lv_val IS INITIAL OR lv_val CN `0123456789`.
      RAISE EXCEPTION TYPE z2ui5_cx_pdf_error
        EXPORTING
          val = |GS1: check digit needs digits only: { lv_val }|.
    ENDIF.

    " weights 3, 1, 3, 1, ... starting with the rightmost digit

    lv_weight = 3.

    lv_pos = strlen( lv_val ) - 1.
    WHILE lv_pos >= 0.

      temp552 = substring( val = lv_val off = lv_pos len = 1 ).
      lv_sum = lv_sum + temp552 * lv_weight.
      lv_weight = 4 - lv_weight.
      lv_pos = lv_pos - 1.
    ENDWHILE.

    result = |{ ( 10 - lv_sum MOD 10 ) MOD 10 }|.

  ENDMETHOD.

  METHOD barcode_gs1_find_rule.
    DATA lv_len TYPE i.
        DATA lv_prefix TYPE string.

    IF gt_gs1_rule IS INITIAL.
      gt_gs1_rule = barcode_gs1_get_rules( ).
    ENDIF.

    " the longest prefix first: 4-digit AIs (7003), then the 3-digit ones and
    " the 3-digit prefixes of the measure AIs (310n), then the 2-digit AIs

    lv_len = 4.
    WHILE lv_len >= 2.
      IF strlen( val ) >= lv_len.

        lv_prefix = substring( val = val
                                     len = lv_len ).
        LOOP AT gt_gs1_rule INTO result WHERE prefix = lv_prefix.
          RETURN.
        ENDLOOP.
      ENDIF.
      lv_len = lv_len - 1.
    ENDWHILE.
    CLEAR result.

  ENDMETHOD.

  METHOD barcode_gs1_get_rules.

    " GS1 General Specifications, section 3 (application identifiers):
    " len = fixed length, or the maximum length with var = abap_true
    DATA temp554 TYPE z2ui5_cl_pdf_context=>ty_t_gs1_rule.
    DATA temp555 LIKE LINE OF temp554.
    CLEAR temp554.

    CLEAR temp555.
    temp555-prefix = `00`.
    temp555-ai_len = 2.
    temp555-len = 18.
    temp555-numeric = abap_true.
    temp555-check = abap_true.
    temp555-title = `SSCC`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `01`.
    temp555-ai_len = 2.
    temp555-len = 14.
    temp555-numeric = abap_true.
    temp555-check = abap_true.
    temp555-title = `GTIN`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `02`.
    temp555-ai_len = 2.
    temp555-len = 14.
    temp555-numeric = abap_true.
    temp555-check = abap_true.
    temp555-title = `CONTENT`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `03`.
    temp555-ai_len = 2.
    temp555-len = 14.
    temp555-numeric = abap_true.
    temp555-check = abap_true.
    temp555-title = `MTO GTIN`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `10`.
    temp555-ai_len = 2.
    temp555-len = 20.
    temp555-var = abap_true.
    temp555-title = `BATCH/LOT`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `11`.
    temp555-ai_len = 2.
    temp555-len = 6.
    temp555-numeric = abap_true.
    temp555-is_date = abap_true.
    temp555-title = `PROD DATE`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `12`.
    temp555-ai_len = 2.
    temp555-len = 6.
    temp555-numeric = abap_true.
    temp555-is_date = abap_true.
    temp555-title = `DUE DATE`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `13`.
    temp555-ai_len = 2.
    temp555-len = 6.
    temp555-numeric = abap_true.
    temp555-is_date = abap_true.
    temp555-title = `PACK DATE`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `15`.
    temp555-ai_len = 2.
    temp555-len = 6.
    temp555-numeric = abap_true.
    temp555-is_date = abap_true.
    temp555-title = `BEST BEFORE or BEST BY`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `16`.
    temp555-ai_len = 2.
    temp555-len = 6.
    temp555-numeric = abap_true.
    temp555-is_date = abap_true.
    temp555-title = `SELL BY`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `17`.
    temp555-ai_len = 2.
    temp555-len = 6.
    temp555-numeric = abap_true.
    temp555-is_date = abap_true.
    temp555-title = `USE BY or EXPIRY`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `20`.
    temp555-ai_len = 2.
    temp555-len = 2.
    temp555-numeric = abap_true.
    temp555-title = `VARIANT`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `21`.
    temp555-ai_len = 2.
    temp555-len = 20.
    temp555-var = abap_true.
    temp555-title = `SERIAL`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `22`.
    temp555-ai_len = 2.
    temp555-len = 20.
    temp555-var = abap_true.
    temp555-title = `CPV`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `235`.
    temp555-ai_len = 3.
    temp555-len = 28.
    temp555-var = abap_true.
    temp555-title = `TPX`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `240`.
    temp555-ai_len = 3.
    temp555-len = 30.
    temp555-var = abap_true.
    temp555-title = `ADDITIONAL ID`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `241`.
    temp555-ai_len = 3.
    temp555-len = 30.
    temp555-var = abap_true.
    temp555-title = `CUST. PART No.`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `242`.
    temp555-ai_len = 3.
    temp555-len = 6.
    temp555-var = abap_true.
    temp555-numeric = abap_true.
    temp555-title = `MTO VARIANT`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `243`.
    temp555-ai_len = 3.
    temp555-len = 20.
    temp555-var = abap_true.
    temp555-title = `PCN`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `250`.
    temp555-ai_len = 3.
    temp555-len = 30.
    temp555-var = abap_true.
    temp555-title = `SECONDARY SERIAL`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `251`.
    temp555-ai_len = 3.
    temp555-len = 30.
    temp555-var = abap_true.
    temp555-title = `REF. TO SOURCE`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `253`.
    temp555-ai_len = 3.
    temp555-len = 30.
    temp555-var = abap_true.
    temp555-title = `GDTI`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `254`.
    temp555-ai_len = 3.
    temp555-len = 20.
    temp555-var = abap_true.
    temp555-title = `GLN EXTENSION COMPONENT`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `255`.
    temp555-ai_len = 3.
    temp555-len = 25.
    temp555-var = abap_true.
    temp555-numeric = abap_true.
    temp555-title = `GCN`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `30`.
    temp555-ai_len = 2.
    temp555-len = 8.
    temp555-var = abap_true.
    temp555-numeric = abap_true.
    temp555-title = `VAR. COUNT`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `310`.
    temp555-ai_len = 4.
    temp555-len = 6.
    temp555-numeric = abap_true.
    temp555-decimals = abap_true.
    temp555-title = `NET WEIGHT (kg)`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `311`.
    temp555-ai_len = 4.
    temp555-len = 6.
    temp555-numeric = abap_true.
    temp555-decimals = abap_true.
    temp555-title = `LENGTH (m)`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `312`.
    temp555-ai_len = 4.
    temp555-len = 6.
    temp555-numeric = abap_true.
    temp555-decimals = abap_true.
    temp555-title = `WIDTH (m)`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `313`.
    temp555-ai_len = 4.
    temp555-len = 6.
    temp555-numeric = abap_true.
    temp555-decimals = abap_true.
    temp555-title = `HEIGHT (m)`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `314`.
    temp555-ai_len = 4.
    temp555-len = 6.
    temp555-numeric = abap_true.
    temp555-decimals = abap_true.
    temp555-title = `AREA (m2)`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `315`.
    temp555-ai_len = 4.
    temp555-len = 6.
    temp555-numeric = abap_true.
    temp555-decimals = abap_true.
    temp555-title = `NET VOLUME (l)`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `316`.
    temp555-ai_len = 4.
    temp555-len = 6.
    temp555-numeric = abap_true.
    temp555-decimals = abap_true.
    temp555-title = `NET VOLUME (m3)`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `320`.
    temp555-ai_len = 4.
    temp555-len = 6.
    temp555-numeric = abap_true.
    temp555-decimals = abap_true.
    temp555-title = `NET WEIGHT (lb)`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `321`.
    temp555-ai_len = 4.
    temp555-len = 6.
    temp555-numeric = abap_true.
    temp555-decimals = abap_true.
    temp555-title = `LENGTH (in)`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `322`.
    temp555-ai_len = 4.
    temp555-len = 6.
    temp555-numeric = abap_true.
    temp555-decimals = abap_true.
    temp555-title = `LENGTH (ft)`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `323`.
    temp555-ai_len = 4.
    temp555-len = 6.
    temp555-numeric = abap_true.
    temp555-decimals = abap_true.
    temp555-title = `LENGTH (yd)`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `324`.
    temp555-ai_len = 4.
    temp555-len = 6.
    temp555-numeric = abap_true.
    temp555-decimals = abap_true.
    temp555-title = `WIDTH (in)`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `325`.
    temp555-ai_len = 4.
    temp555-len = 6.
    temp555-numeric = abap_true.
    temp555-decimals = abap_true.
    temp555-title = `WIDTH (ft)`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `326`.
    temp555-ai_len = 4.
    temp555-len = 6.
    temp555-numeric = abap_true.
    temp555-decimals = abap_true.
    temp555-title = `WIDTH (yd)`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `327`.
    temp555-ai_len = 4.
    temp555-len = 6.
    temp555-numeric = abap_true.
    temp555-decimals = abap_true.
    temp555-title = `HEIGHT (in)`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `328`.
    temp555-ai_len = 4.
    temp555-len = 6.
    temp555-numeric = abap_true.
    temp555-decimals = abap_true.
    temp555-title = `HEIGHT (ft)`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `329`.
    temp555-ai_len = 4.
    temp555-len = 6.
    temp555-numeric = abap_true.
    temp555-decimals = abap_true.
    temp555-title = `HEIGHT (yd)`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `330`.
    temp555-ai_len = 4.
    temp555-len = 6.
    temp555-numeric = abap_true.
    temp555-decimals = abap_true.
    temp555-title = `GROSS WEIGHT (kg)`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `331`.
    temp555-ai_len = 4.
    temp555-len = 6.
    temp555-numeric = abap_true.
    temp555-decimals = abap_true.
    temp555-title = `LENGTH (m), log`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `332`.
    temp555-ai_len = 4.
    temp555-len = 6.
    temp555-numeric = abap_true.
    temp555-decimals = abap_true.
    temp555-title = `WIDTH (m), log`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `333`.
    temp555-ai_len = 4.
    temp555-len = 6.
    temp555-numeric = abap_true.
    temp555-decimals = abap_true.
    temp555-title = `HEIGHT (m), log`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `334`.
    temp555-ai_len = 4.
    temp555-len = 6.
    temp555-numeric = abap_true.
    temp555-decimals = abap_true.
    temp555-title = `AREA (m2), log`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `335`.
    temp555-ai_len = 4.
    temp555-len = 6.
    temp555-numeric = abap_true.
    temp555-decimals = abap_true.
    temp555-title = `VOLUME (l), log`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `336`.
    temp555-ai_len = 4.
    temp555-len = 6.
    temp555-numeric = abap_true.
    temp555-decimals = abap_true.
    temp555-title = `VOLUME (m3), log`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `337`.
    temp555-ai_len = 4.
    temp555-len = 6.
    temp555-numeric = abap_true.
    temp555-decimals = abap_true.
    temp555-title = `KG PER m2`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `340`.
    temp555-ai_len = 4.
    temp555-len = 6.
    temp555-numeric = abap_true.
    temp555-decimals = abap_true.
    temp555-title = `GROSS WEIGHT (lb)`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `341`.
    temp555-ai_len = 4.
    temp555-len = 6.
    temp555-numeric = abap_true.
    temp555-decimals = abap_true.
    temp555-title = `LENGTH (in), log`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `342`.
    temp555-ai_len = 4.
    temp555-len = 6.
    temp555-numeric = abap_true.
    temp555-decimals = abap_true.
    temp555-title = `LENGTH (ft), log`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `343`.
    temp555-ai_len = 4.
    temp555-len = 6.
    temp555-numeric = abap_true.
    temp555-decimals = abap_true.
    temp555-title = `LENGTH (yd), log`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `344`.
    temp555-ai_len = 4.
    temp555-len = 6.
    temp555-numeric = abap_true.
    temp555-decimals = abap_true.
    temp555-title = `WIDTH (in), log`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `345`.
    temp555-ai_len = 4.
    temp555-len = 6.
    temp555-numeric = abap_true.
    temp555-decimals = abap_true.
    temp555-title = `WIDTH (ft), log`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `346`.
    temp555-ai_len = 4.
    temp555-len = 6.
    temp555-numeric = abap_true.
    temp555-decimals = abap_true.
    temp555-title = `WIDTH (yd), log`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `347`.
    temp555-ai_len = 4.
    temp555-len = 6.
    temp555-numeric = abap_true.
    temp555-decimals = abap_true.
    temp555-title = `HEIGHT (in), log`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `348`.
    temp555-ai_len = 4.
    temp555-len = 6.
    temp555-numeric = abap_true.
    temp555-decimals = abap_true.
    temp555-title = `HEIGHT (ft), log`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `349`.
    temp555-ai_len = 4.
    temp555-len = 6.
    temp555-numeric = abap_true.
    temp555-decimals = abap_true.
    temp555-title = `HEIGHT (yd), log`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `350`.
    temp555-ai_len = 4.
    temp555-len = 6.
    temp555-numeric = abap_true.
    temp555-decimals = abap_true.
    temp555-title = `AREA (in2)`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `351`.
    temp555-ai_len = 4.
    temp555-len = 6.
    temp555-numeric = abap_true.
    temp555-decimals = abap_true.
    temp555-title = `AREA (ft2)`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `352`.
    temp555-ai_len = 4.
    temp555-len = 6.
    temp555-numeric = abap_true.
    temp555-decimals = abap_true.
    temp555-title = `AREA (yd2)`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `353`.
    temp555-ai_len = 4.
    temp555-len = 6.
    temp555-numeric = abap_true.
    temp555-decimals = abap_true.
    temp555-title = `AREA (in2), log`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `354`.
    temp555-ai_len = 4.
    temp555-len = 6.
    temp555-numeric = abap_true.
    temp555-decimals = abap_true.
    temp555-title = `AREA (ft2), log`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `355`.
    temp555-ai_len = 4.
    temp555-len = 6.
    temp555-numeric = abap_true.
    temp555-decimals = abap_true.
    temp555-title = `AREA (yd2), log`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `356`.
    temp555-ai_len = 4.
    temp555-len = 6.
    temp555-numeric = abap_true.
    temp555-decimals = abap_true.
    temp555-title = `NET WEIGHT (t oz)`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `357`.
    temp555-ai_len = 4.
    temp555-len = 6.
    temp555-numeric = abap_true.
    temp555-decimals = abap_true.
    temp555-title = `NET VOLUME (oz)`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `360`.
    temp555-ai_len = 4.
    temp555-len = 6.
    temp555-numeric = abap_true.
    temp555-decimals = abap_true.
    temp555-title = `NET VOLUME (qt)`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `361`.
    temp555-ai_len = 4.
    temp555-len = 6.
    temp555-numeric = abap_true.
    temp555-decimals = abap_true.
    temp555-title = `NET VOLUME (g)`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `362`.
    temp555-ai_len = 4.
    temp555-len = 6.
    temp555-numeric = abap_true.
    temp555-decimals = abap_true.
    temp555-title = `VOLUME (qt), log`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `363`.
    temp555-ai_len = 4.
    temp555-len = 6.
    temp555-numeric = abap_true.
    temp555-decimals = abap_true.
    temp555-title = `VOLUME (g), log`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `364`.
    temp555-ai_len = 4.
    temp555-len = 6.
    temp555-numeric = abap_true.
    temp555-decimals = abap_true.
    temp555-title = `VOLUME (in3)`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `365`.
    temp555-ai_len = 4.
    temp555-len = 6.
    temp555-numeric = abap_true.
    temp555-decimals = abap_true.
    temp555-title = `VOLUME (ft3)`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `366`.
    temp555-ai_len = 4.
    temp555-len = 6.
    temp555-numeric = abap_true.
    temp555-decimals = abap_true.
    temp555-title = `VOLUME (yd3)`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `367`.
    temp555-ai_len = 4.
    temp555-len = 6.
    temp555-numeric = abap_true.
    temp555-decimals = abap_true.
    temp555-title = `VOLUME (in3), log`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `368`.
    temp555-ai_len = 4.
    temp555-len = 6.
    temp555-numeric = abap_true.
    temp555-decimals = abap_true.
    temp555-title = `VOLUME (ft3), log`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `369`.
    temp555-ai_len = 4.
    temp555-len = 6.
    temp555-numeric = abap_true.
    temp555-decimals = abap_true.
    temp555-title = `VOLUME (yd3), log`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `37`.
    temp555-ai_len = 2.
    temp555-len = 8.
    temp555-var = abap_true.
    temp555-numeric = abap_true.
    temp555-title = `COUNT`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `390`.
    temp555-ai_len = 4.
    temp555-len = 15.
    temp555-var = abap_true.
    temp555-numeric = abap_true.
    temp555-decimals = abap_true.
    temp555-title = `AMOUNT`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `391`.
    temp555-ai_len = 4.
    temp555-len = 18.
    temp555-var = abap_true.
    temp555-numeric = abap_true.
    temp555-decimals = abap_true.
    temp555-title = `AMOUNT`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `392`.
    temp555-ai_len = 4.
    temp555-len = 15.
    temp555-var = abap_true.
    temp555-numeric = abap_true.
    temp555-decimals = abap_true.
    temp555-title = `PRICE`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `393`.
    temp555-ai_len = 4.
    temp555-len = 18.
    temp555-var = abap_true.
    temp555-numeric = abap_true.
    temp555-decimals = abap_true.
    temp555-title = `PRICE`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `394`.
    temp555-ai_len = 4.
    temp555-len = 4.
    temp555-numeric = abap_true.
    temp555-decimals = abap_true.
    temp555-title = `PRCNT OFF`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `395`.
    temp555-ai_len = 4.
    temp555-len = 6.
    temp555-numeric = abap_true.
    temp555-decimals = abap_true.
    temp555-title = `PRICE/UoM`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `400`.
    temp555-ai_len = 3.
    temp555-len = 30.
    temp555-var = abap_true.
    temp555-title = `ORDER NUMBER`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `401`.
    temp555-ai_len = 3.
    temp555-len = 30.
    temp555-var = abap_true.
    temp555-title = `GINC`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `402`.
    temp555-ai_len = 3.
    temp555-len = 17.
    temp555-numeric = abap_true.
    temp555-title = `GSIN`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `403`.
    temp555-ai_len = 3.
    temp555-len = 30.
    temp555-var = abap_true.
    temp555-title = `ROUTE`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `410`.
    temp555-ai_len = 3.
    temp555-len = 13.
    temp555-numeric = abap_true.
    temp555-check = abap_true.
    temp555-title = `SHIP TO LOC`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `411`.
    temp555-ai_len = 3.
    temp555-len = 13.
    temp555-numeric = abap_true.
    temp555-check = abap_true.
    temp555-title = `BILL TO`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `412`.
    temp555-ai_len = 3.
    temp555-len = 13.
    temp555-numeric = abap_true.
    temp555-check = abap_true.
    temp555-title = `PURCHASE FROM`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `413`.
    temp555-ai_len = 3.
    temp555-len = 13.
    temp555-numeric = abap_true.
    temp555-check = abap_true.
    temp555-title = `SHIP FOR LOC`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `414`.
    temp555-ai_len = 3.
    temp555-len = 13.
    temp555-numeric = abap_true.
    temp555-check = abap_true.
    temp555-title = `LOC No.`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `415`.
    temp555-ai_len = 3.
    temp555-len = 13.
    temp555-numeric = abap_true.
    temp555-check = abap_true.
    temp555-title = `PAY TO`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `416`.
    temp555-ai_len = 3.
    temp555-len = 13.
    temp555-numeric = abap_true.
    temp555-check = abap_true.
    temp555-title = `PROD/SERV LOC`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `417`.
    temp555-ai_len = 3.
    temp555-len = 13.
    temp555-numeric = abap_true.
    temp555-check = abap_true.
    temp555-title = `PARTY`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `420`.
    temp555-ai_len = 3.
    temp555-len = 20.
    temp555-var = abap_true.
    temp555-title = `SHIP TO POST`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `421`.
    temp555-ai_len = 3.
    temp555-len = 12.
    temp555-var = abap_true.
    temp555-title = `SHIP TO POST`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `422`.
    temp555-ai_len = 3.
    temp555-len = 3.
    temp555-numeric = abap_true.
    temp555-title = `ORIGIN`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `423`.
    temp555-ai_len = 3.
    temp555-len = 15.
    temp555-var = abap_true.
    temp555-numeric = abap_true.
    temp555-title = `COUNTRY - INITIAL PROCESS.`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `424`.
    temp555-ai_len = 3.
    temp555-len = 3.
    temp555-numeric = abap_true.
    temp555-title = `COUNTRY - PROCESS.`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `425`.
    temp555-ai_len = 3.
    temp555-len = 15.
    temp555-var = abap_true.
    temp555-numeric = abap_true.
    temp555-title = `COUNTRY - DISASSEMBLY`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `426`.
    temp555-ai_len = 3.
    temp555-len = 3.
    temp555-numeric = abap_true.
    temp555-title = `COUNTRY - FULL PROCESS`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `7001`.
    temp555-ai_len = 4.
    temp555-len = 13.
    temp555-numeric = abap_true.
    temp555-title = `NSN`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `7002`.
    temp555-ai_len = 4.
    temp555-len = 30.
    temp555-var = abap_true.
    temp555-title = `MEAT CUT`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `7003`.
    temp555-ai_len = 4.
    temp555-len = 10.
    temp555-numeric = abap_true.
    temp555-title = `EXPIRY TIME`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `7004`.
    temp555-ai_len = 4.
    temp555-len = 4.
    temp555-var = abap_true.
    temp555-numeric = abap_true.
    temp555-title = `ACTIVE POTENCY`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `7005`.
    temp555-ai_len = 4.
    temp555-len = 12.
    temp555-var = abap_true.
    temp555-title = `CATCH AREA`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `7006`.
    temp555-ai_len = 4.
    temp555-len = 6.
    temp555-numeric = abap_true.
    temp555-is_date = abap_true.
    temp555-title = `FIRST FREEZE DATE`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `7007`.
    temp555-ai_len = 4.
    temp555-len = 12.
    temp555-var = abap_true.
    temp555-numeric = abap_true.
    temp555-title = `HARVEST DATE`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `7008`.
    temp555-ai_len = 4.
    temp555-len = 3.
    temp555-var = abap_true.
    temp555-title = `AQUATIC SPECIES`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `7009`.
    temp555-ai_len = 4.
    temp555-len = 10.
    temp555-var = abap_true.
    temp555-title = `FISHING GEAR TYPE`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `7010`.
    temp555-ai_len = 4.
    temp555-len = 2.
    temp555-var = abap_true.
    temp555-title = `PROD METHOD`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `8001`.
    temp555-ai_len = 4.
    temp555-len = 14.
    temp555-numeric = abap_true.
    temp555-title = `DIMENSIONS`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `8002`.
    temp555-ai_len = 4.
    temp555-len = 20.
    temp555-var = abap_true.
    temp555-title = `CMT No.`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `8003`.
    temp555-ai_len = 4.
    temp555-len = 30.
    temp555-var = abap_true.
    temp555-title = `GRAI`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `8004`.
    temp555-ai_len = 4.
    temp555-len = 30.
    temp555-var = abap_true.
    temp555-title = `GIAI`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `8005`.
    temp555-ai_len = 4.
    temp555-len = 6.
    temp555-numeric = abap_true.
    temp555-title = `PRICE PER UNIT`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `8006`.
    temp555-ai_len = 4.
    temp555-len = 18.
    temp555-numeric = abap_true.
    temp555-title = `ITIP`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `8007`.
    temp555-ai_len = 4.
    temp555-len = 34.
    temp555-var = abap_true.
    temp555-title = `IBAN`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `8008`.
    temp555-ai_len = 4.
    temp555-len = 12.
    temp555-var = abap_true.
    temp555-numeric = abap_true.
    temp555-title = `PROD TIME`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `8010`.
    temp555-ai_len = 4.
    temp555-len = 30.
    temp555-var = abap_true.
    temp555-title = `CPID`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `8011`.
    temp555-ai_len = 4.
    temp555-len = 12.
    temp555-var = abap_true.
    temp555-numeric = abap_true.
    temp555-title = `CPID SERIAL`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `8012`.
    temp555-ai_len = 4.
    temp555-len = 20.
    temp555-var = abap_true.
    temp555-title = `VERSION`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `8013`.
    temp555-ai_len = 4.
    temp555-len = 25.
    temp555-var = abap_true.
    temp555-title = `GMN`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `8017`.
    temp555-ai_len = 4.
    temp555-len = 18.
    temp555-numeric = abap_true.
    temp555-check = abap_true.
    temp555-title = `GSRN - PROVIDER`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `8018`.
    temp555-ai_len = 4.
    temp555-len = 18.
    temp555-numeric = abap_true.
    temp555-check = abap_true.
    temp555-title = `GSRN - RECIPIENT`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `8019`.
    temp555-ai_len = 4.
    temp555-len = 10.
    temp555-var = abap_true.
    temp555-numeric = abap_true.
    temp555-title = `SRIN`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `8020`.
    temp555-ai_len = 4.
    temp555-len = 25.
    temp555-var = abap_true.
    temp555-title = `REF No.`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `8200`.
    temp555-ai_len = 4.
    temp555-len = 70.
    temp555-var = abap_true.
    temp555-title = `PRODUCT URL`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `90`.
    temp555-ai_len = 2.
    temp555-len = 30.
    temp555-var = abap_true.
    temp555-title = `INTERNAL`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `91`.
    temp555-ai_len = 2.
    temp555-len = 90.
    temp555-var = abap_true.
    temp555-title = `INTERNAL`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `92`.
    temp555-ai_len = 2.
    temp555-len = 90.
    temp555-var = abap_true.
    temp555-title = `INTERNAL`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `93`.
    temp555-ai_len = 2.
    temp555-len = 90.
    temp555-var = abap_true.
    temp555-title = `INTERNAL`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `94`.
    temp555-ai_len = 2.
    temp555-len = 90.
    temp555-var = abap_true.
    temp555-title = `INTERNAL`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `95`.
    temp555-ai_len = 2.
    temp555-len = 90.
    temp555-var = abap_true.
    temp555-title = `INTERNAL`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `96`.
    temp555-ai_len = 2.
    temp555-len = 90.
    temp555-var = abap_true.
    temp555-title = `INTERNAL`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `97`.
    temp555-ai_len = 2.
    temp555-len = 90.
    temp555-var = abap_true.
    temp555-title = `INTERNAL`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `98`.
    temp555-ai_len = 2.
    temp555-len = 90.
    temp555-var = abap_true.
    temp555-title = `INTERNAL`.
    INSERT temp555 INTO TABLE temp554.
    CLEAR temp555.
    temp555-prefix = `99`.
    temp555-ai_len = 2.
    temp555-len = 90.
    temp555-var = abap_true.
    temp555-title = `INTERNAL`.
    INSERT temp555 INTO TABLE temp554.
    result = temp554.

  ENDMETHOD.

  METHOD msg_get_rap_cause_value.

    " the name of an IF_ABAP_BEHV=>T_FAIL_CAUSE value to its base value;
    " -1 for a name this release does not know, which the text keeps
    " (the upper-case name in a variable first: the downport turns the
    " SWITCH into a CASE, whose operand takes no built-in function on 7.02)
    DATA lv_name TYPE string.
    DATA temp663 TYPE i.
    lv_name = to_upper( name ).

    CASE lv_name.
      WHEN `UNSPECIFIC`.
        temp663 = 0.
      WHEN `UNAUTHORIZED`.
        temp663 = 401.
      WHEN `NOT_FOUND`.
        temp663 = 404.
      WHEN `CONFLICT`.
        temp663 = 409.
      WHEN `LOCKED`.
        temp663 = 423.
      WHEN `DEPENDENCY`.
        temp663 = 424.
      WHEN `NOT_IMPLEMENTED`.
        temp663 = 501.
      WHEN `DISABLED`.
        temp663 = 4221.
      WHEN `READONLY`.
        temp663 = 4222.
      WHEN OTHERS.
        temp663 = -1.
    ENDCASE.
    result = temp663.

  ENDMETHOD.

  METHOD conv_get_string_by_xstring_cp.

    DATA conv          TYPE REF TO object.
    DATA conv_codepage TYPE c LENGTH 21.
    DATA conv_in_class TYPE c LENGTH 18.
    DATA lv_encoding   TYPE c LENGTH 20.
    DATA lx_first      TYPE REF TO cx_root.

    CLEAR result.
    invalid = abap_false.

    TRY.

        conv_codepage = `CL_ABAP_CONV_CODEPAGE`.
        CALL METHOD (conv_codepage)=>create_in
          EXPORTING
            codepage = codepage
          RECEIVING
            instance = conv.

        CALL METHOD conv->(`IF_ABAP_CONV_IN~CONVERT`)
          EXPORTING
            source = val
          RECEIVING
            result = result.
        RETURN.

      CATCH cx_sy_conversion_codepage.
        " the API is there and the bytes are not valid in this code page -
        " the classic API would reject them too
        CLEAR result.
        invalid = abap_true.
        RETURN.

      CATCH cx_root INTO lx_first ##NO_HANDLER.
        " deliberate: capturing the cause IS the handling - it is chained into
        " UNSUPPORTED_CODEPAGE_API below if the classic API fails too. Falling
        " through is the point; the modern class is absent on older releases,
        " which is the whole reason both paths exist. A code page the modern
        " class does not know (CX_PARAMETER_INVALID_RANGE) falls through too
    ENDTRY.

    " The classic API. Guarded by its own TRY since 2026-09: it used to be the
    " BODY of the CATCH above, so when it failed too the dynamic-call
    " exception left this method raw. On a release that has neither class -
    " and in any runtime that is not an SAP system, where a dynamic
    " CALL METHOD resolves nothing - that reached the caller as
    " CX_SY_DYN_CALL_ILLEGAL_CLASS, which nothing here catches by name.
    " The view builder is one of those callers and builds its
    " control-character set through this method, so a missing codepage class
    " took down every view render with an exception that named a kernel
    " class rather than the framework.
    TRY.

        conv_in_class = `CL_ABAP_CONV_IN_CE`.
        lv_encoding = encoding.
        CALL METHOD (conv_in_class)=>create
          EXPORTING
            encoding = lv_encoding
          RECEIVING
            conv     = conv.

        CALL METHOD conv->(`CONVERT`)
          EXPORTING
            input = val
          IMPORTING
            data  = result.

      CATCH cx_sy_conversion_codepage.
        CLEAR result.
        invalid = abap_true.

      CATCH cx_root.
        RAISE EXCEPTION TYPE z2ui5_cx_pdf_error
          EXPORTING
            val      = |UNSUPPORTED_CODEPAGE_API - neither CL_ABAP_CONV_CODEPAGE | &&
                       |nor CL_ABAP_CONV_IN_CE could convert here|
            previous = lx_first.
    ENDTRY.

  ENDMETHOD.

ENDCLASS.
