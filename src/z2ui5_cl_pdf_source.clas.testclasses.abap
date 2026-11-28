"! An object with a field of every kind a class of it has to declare
CLASS lcl_types DEFINITION FINAL.

  PUBLIC SECTION.

    CONSTANTS c_fixed TYPE string VALUE `constant`.
    CLASS-DATA gv_static TYPE string.
    DATA code   TYPE c LENGTH 3.
    DATA digits TYPE n LENGTH 4.
    DATA bytes  TYPE x LENGTH 2.
    DATA day    TYPE d.
    DATA time   TYPE t.
    DATA ratio  TYPE f.
    DATA amount TYPE p LENGTH 6 DECIMALS 3.
    DATA image  TYPE xstring.
    DATA other  TYPE REF TO lcl_types.
    DATA t_text TYPE string_table.

    METHODS constructor.

  PRIVATE SECTION.

    DATA hidden TYPE string.

ENDCLASS.

CLASS lcl_types IMPLEMENTATION.

  METHOD constructor.
    " every attribute is there for its type alone
    gv_static = c_fixed.
    code = `ABC`.
    digits = 1.
    bytes = `FF`.
    day = `20260131`.
    time = `120000`.
    ratio = 1.
    amount = 1.
    image = `FF`.
    other = me.
    INSERT hidden INTO TABLE t_text.
  ENDMETHOD.

ENDCLASS.

CLASS ltcl_source DEFINITION FINAL
  FOR TESTING RISK LEVEL HARMLESS DURATION SHORT.

  PRIVATE SECTION.

    "! a class as somebody pastes it: comments, chains, types of its own
    DATA mv_class TYPE string.

    METHODS setup.

    METHODS name_of_the_class      FOR TESTING.
    METHODS fields_of_the_class    FOR TESTING.
    METHODS fields_declared_oddly  FOR TESTING.
    METHODS text_of_a_class        FOR TESTING.
    METHODS text_of_a_method       FOR TESTING.
    METHODS text_as_it_is          FOR TESTING.
    METHODS method_of_a_text       FOR TESTING.
    METHODS method_in_statements   FOR TESTING.
    METHODS class_with_another_form FOR TESTING.
    METHODS class_without_the_method FOR TESTING.
    METHODS class_without_a_body   FOR TESTING.
    METHODS class_of_an_object     FOR TESTING.
    METHODS class_of_every_type    FOR TESTING.
    METHODS class_of_a_form        FOR TESTING.
    METHODS class_of_an_empty_form FOR TESTING.

ENDCLASS.

CLASS ltcl_source IMPLEMENTATION.

  METHOD setup.
    mv_class =
      |CLASS zcl_my_note DEFINITION PUBLIC FINAL CREATE PUBLIC.\n| &&
      |\n| &&
      |  PUBLIC SECTION.\n| &&
      |\n| &&
      |    " a delivery note. With a period, and a `backquote` in the comment.\n| &&
      |    INTERFACES zmy_if_pdf_data.\n| &&
      |\n| &&
      |    TYPES:\n| &&
      |      BEGIN OF ty_s_address,\n| &&
      |        street TYPE string,\n| &&
      |        city   TYPE string,\n| &&
      |      END OF ty_s_address.\n| &&
      |    TYPES:\n| &&
      |      BEGIN OF ty_s_item,\n| &&
      |        posnr TYPE i,\n| &&
      |        arktx TYPE string,\n| &&
      |        lfimg TYPE p LENGTH 8 DECIMALS 2,\n| &&
      |      END OF ty_s_item.\n| &&
      |    TYPES ty_t_item TYPE STANDARD TABLE OF ty_s_item WITH EMPTY KEY.\n| &&
      |\n| &&
      |    CONSTANTS c_kind TYPE string VALUE `NOTE.`.\n| &&
      |    CLASS-DATA gv_count TYPE i.\n| &&
      |* a comment line. DATA not_this TYPE i.\n| &&
      |    DATA vbeln   TYPE vbak-vbeln. " the number\n| &&
      |    DATA name    TYPE string.\n| &&
      |    DATA address TYPE ty_s_address.\n| &&
      |    DATA t_items TYPE ty_t_item.\n| &&
      |\n| &&
      |    METHODS read IMPORTING vbeln TYPE clike.\n| &&
      |\n| &&
      |  PRIVATE SECTION.\n| &&
      |    DATA secret TYPE string.\n| &&
      |\n| &&
      |ENDCLASS.\n| &&
      |\n| &&
      |CLASS zcl_my_note IMPLEMENTATION.\n| &&
      |\n| &&
      |  METHOD read.\n| &&
      |    me->vbeln = vbeln.\n| &&
      |  ENDMETHOD.\n| &&
      |\n| &&
      |  METHOD zmy_if_pdf_data~get.\n| &&
      |\n| &&
      |    " written by the editor - a `backquote` here must not count\n| &&
      |    result = `<form version="1"><FORMAT>A5</FORMAT><T_ELEMENT><item><TYPE>TEXT</TYPE>` &&\n| &&
      |             `<TEXT>a ```` b</TEXT></item></T_ELEMENT></form>`.\n| &&
      |\n| &&
      |  ENDMETHOD.\n| &&
      |\n| &&
      |ENDCLASS.\n|.
  ENDMETHOD.

  METHOD name_of_the_class.
    cl_abap_unit_assert=>assert_equals( exp = `ZCL_MY_NOTE` act = z2ui5_cl_pdf_source=>class_name( mv_class ) ).
    " a method, a text, nothing: no class
    cl_abap_unit_assert=>assert_initial( z2ui5_cl_pdf_source=>class_name( `  METHOD x~get. ENDMETHOD.` ) ).
    cl_abap_unit_assert=>assert_initial( z2ui5_cl_pdf_source=>class_name( `<form></form>` ) ).
    cl_abap_unit_assert=>assert_initial( z2ui5_cl_pdf_source=>class_name( `` ) ).
    " a comment that says DEFINITION in front of the class
    cl_abap_unit_assert=>assert_equals(
        exp = `ZCL_B`
        act = z2ui5_cl_pdf_source=>class_name( |" the old DEFINITION was wrong\nclass zcl_b definition public.| ) ).
  ENDMETHOD.

  METHOD fields_of_the_class.
    " the public instance attributes, in the order they are declared: a
    " value, the components of a structure, a table with its columns
    DATA(lt_field) = z2ui5_cl_pdf_source=>fields( mv_class ).
    DATA(lt_expected) = VALUE z2ui5_cl_pdf_form=>ty_t_field(
        ( path = `VBELN`          kind = `VALUE` )
        ( path = `NAME`           kind = `VALUE` )
        ( path = `ADDRESS-STREET` kind = `VALUE` )
        ( path = `ADDRESS-CITY`   kind = `VALUE` )
        ( path = `T_ITEMS`        kind = `TABLE` )
        ( path = `POSNR`          kind = `COLUMN` parent = `T_ITEMS` )
        ( path = `ARKTX`          kind = `COLUMN` parent = `T_ITEMS` )
        ( path = `LFIMG`          kind = `COLUMN` parent = `T_ITEMS` ) ).
    cl_abap_unit_assert=>assert_equals( exp = lt_expected act = lt_field ).
    " no class, no fields
    cl_abap_unit_assert=>assert_initial( z2ui5_cl_pdf_source=>fields( `DATA x TYPE i.` ) ).
  ENDMETHOD.

  METHOD fields_declared_oddly.
    " a chain of attributes, a structure and a table declared with the
    " attribute, a structure in a structure, a type that names another, a
    " type of the class written with the class, a length in parentheses,
    " references, a table of a type the source does not know
    DATA(lv_class) =
      |class zcl_odd definition public.\n  public section.\n| &&
      |    types ty_name type string.\n| &&
      |    types: begin of ty_s_row, a type i, b type ty_name, end of ty_s_row,\n| &&
      |           ty_t_row type sorted table of ty_s_row with unique key a,\n| &&
      |           ty_t_alias type ty_t_row.\n| &&
      |    data: one type ty_name, two(10) type c,\n| &&
      |          begin of head, city type string,\n| &&
      |            begin of geo, lat type f, end of geo,\n| &&
      |          end of head.\n| &&
      |    data t_direct type standard table of zcl_odd=>ty_s_row with default key.\n| &&
      |    data t_alias type ty_t_alias.\n| &&
      |    data t_unknown type table of mara.\n| &&
      |    data t_ddic type ztt_any.\n| &&
      |    data o_ref type ref to object.\n| &&
      |    data t_refs type standard table of ref to object with empty key.\n| &&
      |endclass.\n|.
    DATA(lt_expected) = VALUE z2ui5_cl_pdf_form=>ty_t_field(
        ( path = `ONE`           kind = `VALUE` )
        ( path = `TWO`           kind = `VALUE` )
        ( path = `HEAD-CITY`     kind = `VALUE` )
        ( path = `HEAD-GEO-LAT`  kind = `VALUE` )
        ( path = `T_DIRECT`      kind = `TABLE` )
        ( path = `A`             kind = `COLUMN` parent = `T_DIRECT` )
        ( path = `B`             kind = `COLUMN` parent = `T_DIRECT` )
        ( path = `T_ALIAS`       kind = `TABLE` )
        ( path = `A`             kind = `COLUMN` parent = `T_ALIAS` )
        ( path = `B`             kind = `COLUMN` parent = `T_ALIAS` )
        ( path = `T_UNKNOWN`     kind = `TABLE` )
        ( path = `T_DDIC`        kind = `VALUE` )
        ( path = `T_REFS`        kind = `TABLE` ) ).
    cl_abap_unit_assert=>assert_equals( exp = lt_expected
                                        act = z2ui5_cl_pdf_source=>fields( lv_class ) ).
  ENDMETHOD.

  METHOD text_of_a_class.
    " the literals of get( ) - not those of the rest of the class, not the
    " backquotes of a comment - joined, a doubled backquote one
    cl_abap_unit_assert=>assert_equals(
        exp = '<form version="1"><FORMAT>A5</FORMAT><T_ELEMENT><item><TYPE>TEXT</TYPE><TEXT>a `` b</TEXT></item></T_ELEMENT></form>'
        act = z2ui5_cl_pdf_source=>form_text( mv_class ) ).
    " and it is a form
    DATA(ls_form) = z2ui5_cl_pdf_form=>parse( z2ui5_cl_pdf_source=>form_text( mv_class ) ).
    cl_abap_unit_assert=>assert_equals( exp = `A5` act = ls_form-format ).
    cl_abap_unit_assert=>assert_equals( exp = 'a `` b' act = ls_form-t_element[ 1 ]-text ).
  ENDMETHOD.

  METHOD text_of_a_method.
    DATA(lv_method) = |  METHOD zif_any~get.\n\n    result = `<form>` &&\n             `</form>`.\n\n  ENDMETHOD.\n|.
    cl_abap_unit_assert=>assert_equals( exp = `<form></form>`
                                        act = z2ui5_cl_pdf_source=>form_text( lv_method ) ).
    " a method that returns nothing, a class that has no method
    cl_abap_unit_assert=>assert_initial( z2ui5_cl_pdf_source=>form_text( |METHOD zif_any~get.\nENDMETHOD.| ) ).
    cl_abap_unit_assert=>assert_initial(
        z2ui5_cl_pdf_source=>form_text( |CLASS zcl_a DEFINITION.\n  PUBLIC SECTION.\n    DATA a TYPE string VALUE `x`.\nENDCLASS.| ) ).
  ENDMETHOD.

  METHOD text_as_it_is.
    cl_abap_unit_assert=>assert_equals( exp = `<form><A>1</A></form>`
                                        act = z2ui5_cl_pdf_source=>form_text( `<form><A>1</A></form>` ) ).
    " literals without a method around them
    cl_abap_unit_assert=>assert_equals( exp = `<form></form>`
                                        act = z2ui5_cl_pdf_source=>form_text( 'result = `<form>` && `</form>`.' ) ).
  ENDMETHOD.

  METHOD method_of_a_text.
    cl_abap_unit_assert=>assert_equals(
        exp = |  METHOD zif_any~get.\n\n    result = `<form>a ``b``</form>`.\n\n  ENDMETHOD.\n|
        act = z2ui5_cl_pdf_source=>method_get( text      = '<form>a `b`</form>'
                                               interface = `ZIF_ANY` ) ).
    " no text: a method that returns none
    cl_abap_unit_assert=>assert_equals(
        exp = |  METHOD zif_any~get.\n\n    result = ``.\n\n  ENDMETHOD.\n|
        act = z2ui5_cl_pdf_source=>method_get( text      = ``
                                               interface = `zif_any` ) ).
  ENDMETHOD.

  METHOD method_in_statements.
    " 100 characters a literal, 100 literals a statement - and the text
    " comes back out of it
    DATA(lv_text) = repeat( val = '0123456789`'
                            occ = 2000 ).
    DATA(lv_method) = z2ui5_cl_pdf_source=>method_get( text      = lv_text
                                                       interface = `zif_any` ).
    cl_abap_unit_assert=>assert_equals( exp = 2
                                        act = count( val = lv_method
                                                     sub = `result = result &&` ) ).
    cl_abap_unit_assert=>assert_equals( exp = 3
                                        act = count( val = lv_method
                                                     sub = |`.\n| ) ).
    DATA(lv_line_feed) = |\n|.
    SPLIT lv_method AT lv_line_feed INTO TABLE DATA(lt_line).
    LOOP AT lt_line INTO DATA(lv_line).
      cl_abap_unit_assert=>assert_true( xsdbool( strlen( lv_line ) <= 220 ) ).
    ENDLOOP.
    cl_abap_unit_assert=>assert_equals( exp = lv_text
                                        act = z2ui5_cl_pdf_source=>form_text( lv_method ) ).
  ENDMETHOD.

  METHOD class_with_another_form.
    " the method the class has returns the new text; its first line - the
    " interface as this class names it - and everything else stay
    DATA(lv_class) = z2ui5_cl_pdf_source=>with_form( val       = mv_class
                                                     text      = `<form><FORMAT>A3</FORMAT></form>`
                                                     interface = `z2ui5_if_pdf_data` ).
    cl_abap_unit_assert=>assert_equals( exp = `<form><FORMAT>A3</FORMAT></form>`
                                        act = z2ui5_cl_pdf_source=>form_text( lv_class ) ).
    cl_abap_unit_assert=>assert_true(
        xsdbool( lv_class CS |  METHOD zmy_if_pdf_data~get.\n\n    result = `<form><FORMAT>A3</FORMAT></form>`.\n\n  ENDMETHOD.\n\nENDCLASS.| ) ).
    cl_abap_unit_assert=>assert_false( xsdbool( lv_class CS `A5` ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( lv_class CS |  METHOD read.\n    me->vbeln = vbeln.\n  ENDMETHOD.| ) ).
    cl_abap_unit_assert=>assert_equals( exp = z2ui5_cl_pdf_source=>fields( mv_class )
                                        act = z2ui5_cl_pdf_source=>fields( lv_class ) ).
    " and once more: what was written is read and replaced the same way
    DATA(lv_again) = z2ui5_cl_pdf_source=>with_form( val       = lv_class
                                                     text      = `<form></form>`
                                                     interface = `z2ui5_if_pdf_data` ).
    cl_abap_unit_assert=>assert_equals( exp = 1 act = count( val = lv_again sub = `~get.` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `<form></form>` act = z2ui5_cl_pdf_source=>form_text( lv_again ) ).
  ENDMETHOD.

  METHOD class_without_the_method.
    " an implementation without get( ): the method is added, for the
    " interface the class names
    DATA(lv_class) =
      |CLASS zcl_new DEFINITION PUBLIC.\n  PUBLIC SECTION.\n    INTERFACES zmy_if_pdf_data.\n    DATA a TYPE string.\n| &&
      |ENDCLASS.\n\nCLASS zcl_new IMPLEMENTATION.\n\nENDCLASS.\n|.
    DATA(lv_result) = z2ui5_cl_pdf_source=>with_form( val       = lv_class
                                                      text      = `<form></form>`
                                                      interface = `z2ui5_if_pdf_data` ).
    cl_abap_unit_assert=>assert_equals(
        exp = |CLASS zcl_new DEFINITION PUBLIC.\n  PUBLIC SECTION.\n    INTERFACES zmy_if_pdf_data.\n    DATA a TYPE string.\n| &&
              |ENDCLASS.\n\nCLASS zcl_new IMPLEMENTATION.\n\n| &&
              |  METHOD zmy_if_pdf_data~get.\n\n    result = `<form></form>`.\n\n  ENDMETHOD.\n\nENDCLASS.\n|
        act = lv_result ).
  ENDMETHOD.

  METHOD class_without_a_body.
    " a definition alone: an implementation with the method, for the
    " interface of the editor when the class names none
    DATA(lv_class) = |CLASS zcl_new DEFINITION PUBLIC.\n  PUBLIC SECTION.\n    DATA a TYPE string.\nENDCLASS.|.
    DATA(lv_result) = z2ui5_cl_pdf_source=>with_form( val       = lv_class
                                                      text      = `<form></form>`
                                                      interface = `z2ui5_if_pdf_data` ).
    cl_abap_unit_assert=>assert_equals(
        exp = |CLASS zcl_new DEFINITION PUBLIC.\n  PUBLIC SECTION.\n    DATA a TYPE string.\nENDCLASS.\n\n| &&
              |CLASS zcl_new IMPLEMENTATION.\n\n| &&
              |  METHOD z2ui5_if_pdf_data~get.\n\n    result = `<form></form>`.\n\n  ENDMETHOD.\n\nENDCLASS.\n|
        act = lv_result ).
  ENDMETHOD.

  METHOD class_of_an_object.
    " a class the system has, written out of what it shows of itself: its
    " public attributes, a structure and the rows of a table as types that
    " are declared before they are used
    DATA(lo_demo) = NEW z2ui5_cl_pdf_data_demo( ).
    DATA(lv_class) = z2ui5_cl_pdf_source=>class_of_data( name      = `ZCL_COPY`
                                                         interface = `Z2UI5_IF_PDF_DATA`
                                                         data      = lo_demo
                                                         text      = `<form></form>` ).
    cl_abap_unit_assert=>assert_true(
        xsdbool( lv_class CP |CLASS zcl_copy DEFINITION\n  PUBLIC\n  FINAL\n  CREATE PUBLIC.\n\n  PUBLIC SECTION.\n\n    INTERFACES z2ui5_if_pdf_data.\n\n*| ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( lv_class CS |    DATA vbeln TYPE string.\n| ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( lv_class CS |    DATA address TYPE ty_s_address.\n| ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( lv_class CS |    DATA t_items TYPE ty_t_t_items.\n| ) ).
    cl_abap_unit_assert=>assert_true(
        xsdbool( lv_class CS |    TYPES:\n      BEGIN OF ty_s_address,\n        street TYPE string,\n        postcode TYPE string,\n| &&
                             |        city TYPE string,\n      END OF ty_s_address.\n| ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( lv_class CS |        posnr TYPE i,\n| ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( lv_class CS |        lfimg TYPE p LENGTH 8 DECIMALS 2,\n| ) ).
    cl_abap_unit_assert=>assert_true(
        xsdbool( lv_class CS |      END OF ty_s_t_items.\n    TYPES ty_t_t_items TYPE STANDARD TABLE OF ty_s_t_items WITH DEFAULT KEY.\n| ) ).
    cl_abap_unit_assert=>assert_true(
        xsdbool( lv_class CS |CLASS zcl_copy IMPLEMENTATION.\n\n  METHOD z2ui5_if_pdf_data~get.\n\n    result = `<form></form>`.\n\n  ENDMETHOD.\n\nENDCLASS.\n| ) ).
    " a type before the attribute that has it
    cl_abap_unit_assert=>assert_true( xsdbool( find( val = lv_class sub = `BEGIN OF ty_s_address` )
                                               < find( val = lv_class sub = `DATA address` ) ) ).

    " and what was written reads as the class does: the same fields, the form
    DATA(lt_written) = z2ui5_cl_pdf_source=>fields( lv_class ).
    DATA(lt_real) = z2ui5_cl_pdf_form=>fields( lo_demo ).
    SORT lt_written BY parent path.
    SORT lt_real BY parent path.
    cl_abap_unit_assert=>assert_equals( exp = lt_real act = lt_written ).
    cl_abap_unit_assert=>assert_equals( exp = `ZCL_COPY` act = z2ui5_cl_pdf_source=>class_name( lv_class ) ).
    cl_abap_unit_assert=>assert_equals( exp = `<form></form>` act = z2ui5_cl_pdf_source=>form_text( lv_class ) ).
  ENDMETHOD.

  METHOD class_of_every_type.
    " a field with its length - characters of a text, bytes of the rest -,
    " a table of fields, a reference; nothing that is not a public
    " instance attribute
    DATA(lv_class) = z2ui5_cl_pdf_source=>class_of_data( name      = `zcl_types`
                                                         interface = `zif_any`
                                                         data      = NEW lcl_types( )
                                                         text      = `` ).
    DATA(lt_expected) = VALUE string_table(
        ( `    DATA code TYPE c LENGTH 3.` )
        ( `    DATA digits TYPE n LENGTH 4.` )
        ( `    DATA bytes TYPE x LENGTH 2.` )
        ( `    DATA day TYPE d.` )
        ( `    DATA time TYPE t.` )
        ( `    DATA ratio TYPE f.` )
        ( `    DATA amount TYPE p LENGTH 6 DECIMALS 3.` )
        ( `    DATA image TYPE xstring.` )
        ( `    DATA other TYPE REF TO object.` )
        ( `    TYPES ty_t_t_text TYPE STANDARD TABLE OF string WITH DEFAULT KEY.` )
        ( `    DATA t_text TYPE ty_t_t_text.` ) ).
    LOOP AT lt_expected INTO DATA(lv_line).
      cl_abap_unit_assert=>assert_true( act = xsdbool( lv_class CS |{ lv_line }\n| )
                                        msg = lv_line ).
    ENDLOOP.
    cl_abap_unit_assert=>assert_false( xsdbool( lv_class CS `hidden` ) ).
    cl_abap_unit_assert=>assert_false( xsdbool( lv_class CS `gv_static` ) ).
    cl_abap_unit_assert=>assert_false( xsdbool( lv_class CS `c_fixed` ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( lv_class CS |    result = ``.\n| ) ).
  ENDMETHOD.

  METHOD class_of_a_form.
    " a form without a class: the fields it names are the attributes. A
    " field of a structure makes the structure, a table element the table,
    " an image that comes from the data its bytes; a name that is no name
    " and the numbers of the pages make nothing
    DATA(ls_form) = z2ui5_cl_pdf_form=>new_form( ).
    ls_form-header = `Note {VBELN}, page {page} of {pages}`.
    ls_form-t_element = VALUE #(
        ( type = z2ui5_cl_pdf_form=>cs_type-text
          text = `{NAME} in {address-city}, {ADDRESS-GEO-LAT} {VBELN} {1BAD} {a b} {open` )
        ( type = z2ui5_cl_pdf_form=>cs_type-table source = `t_items`
          t_column = VALUE #( ( name = `posnr` ) ( name = `ARKTX` ) ( name = `` ) ( name = `posnr` ) ) )
        ( type = z2ui5_cl_pdf_form=>cs_type-image source = `LOGO` )
        ( type = z2ui5_cl_pdf_form=>cs_type-table source = `NAME` ) ).
    cl_abap_unit_assert=>assert_equals(
        exp = |CLASS zcl_my_form DEFINITION\n  PUBLIC\n  FINAL\n  CREATE PUBLIC.\n\n| &&
              |  PUBLIC SECTION.\n\n| &&
              |    INTERFACES z2ui5_if_pdf_data.\n\n| &&
              |    TYPES:\n      BEGIN OF ty_s_address_geo,\n        lat TYPE string,\n      END OF ty_s_address_geo.\n| &&
              |    TYPES:\n      BEGIN OF ty_s_address,\n        city TYPE string,\n        geo TYPE ty_s_address_geo,\n| &&
              |      END OF ty_s_address.\n| &&
              |    TYPES:\n      BEGIN OF ty_s_t_items,\n        posnr TYPE string,\n        arktx TYPE string,\n| &&
              |      END OF ty_s_t_items.\n| &&
              |    TYPES ty_t_t_items TYPE STANDARD TABLE OF ty_s_t_items WITH DEFAULT KEY.\n\n| &&
              |    DATA vbeln TYPE string.\n| &&
              |    DATA name TYPE string.\n| &&
              |    DATA address TYPE ty_s_address.\n| &&
              |    DATA t_items TYPE ty_t_t_items.\n| &&
              |    DATA logo TYPE xstring.\n\n| &&
              |  PROTECTED SECTION.\n  PRIVATE SECTION.\nENDCLASS.\n\n\n| &&
              |CLASS zcl_my_form IMPLEMENTATION.\n\n| &&
              |  METHOD z2ui5_if_pdf_data~get.\n\n    result = `<form></form>`.\n\n  ENDMETHOD.\n\nENDCLASS.\n|
        act = z2ui5_cl_pdf_source=>class_of_form( name      = `ZCL_MY_FORM`
                                                  interface = `z2ui5_if_pdf_data`
                                                  form      = ls_form
                                                  text      = `<form></form>` ) ).
  ENDMETHOD.

  METHOD class_of_an_empty_form.
    " nothing named: a class without attributes, still a form
    DATA(lv_class) = z2ui5_cl_pdf_source=>class_of_form( name      = `zcl_empty`
                                                         interface = `zif_any`
                                                         form      = z2ui5_cl_pdf_form=>new_form( )
                                                         text      = `<form></form>` ).
    cl_abap_unit_assert=>assert_equals(
        exp = |CLASS zcl_empty DEFINITION\n  PUBLIC\n  FINAL\n  CREATE PUBLIC.\n\n  PUBLIC SECTION.\n\n| &&
              |    INTERFACES zif_any.\n\n  PROTECTED SECTION.\n  PRIVATE SECTION.\nENDCLASS.\n\n\n| &&
              |CLASS zcl_empty IMPLEMENTATION.\n\n  METHOD zif_any~get.\n\n    result = `<form></form>`.\n\n  ENDMETHOD.\n\nENDCLASS.\n|
        act = lv_class ).
    cl_abap_unit_assert=>assert_initial( z2ui5_cl_pdf_source=>fields( lv_class ) ).
  ENDMETHOD.

ENDCLASS.
