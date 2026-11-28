CLASS ltcl_editor DEFINITION FINAL
  FOR TESTING RISK LEVEL HARMLESS DURATION SHORT.

  PRIVATE SECTION.

    " the editor driven through the real framework, one roundtrip per call
    DATA mo_test TYPE REF TO z2ui5_cl_ui5_test.

    METHODS setup RAISING cx_static_check.

    METHODS starts_with_the_sample    FOR TESTING RAISING cx_static_check.
    METHODS preview_is_a_pdf          FOR TESTING RAISING cx_static_check.
    METHODS select_shows_properties   FOR TESTING RAISING cx_static_check.
    METHODS edit_changes_the_element  FOR TESTING RAISING cx_static_check.
    METHODS edit_survives_a_selection FOR TESTING RAISING cx_static_check.
    METHODS add_behind_the_selection  FOR TESTING RAISING cx_static_check.
    METHODS add_every_type            FOR TESTING RAISING cx_static_check.
    METHODS delete_selected           FOR TESTING RAISING cx_static_check.
    METHODS move_up_and_down          FOR TESTING RAISING cx_static_check.
    METHODS columns_of_a_table        FOR TESTING RAISING cx_static_check.
    METHODS form_properties           FOR TESTING RAISING cx_static_check.
    METHODS new_form_is_empty         FOR TESTING RAISING cx_static_check.
    METHODS wrong_colour_keeps_pdf    FOR TESTING RAISING cx_static_check.
    METHODS download_hands_over_pdf   FOR TESTING RAISING cx_static_check.
    METHODS save_needs_a_name         FOR TESTING RAISING cx_static_check.

    "! The form the editor holds after the last roundtrip
    METHODS form
      RETURNING
        VALUE(result) TYPE z2ui5_cl_pdf_form=>ty_s_form.

    "! The position of the first element of a type, 0 for none
    METHODS first_of
      IMPORTING
        type          TYPE string
      RETURNING
        VALUE(result) TYPE i.

ENDCLASS.

CLASS ltcl_editor IMPLEMENTATION.

  METHOD setup.
    mo_test = z2ui5_cl_ui5_test=>start( NEW z2ui5_cl_pdf_editor( ) ).
  ENDMETHOD.

  METHOD form.
    " the instance of the last roundtrip - an older reference is a dead one
    result = CAST z2ui5_cl_pdf_editor( mo_test->app( ) )->form( ).
  ENDMETHOD.

  METHOD first_of.
    DATA(ls_form) = form( ).
    LOOP AT ls_form-t_element ASSIGNING FIELD-SYMBOL(<element>).
      IF <element>-type = type.
        result = sy-tabix.
        RETURN.
      ENDIF.
    ENDLOOP.
  ENDMETHOD.

  METHOD starts_with_the_sample.
    DATA(ls_form) = form( ).
    cl_abap_unit_assert=>assert_equals( exp = `DELIVERY_NOTE` act = ls_form-name ).
    cl_abap_unit_assert=>assert_equals( exp = 11 act = lines( ls_form-t_element ) ).
    cl_abap_unit_assert=>assert_equals( exp = `DELIVERY_NOTE` act = mo_test->model( `/MS_HEAD/NAME` ) ).

    " three panes: the elements, the properties, the printout
    DATA(lv_view) = mo_test->view_xml( ).
    cl_abap_unit_assert=>assert_true( xsdbool( lv_view CS `<l:Splitter` ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( lv_view CS `<core:HTML` ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( lv_view CS `ADD_TABLE` ) ).

    " the first element is selected and its properties are on screen
    cl_abap_unit_assert=>assert_equals( exp = `Address window` act = mo_test->model( `/MS_EDIT/NAME` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `Information` act = mo_test->model( `/MT_LIST/0/HIGHLIGHT` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `None` act = mo_test->model( `/MT_LIST/1/HIGHLIGHT` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `Address window` act = mo_test->model( `/MT_LIST/0/TITLE` ) ).
  ENDMETHOD.

  METHOD preview_is_a_pdf.
    " an iframe with the file as a data URI: %PDF-1.4 in base64 starts with
    " JVBERi0x
    DATA(lv_preview) = mo_test->model( `/MV_PREVIEW` ).
    cl_abap_unit_assert=>assert_true( xsdbool( lv_preview CS `<iframe ` ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( lv_preview CS `src="data:application/pdf;base64,JVBERi0x` ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( strlen( lv_preview ) > 1000 ) ).
  ENDMETHOD.

  METHOD select_shows_properties.
    " the position in the list counts from 0: the second element is the address
    mo_test->event( val   = `SELECT`
                    t_arg = VALUE #( ( `1` ) ) ).
    cl_abap_unit_assert=>assert_equals( exp = `Address` act = mo_test->model( `/MS_EDIT/NAME` ) ).
    cl_abap_unit_assert=>assert_equals( exp = |\{NAME\}\n\{STREET\}\n\{POSTCODE\} \{CITY\}|
                                        act = mo_test->model( `/MS_EDIT/TEXT` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `Information` act = mo_test->model( `/MT_LIST/1/HIGHLIGHT` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `None` act = mo_test->model( `/MT_LIST/0/HIGHLIGHT` ) ).
    " a fixed text has a font, a position and a width, but no fill colour
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/FONT` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/POSITION` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/WIDTH` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MS_SHOW/FILL` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MS_SHOW/TABLE` ) ).
  ENDMETHOD.

  METHOD edit_changes_the_element.
    DATA(lv_before) = mo_test->model( `/MV_PREVIEW` ).
    DATA(lv_index) = first_of( z2ui5_cl_pdf_form=>cs_type-text ).
    mo_test->event( val   = `SELECT`
                    t_arg = VALUE #( ( |{ lv_index - 1 }| ) ) ).
    mo_test->set_model( path = `/MS_EDIT/TEXT`
                        val  = `Changed text` ).
    mo_test->set_model( path = `/MS_EDIT/SIZE`
                        val  = 14 ).
    mo_test->event( `APPLY` ).

    DATA(ls_form) = form( ).
    cl_abap_unit_assert=>assert_equals( exp = `Changed text` act = ls_form-t_element[ lv_index ]-text ).
    cl_abap_unit_assert=>assert_equals( exp = 14 act = ls_form-t_element[ lv_index ]-size ).
    " the list shows the new text and the printout is another one
    cl_abap_unit_assert=>assert_equals( exp = `Changed text (fixed)`
                                        act = mo_test->model( |/MT_LIST/{ lv_index - 1 }/INFO| ) ).
    cl_abap_unit_assert=>assert_differs( exp = lv_before act = mo_test->model( `/MV_PREVIEW` ) ).
  ENDMETHOD.

  METHOD edit_survives_a_selection.
    " no APPLY in between: what was typed goes into the element it was
    " typed for when another one is selected
    mo_test->set_model( path = `/MS_EDIT/NAME`
                        val  = `Renamed` ).
    mo_test->event( val   = `SELECT`
                    t_arg = VALUE #( ( `3` ) ) ).
    DATA(ls_form) = form( ).
    cl_abap_unit_assert=>assert_equals( exp = `Renamed` act = ls_form-t_element[ 1 ]-name ).
    cl_abap_unit_assert=>assert_equals( exp = `Below the address` act = mo_test->model( `/MS_EDIT/NAME` ) ).
  ENDMETHOD.

  METHOD add_behind_the_selection.
    mo_test->event( val   = `SELECT`
                    t_arg = VALUE #( ( `1` ) ) ).
    mo_test->event( `ADD_TEXT` ).
    DATA(ls_form) = form( ).
    cl_abap_unit_assert=>assert_equals( exp = 12 act = lines( ls_form-t_element ) ).
    cl_abap_unit_assert=>assert_equals( exp = `Text` act = ls_form-t_element[ 3 ]-text ).
    cl_abap_unit_assert=>assert_equals( exp = `Address` act = ls_form-t_element[ 2 ]-name ).
    " and the new element is the selected one
    cl_abap_unit_assert=>assert_equals( exp = `Information` act = mo_test->model( `/MT_LIST/2/HIGHLIGHT` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `Text` act = mo_test->model( `/MS_EDIT/TEXT` ) ).

    " with the last element selected it goes to the end
    mo_test->event( val   = `SELECT`
                    t_arg = VALUE #( ( `11` ) ) ).
    mo_test->event( `ADD_SPACE` ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = z2ui5_cl_pdf_form=>cs_type-space act = ls_form-t_element[ 13 ]-type ).
  ENDMETHOD.

  METHOD add_every_type.
    mo_test->event( `NEW` ).
    mo_test->event( `ADD_TEXT` ).
    mo_test->event( `ADD_TABLE` ).
    mo_test->event( `ADD_LINE` ).
    mo_test->event( `ADD_RECT` ).
    mo_test->event( `ADD_SPACE` ).
    mo_test->event( `ADD_PAGE_BREAK` ).
    DATA(ls_form) = form( ).
    cl_abap_unit_assert=>assert_equals( exp = 6 act = lines( ls_form-t_element ) ).
    cl_abap_unit_assert=>assert_equals( exp = `TEXT` act = ls_form-t_element[ 1 ]-type ).
    cl_abap_unit_assert=>assert_equals( exp = `TABLE` act = ls_form-t_element[ 2 ]-type ).
    cl_abap_unit_assert=>assert_equals( exp = 2 act = lines( ls_form-t_element[ 2 ]-t_column ) ).
    cl_abap_unit_assert=>assert_equals( exp = `LINE` act = ls_form-t_element[ 3 ]-type ).
    cl_abap_unit_assert=>assert_equals( exp = `RECT` act = ls_form-t_element[ 4 ]-type ).
    cl_abap_unit_assert=>assert_true( ls_form-t_element[ 4 ]-fixed ).
    cl_abap_unit_assert=>assert_equals( exp = `SPACE` act = ls_form-t_element[ 5 ]-type ).
    cl_abap_unit_assert=>assert_equals( exp = `PAGE_BREAK` act = ls_form-t_element[ 6 ]-type ).
    " a page break has nothing to set but its name
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/ELEMENT` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MS_SHOW/TEXT` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MS_SHOW/HEIGHT` ) ).
    " and the form still prints
    cl_abap_unit_assert=>assert_true( xsdbool( mo_test->model( `/MV_PREVIEW` ) CS `data:application/pdf;base64,` ) ).
  ENDMETHOD.

  METHOD delete_selected.
    mo_test->event( val   = `SELECT`
                    t_arg = VALUE #( ( `10` ) ) ).
    mo_test->event( `DELETE` ).
    DATA(ls_form) = form( ).
    cl_abap_unit_assert=>assert_equals( exp = 10 act = lines( ls_form-t_element ) ).
    " the last one was deleted: the one before it is selected now
    cl_abap_unit_assert=>assert_equals( exp = `Information` act = mo_test->model( `/MT_LIST/9/HIGHLIGHT` ) ).

    DO 10 TIMES.
      mo_test->event( `DELETE` ).
    ENDDO.
    ls_form = form( ).
    cl_abap_unit_assert=>assert_initial( ls_form-t_element ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MS_SHOW/ELEMENT` ) ).
    " nothing left to delete
    mo_test->event( `DELETE` ).
    cl_abap_unit_assert=>assert_initial( form( )-t_element ).
  ENDMETHOD.

  METHOD move_up_and_down.
    mo_test->event( val   = `SELECT`
                    t_arg = VALUE #( ( `1` ) ) ).
    mo_test->event( `UP` ).
    DATA(ls_form) = form( ).
    cl_abap_unit_assert=>assert_equals( exp = `Address` act = ls_form-t_element[ 1 ]-name ).
    cl_abap_unit_assert=>assert_equals( exp = `Address window` act = ls_form-t_element[ 2 ]-name ).
    cl_abap_unit_assert=>assert_equals( exp = `Information` act = mo_test->model( `/MT_LIST/0/HIGHLIGHT` ) ).
    " it is the first one now: up does nothing
    mo_test->event( `UP` ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = `Address` act = ls_form-t_element[ 1 ]-name ).

    mo_test->event( `DOWN` ).
    mo_test->event( `DOWN` ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = `Address` act = ls_form-t_element[ 3 ]-name ).
    cl_abap_unit_assert=>assert_equals( exp = 11 act = lines( ls_form-t_element ) ).
  ENDMETHOD.

  METHOD columns_of_a_table.
    DATA(lv_index) = first_of( z2ui5_cl_pdf_form=>cs_type-table ).
    mo_test->event( val   = `SELECT`
                    t_arg = VALUE #( ( |{ lv_index - 1 }| ) ) ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/TABLE` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `MATNR` act = mo_test->model( `/MT_COLUMN/1/NAME` ) ).

    mo_test->event( `COLUMN_ADD` ).
    DATA(ls_form) = form( ).
    cl_abap_unit_assert=>assert_equals( exp = 5 act = lines( ls_form-t_element[ lv_index ]-t_column ) ).

    " the new column gets its component, the first one goes
    mo_test->set_model( path = `/MT_COLUMN/4/NAME`
                        val  = `MEINS` ).
    mo_test->event( val   = `COLUMN_DELETE`
                    t_arg = VALUE #( ( `0` ) ) ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = 4 act = lines( ls_form-t_element[ lv_index ]-t_column ) ).
    cl_abap_unit_assert=>assert_equals( exp = `MATNR` act = ls_form-t_element[ lv_index ]-t_column[ 1 ]-name ).
    cl_abap_unit_assert=>assert_equals( exp = `MEINS` act = ls_form-t_element[ lv_index ]-t_column[ 4 ]-name ).
    cl_abap_unit_assert=>assert_equals( exp = `4 columns from T_ITEMS`
                                        act = mo_test->model( |/MT_LIST/{ lv_index - 1 }/INFO| ) ).
  ENDMETHOD.

  METHOD form_properties.
    DATA(lv_before) = mo_test->model( `/MV_PREVIEW` ).
    mo_test->set_model( path = `/MS_HEAD/ORIENTATION`
                        val  = `L` ).
    mo_test->set_model( path = `/MS_HEAD/MARGIN_LEFT`
                        val  = 30 ).
    mo_test->set_model( path = `/MS_HEAD/FOOTER`
                        val  = `Footer` ).
    mo_test->event( `APPLY` ).
    DATA(ls_form) = form( ).
    cl_abap_unit_assert=>assert_equals( exp = `L` act = ls_form-orientation ).
    cl_abap_unit_assert=>assert_equals( exp = 30 act = ls_form-margin_left ).
    cl_abap_unit_assert=>assert_equals( exp = `Footer` act = ls_form-footer ).
    cl_abap_unit_assert=>assert_differs( exp = lv_before act = mo_test->model( `/MV_PREVIEW` ) ).
  ENDMETHOD.

  METHOD new_form_is_empty.
    mo_test->event( `NEW` ).
    DATA(ls_form) = form( ).
    cl_abap_unit_assert=>assert_initial( ls_form-name ).
    cl_abap_unit_assert=>assert_initial( ls_form-t_element ).
    cl_abap_unit_assert=>assert_equals( exp = `A4` act = ls_form-format ).
    cl_abap_unit_assert=>assert_equals( exp = 20 act = ls_form-margin_top ).
    cl_abap_unit_assert=>assert_equals( exp = `[]` act = mo_test->model( `/MT_LIST` ) ).
    " an empty form is one empty page
    cl_abap_unit_assert=>assert_true( xsdbool( mo_test->model( `/MV_PREVIEW` ) CS `data:application/pdf;base64,` ) ).

    mo_test->event( `SAMPLE` ).
    cl_abap_unit_assert=>assert_equals( exp = 11 act = lines( form( )-t_element ) ).
  ENDMETHOD.

  METHOD wrong_colour_keeps_pdf.
    " a colour that is none: the form does not print, the user is told and
    " the last printout stays
    DATA(lv_before) = mo_test->model( `/MV_PREVIEW` ).
    mo_test->set_model( path = `/MS_EDIT/COLOR`
                        val  = `red` ).
    mo_test->event( `APPLY` ).
    cl_abap_unit_assert=>assert_equals( exp = lv_before act = mo_test->model( `/MV_PREVIEW` ) ).
    DATA(lt_message) = mo_test->messages( ).
    cl_abap_unit_assert=>assert_equals( exp = 1 act = lines( lt_message ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( lt_message[ 1 ]-text CS `red` ) ).

    mo_test->set_model( path = `/MS_EDIT/COLOR`
                        val  = `FF0000` ).
    mo_test->event( `APPLY` ).
    cl_abap_unit_assert=>assert_differs( exp = lv_before act = mo_test->model( `/MV_PREVIEW` ) ).
    cl_abap_unit_assert=>assert_initial( mo_test->messages( ) ).
  ENDMETHOD.

  METHOD download_hands_over_pdf.
    mo_test->event( `DOWNLOAD` ).
    DATA(lt_action) = mo_test->actions( ).
    cl_abap_unit_assert=>assert_equals( exp = 1 act = lines( lt_action ) ).
    DATA(lv_response) = mo_test->response( ).
    cl_abap_unit_assert=>assert_true( xsdbool( lv_response CS `DOWNLOAD_B64_FILE` ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( lv_response CS `DELIVERY_NOTE.pdf` ) ).
  ENDMETHOD.

  METHOD save_needs_a_name.
    mo_test->set_model( path = `/MS_HEAD/NAME`
                        val  = `   ` ).
    mo_test->event( `SAVE` ).
    DATA(lt_message) = mo_test->messages( ).
    cl_abap_unit_assert=>assert_equals( exp = 1 act = lines( lt_message ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( lt_message[ 1 ]-text CS `name` ) ).
  ENDMETHOD.

ENDCLASS.


"! Saving and loading writes the table of z2ui5_cl_pdf_db and commits - a
"! test of its own, with the risk level that says so
CLASS ltcl_editor_db DEFINITION FINAL
  FOR TESTING RISK LEVEL DANGEROUS DURATION SHORT.

  PRIVATE SECTION.

    DATA mo_test TYPE REF TO z2ui5_cl_ui5_test.

    METHODS setup RAISING cx_static_check.
    METHODS teardown.

    METHODS save_open_and_load FOR TESTING RAISING cx_static_check.

ENDCLASS.

CLASS ltcl_editor_db IMPLEMENTATION.

  METHOD setup.
    mo_test = z2ui5_cl_ui5_test=>start( NEW z2ui5_cl_pdf_editor( ) ).
  ENDMETHOD.

  METHOD teardown.
    z2ui5_cl_pdf_db=>delete_by_handle( handle  = `PDF_FORM`
                                       handle2 = `UNIT_TEST_FORM` ).
  ENDMETHOD.

  METHOD save_open_and_load.
    " saved under its name in upper case, with one element changed
    mo_test->set_model( path = `/MS_HEAD/NAME`
                        val  = `unit_test_form` ).
    mo_test->set_model( path = `/MS_EDIT/NAME`
                        val  = `Saved element` ).
    mo_test->event( `SAVE` ).
    DATA(lt_message) = mo_test->messages( ).
    cl_abap_unit_assert=>assert_equals( exp = 1 act = lines( lt_message ) ).
    cl_abap_unit_assert=>assert_equals( exp = `Form UNIT_TEST_FORM saved` act = lt_message[ 1 ]-text ).
    cl_abap_unit_assert=>assert_equals( exp = `UNIT_TEST_FORM` act = mo_test->model( `/MS_HEAD/NAME` ) ).

    " what a program that prints the form reads
    DATA(ls_stored) = z2ui5_cl_pdf_editor=>load( `unit_test_form` ).
    cl_abap_unit_assert=>assert_equals( exp = `Saved element` act = ls_stored-t_element[ 1 ]-name ).
    cl_abap_unit_assert=>assert_equals( exp = 11 act = lines( ls_stored-t_element ) ).
    cl_abap_unit_assert=>assert_equals( exp = 20 act = ls_stored-margin_left ).

    " the editor forgets it, the dialog lists it, a press brings it back
    mo_test->event( `NEW` ).
    DATA(ls_empty) = CAST z2ui5_cl_pdf_editor( mo_test->app( ) )->form( ).
    cl_abap_unit_assert=>assert_initial( ls_empty-t_element ).
    mo_test->event( `OPEN` ).
    cl_abap_unit_assert=>assert_true( xsdbool( mo_test->popup_xml( ) CS `Open a form` ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( mo_test->model( `/MT_SAVED` ) CS `UNIT_TEST_FORM` ) ).
    mo_test->event( val   = `LOAD`
                    t_arg = VALUE #( ( `UNIT_TEST_FORM` ) ) ).
    cl_abap_unit_assert=>assert_initial( mo_test->popup_xml( ) ).
    DATA(ls_form) = CAST z2ui5_cl_pdf_editor( mo_test->app( ) )->form( ).
    cl_abap_unit_assert=>assert_equals( exp = `UNIT_TEST_FORM` act = ls_form-name ).
    cl_abap_unit_assert=>assert_equals( exp = `Saved element` act = ls_form-t_element[ 1 ]-name ).
    cl_abap_unit_assert=>assert_equals( exp = `Saved element` act = mo_test->model( `/MS_EDIT/NAME` ) ).

    " a name nothing is stored under: an error box, the form stays
    mo_test->event( val   = `LOAD`
                    t_arg = VALUE #( ( `NO_SUCH_FORM` ) ) ).
    lt_message = mo_test->messages( ).
    cl_abap_unit_assert=>assert_equals( exp = 1 act = lines( lt_message ) ).
    cl_abap_unit_assert=>assert_equals( exp = `error` act = lt_message[ 1 ]-type ).
    ls_form = CAST z2ui5_cl_pdf_editor( mo_test->app( ) )->form( ).
    cl_abap_unit_assert=>assert_equals( exp = `UNIT_TEST_FORM` act = ls_form-name ).
  ENDMETHOD.

ENDCLASS.
