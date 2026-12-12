CLASS ltcl_editor DEFINITION FINAL
  FOR TESTING RISK LEVEL HARMLESS DURATION MEDIUM.

  PRIVATE SECTION.

    " the editor driven through the real framework, one roundtrip per call
    DATA mo_test TYPE REF TO /z2ui5/cl_ui5_test.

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
    METHODS code_is_the_method_get    FOR TESTING RAISING cx_static_check.
    METHODS code_reads_as_the_form    FOR TESTING RAISING cx_static_check.
    METHODS code_in_statements        FOR TESTING RAISING cx_static_check.
    METHODS code_is_copied            FOR TESTING RAISING cx_static_check.
    METHODS class_in_class_out        FOR TESTING RAISING cx_static_check.
    METHODS class_without_a_form      FOR TESTING RAISING cx_static_check.
    METHODS class_for_a_form_alone    FOR TESTING RAISING cx_static_check.
    METHODS every_sample_opens        FOR TESTING RAISING cx_static_check.
    METHODS export_warns_of_interface FOR TESTING RAISING cx_static_check.
    METHODS import_keeps_other_methods FOR TESTING RAISING cx_static_check.

    "! The source of a class the system does not have
    METHODS a_class
      RETURNING
        VALUE(result) TYPE string.
    METHODS paste_opens_a_form        FOR TESTING RAISING cx_static_check.
    METHODS paste_that_is_no_form     FOR TESTING RAISING cx_static_check.
    METHODS data_class_offers_fields  FOR TESTING RAISING cx_static_check.
    METHODS data_class_fills_preview  FOR TESTING RAISING cx_static_check.
    METHODS data_class_that_is_none   FOR TESTING RAISING cx_static_check.
    METHODS field_into_a_text         FOR TESTING RAISING cx_static_check.
    METHODS field_table_and_column    FOR TESTING RAISING cx_static_check.
    METHODS absolute_shows_the_canvas FOR TESTING RAISING cx_static_check.
    METHODS canvas_rows_of_the_form   FOR TESTING RAISING cx_static_check.
    METHODS canvas_moves_an_element   FOR TESTING RAISING cx_static_check.
    METHODS canvas_removes_and_adds   FOR TESTING RAISING cx_static_check.
    METHODS canvas_columns            FOR TESTING RAISING cx_static_check.
    METHODS canvas_and_properties     FOR TESTING RAISING cx_static_check.
    METHODS canvas_before_any_event   FOR TESTING RAISING cx_static_check.
    METHODS printout_instead_of_canvas FOR TESTING RAISING cx_static_check.
    METHODS view_stays_with_the_sample FOR TESTING RAISING cx_static_check.
    METHODS layout_is_a_form_property FOR TESTING RAISING cx_static_check.
    METHODS add_on_the_canvas         FOR TESTING RAISING cx_static_check.
    METHODS barcode_and_image         FOR TESTING RAISING cx_static_check.
    METHODS image_upload              FOR TESTING RAISING cx_static_check.
    METHODS image_upload_refused      FOR TESTING RAISING cx_static_check.
    METHODS unknown_placeholder       FOR TESTING RAISING cx_static_check.
    METHODS flow_to_canvas_places     FOR TESTING RAISING cx_static_check.
    METHODS definition_is_checked     FOR TESTING RAISING cx_static_check.
    METHODS export_for_702            FOR TESTING RAISING cx_static_check.
    METHODS draft_is_stored           FOR TESTING RAISING cx_static_check.
    METHODS draft_comes_back          FOR TESTING RAISING cx_static_check.
    METHODS text_conditions_and_more  FOR TESTING RAISING cx_static_check.
    METHODS barcode_symbology         FOR TESTING RAISING cx_static_check.
    METHODS table_sums_and_lines      FOR TESTING RAISING cx_static_check.
    METHODS block_per_row             FOR TESTING RAISING cx_static_check.
    METHODS header_footer_areas       FOR TESTING RAISING cx_static_check.
    METHODS field_with_a_format       FOR TESTING RAISING cx_static_check.
    METHODS background_and_font       FOR TESTING RAISING cx_static_check.
    METHODS archive_and_e_invoice     FOR TESTING RAISING cx_static_check.
    METHODS canvas_symbology_and_block FOR TESTING RAISING cx_static_check.
    METHODS html_element              FOR TESTING RAISING cx_static_check.
    METHODS html_takes_a_field        FOR TESTING RAISING cx_static_check.
    METHODS html_on_the_canvas        FOR TESTING RAISING cx_static_check.
    METHODS right_to_left             FOR TESTING RAISING cx_static_check.
    METHODS column_barcode            FOR TESTING RAISING cx_static_check.
    METHODS delete_of_a_row           FOR TESTING RAISING cx_static_check.
    METHODS duplicate_an_element      FOR TESTING RAISING cx_static_check.
    METHODS drag_a_row                FOR TESTING RAISING cx_static_check.
    METHODS undo_and_redo             FOR TESTING RAISING cx_static_check.
    METHODS undo_of_what_was_typed    FOR TESTING RAISING cx_static_check.
    METHODS undo_starts_with_a_form   FOR TESTING RAISING cx_static_check.
    METHODS pane_of_element_or_form   FOR TESTING RAISING cx_static_check.
    METHODS colour_is_picked          FOR TESTING RAISING cx_static_check.
    METHODS keys_are_bound            FOR TESTING RAISING cx_static_check.
    METHODS nothing_selected          FOR TESTING RAISING cx_static_check.
    METHODS samples_with_a_printout   FOR TESTING RAISING cx_static_check.
    METHODS field_out_of_the_menu     FOR TESTING RAISING cx_static_check.
    METHODS bold_and_italic           FOR TESTING RAISING cx_static_check.
    METHODS block_moves_its_rows_in   FOR TESTING RAISING cx_static_check.
    METHODS several_rows_at_once      FOR TESTING RAISING cx_static_check.
    METHODS copy_into_another_form    FOR TESTING RAISING cx_static_check.
    METHODS placeholder_is_declared   FOR TESTING RAISING cx_static_check.
    METHODS canvas_click_selects      FOR TESTING RAISING cx_static_check.
    METHODS hidden_for_a_while        FOR TESTING RAISING cx_static_check.
    METHODS hidden_on_the_canvas      FOR TESTING RAISING cx_static_check.
    METHODS printed_when_it_changed   FOR TESTING RAISING cx_static_check.
    METHODS sample_values_of_the_user FOR TESTING RAISING cx_static_check.
    METHODS field_as_an_amount        FOR TESTING RAISING cx_static_check.
    METHODS choices_of_a_condition    FOR TESTING RAISING cx_static_check.
    METHODS dropped_onto_a_block      FOR TESTING RAISING cx_static_check.
    METHODS columns_in_the_pane       FOR TESTING RAISING cx_static_check.
    METHODS check_lists_what_is_wrong FOR TESTING RAISING cx_static_check.
    METHODS class_as_a_file           FOR TESTING RAISING cx_static_check.
    METHODS rows_of_a_sample_table    FOR TESTING RAISING cx_static_check.
    METHODS changed_form_is_asked_for FOR TESTING RAISING cx_static_check.
    METHODS look_for_the_ticked       FOR TESTING RAISING cx_static_check.
    METHODS outside_the_page          FOR TESTING RAISING cx_static_check.
    METHODS help_and_used_colours     FOR TESTING RAISING cx_static_check.
    METHODS data_of_a_real_document   FOR TESTING RAISING cx_static_check.
    METHODS delete_key_in_the_list    FOR TESTING RAISING cx_static_check.

    "! The position of a field in the list of the data fields, 0 for none
    METHODS field_index
      IMPORTING
        path          TYPE string
        kind          TYPE string
      RETURNING
        VALUE(result) TYPE i.

    "! The form the editor holds after the last roundtrip
    METHODS form
      RETURNING
        VALUE(result) TYPE zabaputil_cl_util_pdf_form=>ty_s_form.

    "! An element of that form
    METHODS element
      IMPORTING
        index         TYPE i
      RETURNING
        VALUE(result) TYPE zabaputil_cl_util_pdf_form=>ty_s_element.

    "! The position of the first element of a type, 0 for none
    METHODS first_of
      IMPORTING
        type          TYPE string
      RETURNING
        VALUE(result) TYPE i.

ENDCLASS.

CLASS ltcl_editor IMPLEMENTATION.

  METHOD setup.
    " the editor opens on the class; the tests work on the elements of the
    " form, so that is the tab they start on
    mo_test = /z2ui5/cl_ui5_test=>start( NEW /z2ui5/cl_pdf_editor( ) ).
    mo_test->set_model( path = `/MV_TAB`
                        val  = `ELEMENTS` ).
    mo_test->event( `TAB` ).
  ENDMETHOD.

  METHOD form.
    " the instance of the last roundtrip - an older reference is a dead one
    result = CAST /z2ui5/cl_pdf_editor( mo_test->app( ) )->form( ).
  ENDMETHOD.

  METHOD element.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    ls_form = form( ).
    result = ls_form-t_element[ index ].
  ENDMETHOD.

  METHOD first_of.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    FIELD-SYMBOLS <element> LIKE LINE OF ls_form-t_element.
    ls_form = form( ).
    LOOP AT ls_form-t_element ASSIGNING <element>.
      IF <element>-type = type.
        result = sy-tabix.
        RETURN.
      ENDIF.
    ENDLOOP.
  ENDMETHOD.

  METHOD delete_of_a_row.
    DATA ls_before TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    " the bin of the first row, while the third element is selected: that
    " row goes, and the selection stays with its element
    ls_before = form( ).
    mo_test->event( val   = `SELECT`
                    t_arg = VALUE string_table( ( `2` ) ) ).
    mo_test->event( val   = `DELETE`
                    t_arg = VALUE string_table( ( `0` ) ) ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = lines( ls_before-t_element ) - 1 act = lines( ls_form-t_element ) ).
    cl_abap_unit_assert=>assert_equals( exp = ls_before-t_element[ 2 ] act = ls_form-t_element[ 1 ] ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MT_LIST/1/SELECTED` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MT_LIST/0/SELECTED` ) ).
    " every row has its bin and its copy
    cl_abap_unit_assert=>assert_true( xsdbool( mo_test->view_xml( ) CS `sap-icon://delete` ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( mo_test->view_xml( ) CS `<CustomListItem` ) ).
    " a row that is not there
    mo_test->event( val   = `DELETE`
                    t_arg = VALUE string_table( ( `99` ) ) ).
    cl_abap_unit_assert=>assert_equals( exp = lines( ls_form-t_element ) act = lines( form( )-t_element ) ).
  ENDMETHOD.

  METHOD duplicate_an_element.
    DATA ls_before TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA ls_copy LIKE LINE OF ls_form-t_element.
    ls_before = form( ).
    mo_test->event( val   = `DUPLICATE`
                    t_arg = VALUE string_table( ( `1` ) ) ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = lines( ls_before-t_element ) + 1 act = lines( ls_form-t_element ) ).
    " behind what it was made of, with its name - and selected
    ls_copy = ls_before-t_element[ 2 ].
    ls_copy-name = |{ ls_copy-name } copy|.
    cl_abap_unit_assert=>assert_equals( exp = ls_copy act = ls_form-t_element[ 3 ] ).
    cl_abap_unit_assert=>assert_equals( exp = ls_before-t_element[ 3 ] act = ls_form-t_element[ 4 ] ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MT_LIST/2/SELECTED` ) ).

    " the key copies the selected element; on a canvas a copy stands apart
    mo_test->set_model( path = `/MS_HEAD/ABSOLUTE`
                        val  = abap_true ).
    mo_test->event( `LAYOUT` ).
    ls_before = form( ).
    mo_test->event( `DUPLICATE_KEY` ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = lines( ls_before-t_element ) + 1 act = lines( ls_form-t_element ) ).
    cl_abap_unit_assert=>assert_equals( exp = ls_before-t_element[ 1 ]-x + 5 act = ls_form-t_element[ 2 ]-x ).
    cl_abap_unit_assert=>assert_equals( exp = ls_before-t_element[ 1 ]-y + 5 act = ls_form-t_element[ 2 ]-y ).
  ENDMETHOD.

  METHOD drag_a_row.
    DATA ls_before TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    ls_before = form( ).
    " the first row behind the third
    mo_test->event( val   = `MOVE`
                    t_arg = VALUE string_table( ( `0` ) ( `2` ) ( `After` ) ) ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = ls_before-t_element[ 2 ] act = ls_form-t_element[ 1 ] ).
    cl_abap_unit_assert=>assert_equals( exp = ls_before-t_element[ 3 ] act = ls_form-t_element[ 2 ] ).
    cl_abap_unit_assert=>assert_equals( exp = ls_before-t_element[ 1 ] act = ls_form-t_element[ 3 ] ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MT_LIST/2/SELECTED` ) ).
    " and back to the top: before the first
    mo_test->event( val   = `MOVE`
                    t_arg = VALUE string_table( ( `2` ) ( `0` ) ( `Before` ) ) ).
    cl_abap_unit_assert=>assert_equals( exp = ls_before-t_element act = form( )-t_element ).
    " onto itself is no move
    mo_test->event( val   = `MOVE`
                    t_arg = VALUE string_table( ( `1` ) ( `1` ) ( `After` ) ) ).
    cl_abap_unit_assert=>assert_equals( exp = ls_before-t_element act = form( )-t_element ).
    cl_abap_unit_assert=>assert_true( xsdbool( mo_test->view_xml( ) CS `<dnd:DragDropInfo` ) ).
  ENDMETHOD.

  METHOD undo_and_redo.
    DATA ls_before TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA ls_after TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    ls_before = form( ).
    " a selection is no step
    mo_test->event( val   = `SELECT`
                    t_arg = VALUE string_table( ( `3` ) ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MV_CAN_UNDO` ) ).

    mo_test->event( val   = `DELETE`
                    t_arg = VALUE string_table( ( `3` ) ) ).
    mo_test->event( `ADD_TEXT` ).
    ls_after = form( ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MV_CAN_UNDO` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MV_CAN_REDO` ) ).

    " two steps back: the form as it was, and the deleted element selected
    mo_test->event( `UNDO` ).
    cl_abap_unit_assert=>assert_equals( exp = lines( ls_before-t_element ) - 1 act = lines( form( )-t_element ) ).
    mo_test->event( `UNDO_KEY` ).
    cl_abap_unit_assert=>assert_equals( exp = ls_before act = form( ) ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MT_LIST/3/SELECTED` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MV_CAN_UNDO` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MV_CAN_REDO` ) ).
    " nothing left to take back
    mo_test->event( `UNDO` ).
    cl_abap_unit_assert=>assert_equals( exp = ls_before act = form( ) ).

    " and forward again
    mo_test->event( `REDO` ).
    mo_test->event( `REDO_KEY` ).
    cl_abap_unit_assert=>assert_equals( exp = ls_after act = form( ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MV_CAN_REDO` ) ).

    " a new step ends what could be done again
    mo_test->event( `UNDO` ).
    mo_test->event( `ADD_LINE` ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MV_CAN_REDO` ) ).
    " the other layout is a step too, and comes back with its pane
    mo_test->set_model( path = `/MS_HEAD/ABSOLUTE`
                        val  = abap_true ).
    mo_test->event( `LAYOUT` ).
    cl_abap_unit_assert=>assert_true( form( )-absolute ).
    mo_test->event( `UNDO` ).
    cl_abap_unit_assert=>assert_false( form( )-absolute ).
    cl_abap_unit_assert=>assert_true( xsdbool( mo_test->view_xml( ) CS `<core:HTML` ) ).
  ENDMETHOD.

  METHOD undo_of_what_was_typed.
    DATA ls_before TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    ls_before = form( ).
    " typed and applied: one step
    mo_test->set_model( path = `/MS_EDIT/NAME`
                        val  = `Renamed` ).
    mo_test->event( `APPLY` ).
    cl_abap_unit_assert=>assert_equals( exp = `Renamed` act = element( 1 )-name ).
    mo_test->event( `UNDO` ).
    cl_abap_unit_assert=>assert_equals( exp = ls_before act = form( ) ).
    cl_abap_unit_assert=>assert_equals( exp = ls_before-t_element[ 1 ]-name act = mo_test->model( `/MS_EDIT/NAME` ) ).

    " typed and not applied yet when the button is pressed: that is the
    " step it takes back
    mo_test->set_model( path = `/MS_HEAD/TITLE`
                        val  = `Another title` ).
    mo_test->event( `UNDO` ).
    cl_abap_unit_assert=>assert_equals( exp = ls_before act = form( ) ).
    mo_test->event( `REDO` ).
    cl_abap_unit_assert=>assert_equals( exp = `Another title` act = form( )-title ).
  ENDMETHOD.

  METHOD undo_starts_with_a_form.
    " a sample is another form: its history starts with it
    mo_test->event( `ADD_TEXT` ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MV_CAN_UNDO` ) ).
    mo_test->event( val   = `SAMPLE`
                    t_arg = VALUE string_table( ( /z2ui5/cl_pdf_samples=>cs_id-delivery ) ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MV_CAN_UNDO` ) ).
    " New is a step of it: a click on the wrong button loses nothing
    mo_test->event( `NEW` ).
    cl_abap_unit_assert=>assert_initial( form( )-t_element ).
    mo_test->event( `UNDO` ).
    cl_abap_unit_assert=>assert_equals( exp = /z2ui5/cl_pdf_samples=>form( /z2ui5/cl_pdf_samples=>cs_id-delivery )-t_element
                                        act = form( )-t_element ).
  ENDMETHOD.

  METHOD pane_of_element_or_form.
    DATA lv_view TYPE string.
    " the properties of the element first, those of the form on the switch -
    " both are in the view
    lv_view = mo_test->view_xml( ).
    cl_abap_unit_assert=>assert_equals( exp = `ELEMENT` act = mo_test->model( `/MV_PANE` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_PANE/ELEMENT` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MS_PANE/FORM` ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( lv_view CS `Position and size` ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( lv_view CS `Header and footer` ) ).

    mo_test->set_model( path = `/MV_PANE`
                        val  = `FORM` ).
    mo_test->event( `PANE` ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MS_PANE/ELEMENT` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_PANE/FORM` ) ).

    " an element that is selected or added shows its properties
    mo_test->event( val   = `SELECT`
                    t_arg = VALUE string_table( ( `1` ) ) ).
    cl_abap_unit_assert=>assert_equals( exp = `ELEMENT` act = mo_test->model( `/MV_PANE` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_PANE/ELEMENT` ) ).
    mo_test->set_model( path = `/MV_PANE`
                        val  = `FORM` ).
    mo_test->event( `PANE` ).
    mo_test->event( `ADD_LINE` ).
    cl_abap_unit_assert=>assert_equals( exp = `ELEMENT` act = mo_test->model( `/MV_PANE` ) ).
    " a line has a look and a place, no conditions of a text
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/LOOK` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/COLOR` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/MORE` ) ).
    mo_test->event( `ADD_PAGE_BREAK` ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MS_SHOW/LOOK` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MS_SHOW/PLACE` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MS_SHOW/MORE` ) ).
  ENDMETHOD.

  METHOD colour_is_picked.
    DATA lv_text TYPE i.
    lv_text = first_of( zabaputil_cl_util_pdf_form=>cs_type-text ).
    mo_test->event( val   = `SELECT`
                    t_arg = VALUE string_table( ( |{ lv_text - 1 }| ) ) ).
    " the palette opens next to the field
    mo_test->event( val   = `COLOR_PICK`
                    t_arg = VALUE string_table( ( `COLOR` ) ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( mo_test->popover_xml( ) CS `<ColorPalette` ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( mo_test->view_xml( ) CS `id="color_color"` ) ).

    " a colour as the palette says it, as the picker says it, and none
    mo_test->event( val   = `COLOR_SET`
                    t_arg = VALUE string_table( ( `COLOR` ) ( `#c00000` ) ) ).
    cl_abap_unit_assert=>assert_equals( exp = `C00000` act = element( lv_text )-color ).
    cl_abap_unit_assert=>assert_equals( exp = `C00000` act = mo_test->model( `/MS_EDIT/COLOR` ) ).
    mo_test->event( val   = `COLOR_SET`
                    t_arg = VALUE string_table( ( `COLOR` ) ( `rgb(0, 112, 242)` ) ) ).
    cl_abap_unit_assert=>assert_equals( exp = `0070F2` act = element( lv_text )-color ).
    mo_test->event( val   = `COLOR_SET`
                    t_arg = VALUE string_table( ( `COLOR` ) ( `#abc` ) ) ).
    cl_abap_unit_assert=>assert_equals( exp = `AABBCC` act = element( lv_text )-color ).
    " what is no colour changes nothing
    mo_test->event( val   = `COLOR_SET`
                    t_arg = VALUE string_table( ( `COLOR` ) ( `gold` ) ) ).
    cl_abap_unit_assert=>assert_equals( exp = `AABBCC` act = element( lv_text )-color ).
    mo_test->event( val   = `COLOR_SET`
                    t_arg = VALUE string_table( ( `COLOR` ) ) ).
    cl_abap_unit_assert=>assert_initial( element( lv_text )-color ).
    " the picked colour prints
    cl_abap_unit_assert=>assert_initial( mo_test->messages( ) ).
  ENDMETHOD.

  METHOD keys_are_bound.
    DATA lo_fresh TYPE REF TO /z2ui5/cl_ui5_test.
    DATA lv_response TYPE string.
    " on the class the keys are the code editor's
    lo_fresh = /z2ui5/cl_ui5_test=>start( NEW /z2ui5/cl_pdf_editor( ) ).
    cl_abap_unit_assert=>assert_false( xsdbool( lo_fresh->response( ) CS `KEYBOARD_SHORTCUT` ) ).
    " with the elements on screen they are the form's
    lo_fresh->set_model( path = `/MV_TAB`
                         val  = `ELEMENTS` ).
    lo_fresh->event( `TAB` ).
    lv_response = lo_fresh->response( ).
    cl_abap_unit_assert=>assert_true( xsdbool( lv_response CS `KEYBOARD_SHORTCUT` ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( lv_response CS `UNDO_KEY` ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( lv_response CS `DUPLICATE_KEY` ) ).
    " once, not with every roundtrip
    lo_fresh->event( `ADD_TEXT` ).
    cl_abap_unit_assert=>assert_false( xsdbool( lo_fresh->response( ) CS `KEYBOARD_SHORTCUT` ) ).
    " a dialog has a text of its own: the keys are free while it is open
    lo_fresh->event( `PASTE` ).
    lv_response = lo_fresh->response( ).
    cl_abap_unit_assert=>assert_true( xsdbool( lv_response CS `KEYBOARD_SHORTCUT` ) ).
    cl_abap_unit_assert=>assert_false( xsdbool( lv_response CS `UNDO_KEY` ) ).
    lo_fresh->event( `POPUP_CLOSED` ).
    cl_abap_unit_assert=>assert_true( xsdbool( lo_fresh->response( ) CS `UNDO_KEY` ) ).
  ENDMETHOD.

  METHOD samples_with_a_printout.
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    DATA lv_first TYPE string.
    " the dialog lists every sample and prints the selected one
    mo_test->event( `SAMPLES` ).
    lo_app = CAST /z2ui5/cl_pdf_editor( mo_test->app( ) ).
    cl_abap_unit_assert=>assert_equals( exp = lines( /z2ui5/cl_pdf_samples=>list( ) ) act = lines( lo_app->mt_gallery ) ).
    cl_abap_unit_assert=>assert_equals( exp = 18 act = lines( lo_app->mt_gallery ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( mo_test->popup_xml( ) CS `SAMPLE_OPEN` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MT_GALLERY/0/SELECTED` ) ).
    lv_first = mo_test->model( `/MV_GALLERY` ).
    cl_abap_unit_assert=>assert_true( xsdbool( lv_first CS `src="data:application/pdf;base64,JVBERi0x` ) ).

    " another one: another printout, and nothing of the form on screen changes
    mo_test->event( val   = `SAMPLE_PICK`
                    t_arg = VALUE string_table( ( `1` ) ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MT_GALLERY/0/SELECTED` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MT_GALLERY/1/SELECTED` ) ).
    cl_abap_unit_assert=>assert_differs( exp = lv_first act = mo_test->model( `/MV_GALLERY` ) ).
    cl_abap_unit_assert=>assert_equals( exp = /z2ui5/cl_pdf_samples=>form( /z2ui5/cl_pdf_samples=>cs_id-delivery )-t_element
                                        act = form( )-t_element ).

    " Open takes it
    lo_app = CAST /z2ui5/cl_pdf_editor( mo_test->app( ) ).
    lv_first = lo_app->mt_gallery[ 2 ]-id.
    mo_test->event( `SAMPLE_OPEN` ).
    cl_abap_unit_assert=>assert_equals( exp = /z2ui5/cl_pdf_samples=>form( lv_first )-t_element
                                        act = form( )-t_element ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MV_CAN_UNDO` ) ).
  ENDMETHOD.

  METHOD field_out_of_the_menu.
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    DATA lv_text TYPE i.
    DATA lv_before TYPE string.
    DATA lv_path TYPE string.
    lv_text = first_of( zabaputil_cl_util_pdf_form=>cs_type-text ).
    mo_test->event( val   = `SELECT`
                    t_arg = VALUE string_table( ( |{ lv_text - 1 }| ) ) ).
    " a text is offered the values of the class
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/INSERT` ) ).
    lo_app = CAST /z2ui5/cl_pdf_editor( mo_test->app( ) ).
    cl_abap_unit_assert=>assert_not_initial( lo_app->mt_insert ).
    lv_path = lo_app->mt_insert[ 2 ]-path.
    cl_abap_unit_assert=>assert_equals( exp = zabaputil_cl_util_pdf_form=>cs_field_kind-value
                                        act = lo_app->mt_insert[ 2 ]-kind ).
    lv_before = element( lv_text )-text.
    mo_test->event( val   = `FIELD_INSERT`
                    t_arg = VALUE string_table( ( `1` ) ) ).
    cl_abap_unit_assert=>assert_equals( exp = |{ lv_before }\{{ lv_path }\}| act = element( lv_text )-text ).
    cl_abap_unit_assert=>assert_true( xsdbool( mo_test->view_xml( ) CS `FIELD_INSERT` ) ).
    " a box has no text to put a field into
    mo_test->event( `ADD_RECT` ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MS_SHOW/INSERT` ) ).
  ENDMETHOD.

  METHOD bold_and_italic.
    DATA lv_index TYPE i.
    mo_test->event( `ADD_TEXT` ).
    lv_index = lines( form( )-t_element ).
    DO lv_index TIMES.
      IF element( sy-index )-text = `Text` AND element( sy-index )-name IS INITIAL.
        lv_index = sy-index.
        EXIT.
      ENDIF.
    ENDDO.
    cl_abap_unit_assert=>assert_equals( exp = `Helvetica` act = mo_test->model( `/MS_EDIT/FAMILY` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MS_EDIT/BOLD` ) ).

    mo_test->set_model( path = `/MS_EDIT/BOLD`
                        val  = abap_true ).
    mo_test->event( `APPLY` ).
    cl_abap_unit_assert=>assert_equals( exp = `Helvetica-Bold` act = element( lv_index )-font ).
    mo_test->set_model( path = `/MS_EDIT/ITALIC`
                        val  = abap_true ).
    mo_test->event( `APPLY` ).
    cl_abap_unit_assert=>assert_equals( exp = `Helvetica-BoldOblique` act = element( lv_index )-font ).
    " Times has names of its own
    mo_test->set_model( path = `/MS_EDIT/FAMILY`
                        val  = `Times` ).
    mo_test->event( `APPLY` ).
    cl_abap_unit_assert=>assert_equals( exp = `Times-BoldItalic` act = element( lv_index )-font ).
    mo_test->set_model( path = `/MS_EDIT/BOLD`
                        val  = abap_false ).
    mo_test->event( `APPLY` ).
    cl_abap_unit_assert=>assert_equals( exp = `Times-Italic` act = element( lv_index )-font ).
    mo_test->set_model( path = `/MS_EDIT/ITALIC`
                        val  = abap_false ).
    mo_test->event( `APPLY` ).
    cl_abap_unit_assert=>assert_equals( exp = `Times-Roman` act = element( lv_index )-font ).
    cl_abap_unit_assert=>assert_equals( exp = `Times` act = mo_test->model( `/MS_EDIT/FAMILY` ) ).
    mo_test->set_model( path = `/MS_EDIT/FAMILY`
                        val  = `Courier` ).
    mo_test->event( `APPLY` ).
    cl_abap_unit_assert=>assert_equals( exp = `Courier` act = element( lv_index )-font ).
    " and it prints
    cl_abap_unit_assert=>assert_initial( mo_test->messages( ) ).
  ENDMETHOD.

  METHOD block_moves_its_rows_in.
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    DATA lv_block TYPE i.
    DATA lv_text TYPE i.
    " a block, and a text printed once per row of it
    mo_test->event( `ADD_REPEAT` ).
    lv_block = first_of( zabaputil_cl_util_pdf_form=>cs_type-repeat ).
    mo_test->event( `ADD_TEXT` ).
    lv_text = lv_block + 1.
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( |/MT_LIST/{ lv_text - 1 }/INDENT| ) ).
    mo_test->set_model( path = `/MS_EDIT/BLOCK`
                        val  = element( lv_block )-name ).
    mo_test->event( `APPLY` ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( |/MT_LIST/{ lv_text - 1 }/INDENT| ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( |/MT_LIST/{ lv_block - 1 }/INDENT| ) ).
    " and it is offered what a row of the block's table has
    lo_app = CAST /z2ui5/cl_pdf_editor( mo_test->app( ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( line_exists(
        lo_app->mt_insert[ kind = zabaputil_cl_util_pdf_form=>cs_field_kind-column ] ) ) ).
  ENDMETHOD.

  METHOD several_rows_at_once.
    DATA ls_before TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    ls_before = form( ).
    " the list with a box on every row
    cl_abap_unit_assert=>assert_true( xsdbool( mo_test->view_xml( ) CS `SingleSelectMaster` ) ).
    mo_test->set_model( path = `/MV_MULTI`
                        val  = abap_true ).
    mo_test->event( `MULTI` ).
    cl_abap_unit_assert=>assert_true( xsdbool( mo_test->view_xml( ) CS `MultiSelect` ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( mo_test->view_xml( ) CS `MULTI_DELETE` ) ).

    " two ticked rows are duplicated: each copy behind its element
    mo_test->set_model( path = `/MT_LIST/0/MARK`
                        val  = abap_true ).
    mo_test->set_model( path = `/MT_LIST/2/MARK`
                        val  = abap_true ).
    " a click on a row shows its properties and keeps the ticks
    mo_test->event( val   = `SELECT`
                    t_arg = VALUE string_table( ( `4` ) ) ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MT_LIST/2/MARK` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MT_LIST/1/MARK` ) ).
    mo_test->event( `MULTI_DUPLICATE` ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = lines( ls_before-t_element ) + 2 act = lines( ls_form-t_element ) ).
    cl_abap_unit_assert=>assert_equals( exp = |{ ls_before-t_element[ 1 ]-name } copy| act = ls_form-t_element[ 2 ]-name ).
    cl_abap_unit_assert=>assert_equals( exp = |{ ls_before-t_element[ 3 ]-name } copy| act = ls_form-t_element[ 5 ]-name ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MT_LIST/0/MARK` ) ).

    " and the two copies are deleted together
    mo_test->set_model( path = `/MT_LIST/1/MARK`
                        val  = abap_true ).
    mo_test->set_model( path = `/MT_LIST/4/MARK`
                        val  = abap_true ).
    mo_test->event( `MULTI_DELETE` ).
    cl_abap_unit_assert=>assert_equals( exp = ls_before-t_element act = form( )-t_element ).
    " one step back gives both of them back
    mo_test->event( `UNDO` ).
    cl_abap_unit_assert=>assert_equals( exp = ls_form-t_element act = form( )-t_element ).
  ENDMETHOD.

  METHOD copy_into_another_form.
    DATA ls_copied TYPE zabaputil_cl_util_pdf_form=>ty_s_element.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MV_CAN_PASTE` ) ).
    mo_test->event( val   = `SELECT`
                    t_arg = VALUE string_table( ( `1` ) ) ).
    ls_copied = element( 2 ).
    mo_test->event( `COPY` ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MV_CAN_PASTE` ) ).
    " a copy is no step of the history
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MV_CAN_UNDO` ) ).

    " a new form, and the element is still there to paste
    mo_test->event( `NEW` ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MV_CAN_PASTE` ) ).
    mo_test->event( `PASTE_ELEMENTS` ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = 1 act = lines( ls_form-t_element ) ).
    cl_abap_unit_assert=>assert_equals( exp = ls_copied act = ls_form-t_element[ 1 ] ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MT_LIST/0/SELECTED` ) ).
    " and once more, behind it
    mo_test->event( `PASTE_ELEMENTS` ).
    cl_abap_unit_assert=>assert_equals( exp = 2 act = lines( form( )-t_element ) ).
  ENDMETHOD.

  METHOD placeholder_is_declared.
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    DATA lv_text TYPE i.
    lv_text = first_of( zabaputil_cl_util_pdf_form=>cs_type-text ).
    mo_test->event( val   = `SELECT`
                    t_arg = VALUE string_table( ( |{ lv_text - 1 }| ) ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MS_SHOW/DECLARE` ) ).
    " two placeholders the class does not have, one of them with a format
    mo_test->set_model( path = `/MS_EDIT/TEXT`
                        val  = `Route {ROUTE}, {FREIGHT:amount:WAERS} and {ROUTE}` ).
    mo_test->event( `APPLY` ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/UNKNOWN` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/DECLARE` ) ).

    mo_test->event( `DECLARE` ).
    lo_app = CAST /z2ui5/cl_pdf_editor( mo_test->app( ) ).
    cl_abap_unit_assert=>assert_equals( exp = 1 act = count( val = lo_app->mv_definition sub = `    DATA route TYPE string.` ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( lo_app->mv_definition CS `    DATA freight TYPE string.` ) ).
    " still the definition of a class, with the attributes in its public section
    cl_abap_unit_assert=>assert_initial( zabaputil_cl_util_pdf_source=>check( lo_app->mv_definition ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( field_index( path = `ROUTE`
                                                            kind = zabaputil_cl_util_pdf_form=>cs_field_kind-value ) > 0 ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MS_SHOW/DECLARE` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `None` act = mo_test->model( |/MT_LIST/{ lv_text - 1 }/STATE| ) ).
  ENDMETHOD.

  METHOD canvas_click_selects.
    DATA lv_name TYPE string.
    " a drawn form: the canvas says which row was clicked, counted from 0
    mo_test->event( val   = `SAMPLE`
                    t_arg = VALUE string_table( ( /z2ui5/cl_pdf_samples=>cs_id-delivery_canvas ) ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( mo_test->view_xml( ) CS `CANVAS_SELECT` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MT_LIST/0/SELECTED` ) ).
    lv_name = element( 4 )-name.
    mo_test->event( val   = `CANVAS_SELECT`
                    t_arg = VALUE string_table( ( `3` ) ) ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MT_LIST/3/SELECTED` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MT_LIST/0/SELECTED` ) ).
    cl_abap_unit_assert=>assert_equals( exp = lv_name act = mo_test->model( `/MS_EDIT/NAME` ) ).
    " and the canvas is told which row the list has selected
    cl_abap_unit_assert=>assert_equals( exp = `3` act = mo_test->model( `/MV_CANVAS_ROW` ) ).
    mo_test->event( val   = `SELECT`
                    t_arg = VALUE string_table( ( `5` ) ) ).
    cl_abap_unit_assert=>assert_equals( exp = `5` act = mo_test->model( `/MV_CANVAS_ROW` ) ).
    mo_test->event( val   = `CANVAS_SELECT`
                    t_arg = VALUE string_table( ( `3` ) ) ).
    " a selection is no step, and no draft
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MV_CAN_UNDO` ) ).
    cl_abap_unit_assert=>assert_false( xsdbool( mo_test->response( ) CS `STORE_DATA` ) ).

    " what was dragged comes with the click: the rows first, then the selection
    mo_test->set_model( path = `/MT_DESIGN/1/Y`
                        val  = `123.00` ).
    mo_test->event( val   = `CANVAS_SELECT`
                    t_arg = VALUE string_table( ( `1` ) ) ).
    cl_abap_unit_assert=>assert_equals( exp = 123 act = element( 2 )-y ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MT_LIST/1/SELECTED` ) ).
    " a row that is not there selects nothing else
    mo_test->event( val   = `CANVAS_SELECT`
                    t_arg = VALUE string_table( ( `99` ) ) ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MT_LIST/1/SELECTED` ) ).
  ENDMETHOD.

  METHOD hidden_for_a_while.
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    DATA lv_text TYPE i.
    DATA lv_before TYPE string.
    DATA lv_hidden TYPE string.
    lv_text = first_of( zabaputil_cl_util_pdf_form=>cs_type-text ).
    lv_before = mo_test->model( `/MV_PREVIEW` ).
    cl_abap_unit_assert=>assert_equals( exp = `sap-icon://show` act = mo_test->model( |/MT_LIST/{ lv_text - 1 }/EYE| ) ).

    " the eye of a row: the element stays, and the printout is another one
    mo_test->event( val   = `HIDE`
                    t_arg = VALUE string_table( ( |{ lv_text - 1 }| ) ) ).
    cl_abap_unit_assert=>assert_true( element( lv_text )-hidden ).
    cl_abap_unit_assert=>assert_equals( exp = `sap-icon://hide` act = mo_test->model( |/MT_LIST/{ lv_text - 1 }/EYE| ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( mo_test->model( |/MT_LIST/{ lv_text - 1 }/INFO| ) CS `(hidden)` ) ).
    lv_hidden = mo_test->model( `/MV_PREVIEW` ).
    cl_abap_unit_assert=>assert_differs( exp = lv_before act = lv_hidden ).
    " the form says so, and so does the class that is exported
    lo_app = CAST /z2ui5/cl_pdf_editor( mo_test->app( ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( lo_app->code( ) CS `<HIDDEN>` ) ).

    " once more, and it is printed again; both are steps of the history
    mo_test->event( val   = `HIDE`
                    t_arg = VALUE string_table( ( |{ lv_text - 1 }| ) ) ).
    cl_abap_unit_assert=>assert_false( element( lv_text )-hidden ).
    cl_abap_unit_assert=>assert_equals( exp = lv_before act = mo_test->model( `/MV_PREVIEW` ) ).
    mo_test->event( `UNDO` ).
    cl_abap_unit_assert=>assert_true( element( lv_text )-hidden ).
  ENDMETHOD.

  METHOD hidden_on_the_canvas.
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    DATA ls_before TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    mo_test->event( val   = `SAMPLE`
                    t_arg = VALUE string_table( ( /z2ui5/cl_pdf_samples=>cs_id-delivery_canvas ) ) ).
    ls_before = form( ).
    lo_app = CAST /z2ui5/cl_pdf_editor( mo_test->app( ) ).
    cl_abap_unit_assert=>assert_equals( exp = lines( ls_before-t_element ) act = lines( lo_app->mt_design ) ).

    " the canvas is not given what is hidden - the second and the last element
    mo_test->event( val   = `HIDE`
                    t_arg = VALUE string_table( ( `1` ) ) ).
    mo_test->event( val   = `HIDE`
                    t_arg = VALUE string_table( ( |{ lines( ls_before-t_element ) - 1 }| ) ) ).
    lo_app = CAST /z2ui5/cl_pdf_editor( mo_test->app( ) ).
    cl_abap_unit_assert=>assert_equals( exp = lines( ls_before-t_element ) - 2 act = lines( lo_app->mt_design ) ).
    cl_abap_unit_assert=>assert_equals( exp = `3` act = lo_app->mt_design[ 2 ]-id ).

    " a drag on the canvas: every element is still there, at its place
    mo_test->set_model( path = `/MT_DESIGN/1/Y`
                        val  = `123.00` ).
    mo_test->event( `DESIGN` ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = lines( ls_before-t_element ) act = lines( ls_form-t_element ) ).
    cl_abap_unit_assert=>assert_equals( exp = 123 act = ls_form-t_element[ 3 ]-y ).
    cl_abap_unit_assert=>assert_true( ls_form-t_element[ 2 ]-hidden ).
    cl_abap_unit_assert=>assert_equals( exp = ls_before-t_element[ 2 ]-name act = ls_form-t_element[ 2 ]-name ).
    cl_abap_unit_assert=>assert_true( ls_form-t_element[ lines( ls_form-t_element ) ]-hidden ).
    cl_abap_unit_assert=>assert_equals( exp = ls_before-t_element[ 1 ] act = ls_form-t_element[ 1 ] ).

    " a hidden element that is selected is no row of the canvas
    mo_test->event( val   = `SELECT`
                    t_arg = VALUE string_table( ( `1` ) ) ).
    cl_abap_unit_assert=>assert_equals( exp = `-1` act = mo_test->model( `/MV_CANVAS_ROW` ) ).
    mo_test->event( val   = `SELECT`
                    t_arg = VALUE string_table( ( `2` ) ) ).
    cl_abap_unit_assert=>assert_equals( exp = `1` act = mo_test->model( `/MV_CANVAS_ROW` ) ).

    " a click on the second element of the canvas is the third of the form
    mo_test->event( val   = `CANVAS_SELECT`
                    t_arg = VALUE string_table( ( `1` ) ) ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MT_LIST/2/SELECTED` ) ).

    " an element removed on the canvas is gone, a hidden one is not
    lo_app = CAST /z2ui5/cl_pdf_editor( mo_test->app( ) ).
    mo_test->set_model( path = `/MT_DESIGN`
                        val  = VALUE /z2ui5/cl_pdf_editor=>ty_t_design( ( lo_app->mt_design[ 1 ] ) ) ).
    mo_test->event( `DESIGN` ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = 3 act = lines( ls_form-t_element ) ).
    cl_abap_unit_assert=>assert_false( ls_form-t_element[ 1 ]-hidden ).
    cl_abap_unit_assert=>assert_true( ls_form-t_element[ 2 ]-hidden ).
    cl_abap_unit_assert=>assert_true( ls_form-t_element[ 3 ]-hidden ).
  ENDMETHOD.

  METHOD printed_when_it_changed.
    DATA lv_before TYPE string.
    lv_before = mo_test->model( `/MV_PREVIEW` ).
    " a form that does not print says so when it is printed - and a
    " selection prints nothing anew: it says nothing
    mo_test->set_model( path = `/MS_EDIT/COLOR`
                        val  = `no colour` ).
    mo_test->event( `APPLY` ).
    cl_abap_unit_assert=>assert_not_initial( mo_test->messages( ) ).
    mo_test->event( val   = `SELECT`
                    t_arg = VALUE string_table( ( `3` ) ) ).
    cl_abap_unit_assert=>assert_initial( mo_test->messages( ) ).
    cl_abap_unit_assert=>assert_equals( exp = lv_before act = mo_test->model( `/MV_PREVIEW` ) ).
    mo_test->event( `UNDO` ).
    mo_test->event( val   = `SELECT`
                    t_arg = VALUE string_table( ( `3` ) ) ).

    " what was typed and comes with a tab is in the form, and so in the
    " printout and in the list
    mo_test->set_model( path = `/MS_EDIT/NAME`
                        val  = `Typed, then the tab` ).
    mo_test->set_model( path = `/MS_HEAD/TITLE`
                        val  = `Another title` ).
    mo_test->set_model( path = `/MV_PANE`
                        val  = `FORM` ).
    mo_test->event( `PANE` ).
    cl_abap_unit_assert=>assert_differs( exp = lv_before act = mo_test->model( `/MV_PREVIEW` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `Typed, then the tab` act = mo_test->model( `/MT_LIST/3/TITLE` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MV_CAN_UNDO` ) ).

    " the header and the footer are a row above the list
    cl_abap_unit_assert=>assert_true( xsdbool( mo_test->model( `/MV_HEAD_INFO` ) CS `Page {page} of {pages}` ) ).
    mo_test->set_model( path = `/MV_PANE`
                        val  = `ELEMENT` ).
    mo_test->event( `PANE` ).
    mo_test->event( `PANE_FORM` ).
    cl_abap_unit_assert=>assert_equals( exp = `FORM` act = mo_test->model( `/MV_PANE` ) ).
  ENDMETHOD.

  METHOD sample_values_of_the_user.
    DATA lv_before TYPE string.
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    lv_before = mo_test->model( `/MV_PREVIEW` ).
    mo_test->event( `SAMPLE_EDIT` ).
    cl_abap_unit_assert=>assert_true( xsdbool( mo_test->popup_xml( ) CS `SAMPLE_APPLY` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `VBELN` act = mo_test->model( `/MT_SAMPLE/0/PATH` ) ).

    " a value of the user's is what the printout and the canvas show
    mo_test->set_model( path = `/MT_SAMPLE/0/VALUE`
                        val  = `A very long delivery number` ).
    mo_test->event( `SAMPLE_APPLY` ).
    cl_abap_unit_assert=>assert_differs( exp = lv_before act = mo_test->model( `/MV_PREVIEW` ) ).
    lo_app = CAST /z2ui5/cl_pdf_editor( mo_test->app( ) ).
    cl_abap_unit_assert=>assert_equals( exp = `A very long delivery number` act = lo_app->mt_value[ 1 ]-value ).
    " it is no part of the form: no step of the history
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MV_CAN_UNDO` ) ).
    " and it stays over other events
    mo_test->event( `ADD_LINE` ).
    lo_app = CAST /z2ui5/cl_pdf_editor( mo_test->app( ) ).
    cl_abap_unit_assert=>assert_equals( exp = `A very long delivery number` act = lo_app->mt_value[ 1 ]-value ).
    mo_test->event( `UNDO` ).

    mo_test->event( `SAMPLE_EDIT` ).
    mo_test->event( `SAMPLE_RESET` ).
    cl_abap_unit_assert=>assert_equals( exp = lv_before act = mo_test->model( `/MV_PREVIEW` ) ).
  ENDMETHOD.

  METHOD field_as_an_amount.
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    DATA lv_text TYPE i.
    DATA lv_path TYPE string.
    lv_text = first_of( zabaputil_cl_util_pdf_form=>cs_type-text ).
    mo_test->event( val   = `SELECT`
                    t_arg = VALUE string_table( ( |{ lv_text - 1 }| ) ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MS_SHOW/REF` ) ).
    " an amount asks for the field of its currency
    mo_test->set_model( path = `/MV_FIELD_FORMAT`
                        val  = `amount` ).
    mo_test->event( `APPLY` ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/REF` ) ).
    lo_app = CAST /z2ui5/cl_pdf_editor( mo_test->app( ) ).
    lv_path = lo_app->mt_insert[ 1 ]-path.

    mo_test->set_model( path = `/MV_FIELD_REF`
                        val  = `WAERS` ).
    mo_test->event( val   = `FIELD_INSERT`
                    t_arg = VALUE string_table( ( `0` ) ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( element( lv_text )-text CS |\{{ lv_path }:amount:WAERS\}| ) ).
    " without one it is a number
    mo_test->set_model( path = `/MV_FIELD_REF`
                        val  = `` ).
    mo_test->event( val   = `FIELD_INSERT`
                    t_arg = VALUE string_table( ( `0` ) ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( element( lv_text )-text CS |\{{ lv_path }:number:2\}| ) ).
    " a date is a date
    mo_test->set_model( path = `/MV_FIELD_FORMAT`
                        val  = `date` ).
    mo_test->event( val   = `FIELD_INSERT`
                    t_arg = VALUE string_table( ( `0` ) ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( element( lv_text )-text CS |\{{ lv_path }:date\}| ) ).
  ENDMETHOD.

  METHOD choices_of_a_condition.
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    DATA lv_block TYPE i.
    " a condition names a value or a table of the class
    lo_app = CAST /z2ui5/cl_pdf_editor( mo_test->app( ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( line_exists( lo_app->mt_choice_cond[ path = `VBELN` ] ) ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( line_exists( lo_app->mt_choice_cond[ path = `T_ITEMS` ] ) ) ).
    cl_abap_unit_assert=>assert_false( xsdbool( line_exists( lo_app->mt_choice_cond[ path = `MATNR` ] ) ) ).
    cl_abap_unit_assert=>assert_initial( lo_app->mt_choice_block ).
    cl_abap_unit_assert=>assert_true( xsdbool( mo_test->view_xml( ) CS `<ComboBox` ) ).
    " and an element is in one of the blocks the form has
    mo_test->event( `ADD_REPEAT` ).
    lv_block = first_of( zabaputil_cl_util_pdf_form=>cs_type-repeat ).
    lo_app = CAST /z2ui5/cl_pdf_editor( mo_test->app( ) ).
    cl_abap_unit_assert=>assert_equals( exp = element( lv_block )-name act = lo_app->mt_choice_block[ 1 ]-path ).
  ENDMETHOD.

  METHOD dropped_onto_a_block.
    DATA lv_block TYPE i.
    DATA lv_name TYPE string.
    DATA lv_moved TYPE string.
    mo_test->event( `ADD_REPEAT` ).
    lv_block = first_of( zabaputil_cl_util_pdf_form=>cs_type-repeat ).
    lv_name = element( lv_block )-name.
    " a row dropped onto the block is one of its elements, right behind it
    lv_moved = element( lv_block + 3 )-text.
    mo_test->event( val   = `MOVE`
                    t_arg = VALUE string_table( ( |{ lv_block + 2 }| ) ( |{ lv_block - 1 }| ) ( `On` ) ) ).
    cl_abap_unit_assert=>assert_equals( exp = lv_name act = element( lv_block + 1 )-block ).
    cl_abap_unit_assert=>assert_equals( exp = lv_moved act = element( lv_block + 1 )-text ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( |/MT_LIST/{ lv_block }/INDENT| ) ).
    " onto anything else it lands behind it, and is in no block
    lv_moved = element( 1 )-name.
    mo_test->event( val   = `MOVE`
                    t_arg = VALUE string_table( ( `0` ) ( |{ lv_block + 2 }| ) ( `On` ) ) ).
    cl_abap_unit_assert=>assert_equals( exp = lv_moved act = element( lv_block + 3 )-name ).
    cl_abap_unit_assert=>assert_initial( element( lv_block + 3 )-block ).
    cl_abap_unit_assert=>assert_true( xsdbool( mo_test->view_xml( ) CS `OnOrBetween` ) ).
  ENDMETHOD.

  METHOD columns_in_the_pane.
    DATA lv_table TYPE i.
    DATA ls_before TYPE zabaputil_cl_util_pdf_form=>ty_s_element.
    DATA ls_after TYPE zabaputil_cl_util_pdf_form=>ty_s_element.
    lv_table = first_of( zabaputil_cl_util_pdf_form=>cs_type-table ).
    mo_test->event( val   = `SELECT`
                    t_arg = VALUE string_table( ( |{ lv_table - 1 }| ) ) ).
    ls_before = element( lv_table ).
    " a column is dragged to its place
    mo_test->event( val   = `COLUMN_MOVE`
                    t_arg = VALUE string_table( ( `0` ) ( `2` ) ( `After` ) ) ).
    ls_after = element( lv_table ).
    cl_abap_unit_assert=>assert_equals( exp = ls_before-t_column[ 2 ] act = ls_after-t_column[ 1 ] ).
    cl_abap_unit_assert=>assert_equals( exp = ls_before-t_column[ 1 ] act = ls_after-t_column[ 3 ] ).
    cl_abap_unit_assert=>assert_equals( exp = lines( ls_before-t_column ) act = lines( ls_after-t_column ) ).

    " its barcode is a dialog on that row of the columns
    mo_test->event( val   = `COLUMN_MORE`
                    t_arg = VALUE string_table( ( `1` ) ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( mo_test->popup_xml( ) CS `/MT_COLUMN/1/SYMBOLOGY` ) ).
    mo_test->set_model( path = `/MT_COLUMN/1/SYMBOLOGY`
                        val  = zabaputil_cl_util_pdf_barcode=>cs_type-qr ).
    mo_test->set_model( path = `/MT_COLUMN/1/HEIGHT`
                        val  = `12` ).
    mo_test->event( `COLUMN_OK` ).
    ls_after = element( lv_table ).
    cl_abap_unit_assert=>assert_equals( exp = zabaputil_cl_util_pdf_barcode=>cs_type-qr act = ls_after-t_column[ 2 ]-symbology ).
    cl_abap_unit_assert=>assert_equals( exp = 12 act = ls_after-t_column[ 2 ]-height ).
    cl_abap_unit_assert=>assert_initial( mo_test->messages( ) ).
  ENDMETHOD.

  METHOD check_lists_what_is_wrong.
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    DATA lv_text TYPE i.
    " the sample names only what its class has
    lo_app = CAST /z2ui5/cl_pdf_editor( mo_test->app( ) ).
    cl_abap_unit_assert=>assert_initial( lo_app->mt_problem ).
    cl_abap_unit_assert=>assert_equals( exp = `Check` act = mo_test->model( `/MV_PROBLEM_TEXT` ) ).

    " a placeholder the class does not have, and an element that is hidden
    lv_text = first_of( zabaputil_cl_util_pdf_form=>cs_type-text ).
    mo_test->event( val   = `SELECT`
                    t_arg = VALUE string_table( ( |{ lv_text - 1 }| ) ) ).
    mo_test->set_model( path = `/MS_EDIT/TEXT`
                        val  = `Route {ROUTE}` ).
    mo_test->event( `APPLY` ).
    mo_test->event( val   = `HIDE`
                    t_arg = VALUE string_table( ( `0` ) ) ).
    cl_abap_unit_assert=>assert_equals( exp = `Check (2)` act = mo_test->model( `/MV_PROBLEM_TEXT` ) ).
    lo_app = CAST /z2ui5/cl_pdf_editor( mo_test->app( ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( lo_app->mt_problem[ 1 ]-text CS `ROUTE` ) ).
    cl_abap_unit_assert=>assert_equals( exp = lv_text act = lo_app->mt_problem[ 1 ]-element ).

    " the list, and from a row of it to the element
    mo_test->event( `CHECK` ).
    cl_abap_unit_assert=>assert_true( xsdbool( mo_test->popup_xml( ) CS `CHECK_GO` ) ).
    mo_test->event( val   = `CHECK_GO`
                    t_arg = VALUE string_table( ( `1` ) ) ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MT_LIST/0/SELECTED` ) ).
    mo_test->event( val   = `CHECK_GO`
                    t_arg = VALUE string_table( ( `0` ) ) ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( |/MT_LIST/{ lv_text - 1 }/SELECTED| ) ).
  ENDMETHOD.

  METHOD class_as_a_file.
    DATA lv_response TYPE string.
    DATA lv_file TYPE string.
    " Export hands the class over as a file
    mo_test->event( `CODE` ).
    cl_abap_unit_assert=>assert_true( xsdbool( mo_test->popup_xml( ) CS `CODE_DOWNLOAD` ) ).
    mo_test->event( `CODE_DOWNLOAD` ).
    lv_response = mo_test->response( ).
    cl_abap_unit_assert=>assert_true( xsdbool( lv_response CS `DOWNLOAD_B64_FILE` ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( lv_response CS `zcl_delivery_note.clas.abap` ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( lv_response CS `data:text/plain;base64,` ) ).

    " and Import reads a file as it reads what is pasted
    mo_test->event( `PASTE` ).
    cl_abap_unit_assert=>assert_true( xsdbool( mo_test->popup_xml( ) CS `PASTE_FILE` ) ).
    lv_file = `data:text/plain;base64,` && zabaputil_cl_util_pdf_context=>conv_encode_x_base64(
                                               zabaputil_cl_util_pdf_context=>conv_get_xstring_by_string( a_class( ) ) ).
    mo_test->set_model( path = `/MV_UPLOAD`
                        val  = lv_file ).
    mo_test->event( `PASTE_FILE` ).
    cl_abap_unit_assert=>assert_equals( exp = `A5` act = form( )-format ).
    cl_abap_unit_assert=>assert_true( xsdbool( mo_test->model( `/MV_TITLE` ) CS `zcl_not_here` ) ).
  ENDMETHOD.

  METHOD rows_of_a_sample_table.
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    DATA lv_before TYPE string.
    DATA lv_row TYPE i.
    lv_before = mo_test->model( `/MV_PREVIEW` ).
    " the dialog lists the table of the class with the rows it has
    mo_test->event( `SAMPLE_EDIT` ).
    lo_app = CAST /z2ui5/cl_pdf_editor( mo_test->app( ) ).
    lv_row = line_index( lo_app->mt_sample[ path = `T_ITEMS` ] ).
    cl_abap_unit_assert=>assert_true( xsdbool( lv_row > 0 ) ).
    cl_abap_unit_assert=>assert_equals( exp = `3` act = lo_app->mt_sample[ lv_row ]-value ).

    " sixty rows are more than a page: the printout is a longer one
    mo_test->set_model( path = |/MT_SAMPLE/{ lv_row - 1 }/VALUE|
                        val  = `60` ).
    mo_test->event( `SAMPLE_APPLY` ).
    cl_abap_unit_assert=>assert_true( xsdbool( strlen( mo_test->model( `/MV_PREVIEW` ) ) > strlen( lv_before ) + 2000 ) ).
    cl_abap_unit_assert=>assert_initial( mo_test->messages( ) ).
    mo_test->event( `SAMPLE_EDIT` ).
    lo_app = CAST /z2ui5/cl_pdf_editor( mo_test->app( ) ).
    cl_abap_unit_assert=>assert_equals( exp = `60` act = lo_app->mt_sample[ lv_row ]-value ).
    " and none at all is a table without rows
    mo_test->set_model( path = |/MT_SAMPLE/{ lv_row - 1 }/VALUE|
                        val  = `0` ).
    mo_test->event( `SAMPLE_APPLY` ).
    cl_abap_unit_assert=>assert_true( xsdbool( strlen( mo_test->model( `/MV_PREVIEW` ) ) < strlen( lv_before ) ) ).
    mo_test->event( `SAMPLE_EDIT` ).
    mo_test->event( `SAMPLE_RESET` ).
    cl_abap_unit_assert=>assert_equals( exp = lv_before act = mo_test->model( `/MV_PREVIEW` ) ).
  ENDMETHOD.

  METHOD changed_form_is_asked_for.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    " a form with changes is not replaced without a word
    mo_test->event( `ADD_TEXT` ).
    ls_form = form( ).
    mo_test->event( `NEW` ).
    cl_abap_unit_assert=>assert_true( xsdbool( mo_test->popup_xml( ) CS `CONFIRM_OK` ) ).
    cl_abap_unit_assert=>assert_equals( exp = ls_form-t_element act = form( )-t_element ).
    mo_test->event( `CONFIRM_OK` ).
    cl_abap_unit_assert=>assert_initial( form( )-t_element ).

    " nor by a sample - and a form without changes is
    mo_test->event( `UNDO` ).
    mo_test->event( `SAMPLES` ).
    mo_test->event( val   = `SAMPLE_PICK`
                    t_arg = VALUE string_table( ( `2` ) ) ).
    mo_test->event( `SAMPLE_OPEN` ).
    cl_abap_unit_assert=>assert_true( xsdbool( mo_test->popup_xml( ) CS `CONFIRM_OK` ) ).
    cl_abap_unit_assert=>assert_equals( exp = ls_form-t_element act = form( )-t_element ).
    mo_test->event( `CONFIRM_OK` ).
    cl_abap_unit_assert=>assert_false( xsdbool( ls_form-t_element = form( )-t_element ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MV_CAN_UNDO` ) ).
    ls_form = form( ).
    mo_test->event( `NEW` ).
    cl_abap_unit_assert=>assert_initial( form( )-t_element ).
  ENDMETHOD.

  METHOD look_for_the_ticked.
    DATA lv_first TYPE i.
    DATA lv_other TYPE i.
    DATA lv_table TYPE i.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    FIELD-SYMBOLS <element> LIKE LINE OF ls_form-t_element.
    " two texts and the table
    ls_form = form( ).
    LOOP AT ls_form-t_element ASSIGNING <element> WHERE type = zabaputil_cl_util_pdf_form=>cs_type-text.
      IF lv_first = 0.
        lv_first = sy-tabix.
      ELSEIF lv_other = 0.
        lv_other = sy-tabix.
      ENDIF.
    ENDLOOP.
    lv_table = first_of( zabaputil_cl_util_pdf_form=>cs_type-table ).
    mo_test->event( val   = `SELECT`
                    t_arg = VALUE string_table( ( |{ lv_first - 1 }| ) ) ).
    mo_test->set_model( path = `/MS_EDIT/COLOR`
                        val  = `CC0000` ).
    mo_test->set_model( path = `/MS_EDIT/SIZE`
                        val  = 14 ).
    mo_test->set_model( path = `/MS_EDIT/ALIGN`
                        val  = `R` ).
    mo_test->set_model( path = `/MS_EDIT/BOLD`
                        val  = abap_true ).
    mo_test->event( `APPLY` ).

    " the look of the selected element for the ticked ones
    mo_test->set_model( path = `/MV_MULTI`
                        val  = abap_true ).
    mo_test->event( `MULTI` ).
    cl_abap_unit_assert=>assert_true( xsdbool( mo_test->view_xml( ) CS `MULTI_LOOK` ) ).
    mo_test->set_model( path = |/MT_LIST/{ lv_other - 1 }/MARK|
                        val  = abap_true ).
    mo_test->set_model( path = |/MT_LIST/{ lv_table - 1 }/MARK|
                        val  = abap_true ).
    mo_test->event( `MULTI_LOOK` ).
    cl_abap_unit_assert=>assert_equals( exp = `CC0000` act = element( lv_other )-color ).
    cl_abap_unit_assert=>assert_equals( exp = element( lv_first )-font act = element( lv_other )-font ).
    cl_abap_unit_assert=>assert_equals( exp = 14 act = element( lv_other )-size ).
    cl_abap_unit_assert=>assert_equals( exp = `R` act = element( lv_other )-align ).
    " a table takes the font and the colour, not the alignment of a text
    cl_abap_unit_assert=>assert_equals( exp = `CC0000` act = element( lv_table )-color ).
    cl_abap_unit_assert=>assert_equals( exp = 14 act = element( lv_table )-size ).
    cl_abap_unit_assert=>assert_differs( exp = `R` act = element( lv_table )-align ).
    " what it says stays its own
    cl_abap_unit_assert=>assert_equals( exp = ls_form-t_element[ lv_other ]-text act = element( lv_other )-text ).
    cl_abap_unit_assert=>assert_initial( mo_test->messages( ) ).
  ENDMETHOD.

  METHOD outside_the_page.
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    " a box is always at its place: beyond the right edge of an A4 page
    mo_test->event( `ADD_RECT` ).
    lo_app = CAST /z2ui5/cl_pdf_editor( mo_test->app( ) ).
    cl_abap_unit_assert=>assert_initial( lo_app->mt_problem ).
    mo_test->set_model( path = `/MS_EDIT/X`
                        val  = 180 ).
    mo_test->event( `APPLY` ).
    lo_app = CAST /z2ui5/cl_pdf_editor( mo_test->app( ) ).
    cl_abap_unit_assert=>assert_equals( exp = 1 act = lines( lo_app->mt_problem ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( lo_app->mt_problem[ 1 ]-text CS `outside the page` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `Check (1)` act = mo_test->model( `/MV_PROBLEM_TEXT` ) ).
    " on a page that is wide enough it is no finding
    mo_test->set_model( path = `/MS_HEAD/ORIENTATION`
                        val  = `L` ).
    mo_test->event( `APPLY` ).
    cl_abap_unit_assert=>assert_equals( exp = `Check` act = mo_test->model( `/MV_PROBLEM_TEXT` ) ).
  ENDMETHOD.

  METHOD help_and_used_colours.
    DATA lv_text TYPE i.
    " every group of the properties says what it is for
    cl_abap_unit_assert=>assert_true( xsdbool( mo_test->view_xml( ) CS `id="help_place"` ) ).
    mo_test->event( val   = `HELP`
                    t_arg = VALUE string_table( ( `PLACE` ) ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( mo_test->popover_xml( ) CS `millimetres` ) ).

    " the palette offers the colours the form has, once there are two
    lv_text = first_of( zabaputil_cl_util_pdf_form=>cs_type-text ).
    mo_test->event( val   = `SELECT`
                    t_arg = VALUE string_table( ( |{ lv_text - 1 }| ) ) ).
    mo_test->event( val   = `COLOR_SET`
                    t_arg = VALUE string_table( ( `COLOR` ) ( `#123456` ) ) ).
    mo_test->event( val   = `COLOR_PICK`
                    t_arg = VALUE string_table( ( `COLOR` ) ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( mo_test->popover_xml( ) CS `In this form` ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( mo_test->popover_xml( ) CS `#123456` ) ).
    " a new form has none to offer
    mo_test->event( `NEW` ).
    mo_test->event( `CONFIRM_OK` ).
    mo_test->event( `ADD_TEXT` ).
    mo_test->event( val   = `COLOR_PICK`
                    t_arg = VALUE string_table( ( `COLOR` ) ) ).
    cl_abap_unit_assert=>assert_false( xsdbool( mo_test->popover_xml( ) CS `In this form` ) ).
  ENDMETHOD.

  METHOD data_of_a_real_document.
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    DATA lv_before TYPE string.
    DATA lv_json TYPE string.
    DATA lv_row TYPE i.
    lv_before = mo_test->model( `/MV_PREVIEW` ).
    mo_test->event( `SAMPLE_EDIT` ).
    cl_abap_unit_assert=>assert_true( xsdbool( mo_test->popup_xml( ) CS `as JSON` ) ).

    " the data of a document: values, a structure, the rows of a table -
    " names in any case, a member the class does not have, an escaped quote
    lv_json = `{ "vbeln": "80004711", "NAME" : "Ada \"the first\" Lovelace",` && cl_abap_char_utilities=>newline &&
              `  "ADDRESS": { "CITY": "London", "unknown": [ 1, { "a": null } ] },` &&
              `  "T_ITEMS": [ { "POSNR": 10, "ARKTX": "Hexagon nut M8", "LFIMG": 12.5 },` &&
              `               { "POSNR": 20, "ARKTX": "Washer", "LFIMG": 100 } ], "extra": true }`.
    mo_test->set_model( path = `/MV_SAMPLE_JSON`
                        val  = lv_json ).
    mo_test->event( `SAMPLE_APPLY` ).
    cl_abap_unit_assert=>assert_initial( mo_test->messages( ) ).
    cl_abap_unit_assert=>assert_differs( exp = lv_before act = mo_test->model( `/MV_PREVIEW` ) ).

    " the values of the printout are the document's
    lo_app = CAST /z2ui5/cl_pdf_editor( mo_test->app( ) ).
    cl_abap_unit_assert=>assert_equals( exp = `80004711` act = lo_app->mt_value[ path = `VBELN` ]-value ).
    cl_abap_unit_assert=>assert_equals( exp = `Ada "the first" Lovelace` act = lo_app->mt_value[ path = `NAME` ]-value ).
    cl_abap_unit_assert=>assert_equals( exp = `London` act = lo_app->mt_value[ path = `ADDRESS-CITY` ]-value ).
    " and its table has the rows of the document
    mo_test->event( `SAMPLE_EDIT` ).
    lo_app = CAST /z2ui5/cl_pdf_editor( mo_test->app( ) ).
    lv_row = line_index( lo_app->mt_sample[ path = `T_ITEMS` ] ).
    cl_abap_unit_assert=>assert_equals( exp = `2` act = lo_app->mt_sample[ lv_row ]-value ).
    cl_abap_unit_assert=>assert_equals( exp = lv_json act = mo_test->model( `/MV_SAMPLE_JSON` ) ).

    " a value typed in the dialog goes on top of it
    mo_test->set_model( path = `/MT_SAMPLE/0/VALUE`
                        val  = `90000001` ).
    mo_test->event( `SAMPLE_APPLY` ).
    lo_app = CAST /z2ui5/cl_pdf_editor( mo_test->app( ) ).
    cl_abap_unit_assert=>assert_equals( exp = `90000001` act = lo_app->mt_value[ path = `VBELN` ]-value ).
    cl_abap_unit_assert=>assert_equals( exp = `London` act = lo_app->mt_value[ path = `ADDRESS-CITY` ]-value ).

    " what is no JSON stays in the dialog, and the printout as it is
    lv_before = mo_test->model( `/MV_PREVIEW` ).
    mo_test->event( `SAMPLE_EDIT` ).
    mo_test->set_model( path = `/MV_SAMPLE_JSON`
                        val  = `{ "VBELN": "1", "T_ITEMS": [ { "POSNR": 10 ` ).
    mo_test->event( `SAMPLE_APPLY` ).
    cl_abap_unit_assert=>assert_not_initial( mo_test->messages( ) ).
    cl_abap_unit_assert=>assert_equals( exp = lv_before act = mo_test->model( `/MV_PREVIEW` ) ).
    mo_test->set_model( path = `/MV_SAMPLE_JSON`
                        val  = `VBELN = 1` ).
    mo_test->event( `SAMPLE_APPLY` ).
    cl_abap_unit_assert=>assert_not_initial( mo_test->messages( ) ).

    " Reset takes all of it back
    mo_test->event( `SAMPLE_RESET` ).
    lo_app = CAST /z2ui5/cl_pdf_editor( mo_test->app( ) ).
    cl_abap_unit_assert=>assert_differs( exp = `90000001` act = lo_app->mt_value[ path = `VBELN` ]-value ).
    cl_abap_unit_assert=>assert_differs( exp = `London` act = lo_app->mt_value[ path = `ADDRESS-CITY` ]-value ).
  ENDMETHOD.

  METHOD delete_key_in_the_list.
    DATA ls_before TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA lv_view TYPE string.
    " the key is the list's: a control listens for it there, and only there
    lv_view = mo_test->view_xml( ).
    cl_abap_unit_assert=>assert_true( xsdbool( lv_view CS `KeyPress` ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( lv_view CS `within="elements"` ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( lv_view CS `id="elements"` ) ).

    " it deletes the selected element
    ls_before = form( ).
    mo_test->event( val   = `SELECT`
                    t_arg = VALUE string_table( ( `2` ) ) ).
    mo_test->event( `DELETE_KEY` ).
    cl_abap_unit_assert=>assert_equals( exp = lines( ls_before-t_element ) - 1 act = lines( form( )-t_element ) ).
    cl_abap_unit_assert=>assert_equals( exp = ls_before-t_element[ 4 ] act = element( 3 ) ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MT_LIST/2/SELECTED` ) ).
    mo_test->event( `UNDO` ).

    " and with several rows ticked, those
    mo_test->set_model( path = `/MV_MULTI`
                        val  = abap_true ).
    mo_test->event( `MULTI` ).
    mo_test->set_model( path = `/MT_LIST/0/MARK`
                        val  = abap_true ).
    mo_test->set_model( path = `/MT_LIST/1/MARK`
                        val  = abap_true ).
    mo_test->event( `DELETE_KEY` ).
    cl_abap_unit_assert=>assert_equals( exp = lines( ls_before-t_element ) - 2 act = lines( form( )-t_element ) ).
    cl_abap_unit_assert=>assert_equals( exp = ls_before-t_element[ 3 ] act = element( 1 ) ).
  ENDMETHOD.

  METHOD nothing_selected.
    " a form without an element says what to do, and has nothing to move
    mo_test->event( `NEW` ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/EMPTY` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MS_SHOW/ELEMENT` ) ).
    mo_test->event( `DUPLICATE_KEY` ).
    mo_test->event( `DELETE` ).
    cl_abap_unit_assert=>assert_initial( form( )-t_element ).
    mo_test->event( `ADD_TEXT` ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MS_SHOW/EMPTY` ) ).
  ENDMETHOD.

  METHOD column_barcode.
    DATA lt_arg     TYPE string_table.
    DATA lv_table   TYPE i.
    DATA lv_columns TYPE string.
    DATA ls_form    TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA ls_element TYPE zabaputil_cl_util_pdf_form=>ty_s_element.
    DATA ls_column  TYPE zabaputil_cl_util_pdf_form=>ty_s_column.

    INSERT `DELIVERY_CANVAS` INTO TABLE lt_arg.
    mo_test->event( val   = `SAMPLE`
                    t_arg = lt_arg ).
    lv_table = first_of( zabaputil_cl_util_pdf_form=>cs_type-table ).
    CLEAR lt_arg.
    INSERT |{ lv_table - 1 }| INTO TABLE lt_arg.
    mo_test->event( val   = `SELECT`
                    t_arg = lt_arg ).
    cl_abap_unit_assert=>assert_true( xsdbool( mo_test->view_xml( ) CS `{SYMBOLOGY}` ) ).

    " the first column becomes a QR code of 12 mm
    mo_test->set_model( path = `/MT_COLUMN/0/SYMBOLOGY`
                        val  = `QR` ).
    mo_test->set_model( path = `/MT_COLUMN/0/HEIGHT`
                        val  = `12` ).
    mo_test->event( `APPLY` ).
    ls_form = form( ).
    READ TABLE ls_form-t_element INDEX lv_table INTO ls_element.
    READ TABLE ls_element-t_column INDEX 1 INTO ls_column.
    cl_abap_unit_assert=>assert_equals( exp = `QR` act = ls_column-symbology ).
    cl_abap_unit_assert=>assert_equals( exp = `12.00` act = |{ ls_column-height }| ).

    " the canvas does not carry it: a row coming back keeps it
    lv_columns = mo_test->model( |/MT_DESIGN/{ lv_table - 1 }/COLUMNS| ).
    cl_abap_unit_assert=>assert_char_cp( exp = `*|*|*|*` act = lv_columns ).
    mo_test->set_model( path = |/MT_DESIGN/{ lv_table - 1 }/COLUMNS|
                        val  = lv_columns ).
    mo_test->event( `DESIGN` ).
    ls_form = form( ).
    READ TABLE ls_form-t_element INDEX lv_table INTO ls_element.
    READ TABLE ls_element-t_column INDEX 1 INTO ls_column.
    cl_abap_unit_assert=>assert_equals( exp = `QR` act = ls_column-symbology ).
    cl_abap_unit_assert=>assert_equals( exp = `12.00` act = |{ ls_column-height }| ).
  ENDMETHOD.

  METHOD starts_with_the_sample.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA lv_definition TYPE string.
    DATA lo_fresh TYPE REF TO /z2ui5/cl_ui5_test.
    DATA lv_view TYPE string.
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = 11 act = lines( ls_form-t_element ) ).
    " the form is the one the demo class returns, and the class is named
    cl_abap_unit_assert=>assert_equals( exp = `ZCL_DELIVERY_NOTE` act = ls_form-data_class ).
    cl_abap_unit_assert=>assert_equals( exp = `PDF Form Editor: zcl_delivery_note` act = mo_test->model( `/MV_TITLE` ) ).
    " the class of the form is on screen as source, in the first tab
    lv_definition = CAST /z2ui5/cl_pdf_editor( mo_test->app( ) )->mv_definition.
    cl_abap_unit_assert=>assert_equals( exp = 0
                                        act = find( val = lv_definition
                                                    sub = `CLASS zcl_delivery_note DEFINITION` ) ).
    lo_fresh = /z2ui5/cl_ui5_test=>start( NEW /z2ui5/cl_pdf_editor( ) ).
    cl_abap_unit_assert=>assert_equals( exp = `CLASS` act = lo_fresh->model( `/MV_TAB` ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( lo_fresh->view_xml( ) CS `<code:CodeEditor` ) ).
    cl_abap_unit_assert=>assert_false( xsdbool( lo_fresh->view_xml( ) CS `ADD_BARCODE` ) ).

    " three panes: the elements, the properties, the printout
    lv_view = mo_test->view_xml( ).
    cl_abap_unit_assert=>assert_true( xsdbool( lv_view CS `<l:Splitter` ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( lv_view CS `ADD_TABLE` ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( lv_view CS `<SegmentedButton` ) ).
    " the samples to start from - the menu Add has items of its own
    cl_abap_unit_assert=>assert_true( xsdbool( lv_view CS `'SAMPLES'` ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( lv_view CS `<core:HTML` ) ).


    " the first element is selected and its properties are on screen
    cl_abap_unit_assert=>assert_equals( exp = `Address window` act = mo_test->model( `/MS_EDIT/NAME` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `Information` act = mo_test->model( `/MT_LIST/0/HIGHLIGHT` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `None` act = mo_test->model( `/MT_LIST/1/HIGHLIGHT` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `Address window` act = mo_test->model( `/MT_LIST/0/TITLE` ) ).
  ENDMETHOD.

  METHOD preview_is_a_pdf.
    " an iframe with the file as a data URI: %PDF-1.4 in base64 starts with
    " JVBERi0x
    DATA lv_preview TYPE string.
    lv_preview = mo_test->model( `/MV_PREVIEW` ).
    cl_abap_unit_assert=>assert_true( xsdbool( lv_preview CS `<iframe ` ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( lv_preview CS `src="data:application/pdf;base64,JVBERi0x` ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( strlen( lv_preview ) > 1000 ) ).
  ENDMETHOD.

  METHOD select_shows_properties.
    " the position in the list counts from 0: the second element is the address
    mo_test->event( val   = `SELECT`
                    t_arg = VALUE string_table( ( `1` ) ) ).
    cl_abap_unit_assert=>assert_equals( exp = `Address` act = mo_test->model( `/MS_EDIT/NAME` ) ).
    cl_abap_unit_assert=>assert_equals( exp = |\{NAME\}\n\{ADDRESS-STREET\}\n\{ADDRESS-POSTCODE\} \{ADDRESS-CITY\}|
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
    DATA lv_before TYPE string.
    DATA lv_index TYPE i.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    lv_before = mo_test->model( `/MV_PREVIEW` ).
    lv_index = first_of( zabaputil_cl_util_pdf_form=>cs_type-text ).
    mo_test->event( val   = `SELECT`
                    t_arg = VALUE string_table( ( |{ lv_index - 1 }| ) ) ).
    mo_test->set_model( path = `/MS_EDIT/TEXT`
                        val  = `Changed text` ).
    mo_test->set_model( path = `/MS_EDIT/SIZE`
                        val  = 14 ).
    mo_test->event( `APPLY` ).

    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = `Changed text` act = ls_form-t_element[ lv_index ]-text ).
    cl_abap_unit_assert=>assert_equals( exp = 14 act = ls_form-t_element[ lv_index ]-size ).
    " the list shows the new text and the printout is another one
    cl_abap_unit_assert=>assert_equals( exp = `Changed text (fixed)`
                                        act = mo_test->model( |/MT_LIST/{ lv_index - 1 }/INFO| ) ).
    cl_abap_unit_assert=>assert_differs( exp = lv_before act = mo_test->model( `/MV_PREVIEW` ) ).
  ENDMETHOD.

  METHOD edit_survives_a_selection.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    " no APPLY in between: what was typed goes into the element it was
    " typed for when another one is selected
    mo_test->set_model( path = `/MS_EDIT/NAME`
                        val  = `Renamed` ).
    mo_test->event( val   = `SELECT`
                    t_arg = VALUE string_table( ( `3` ) ) ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = `Renamed` act = ls_form-t_element[ 1 ]-name ).
    cl_abap_unit_assert=>assert_equals( exp = `Below the address` act = mo_test->model( `/MS_EDIT/NAME` ) ).
  ENDMETHOD.

  METHOD add_behind_the_selection.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    mo_test->event( val   = `SELECT`
                    t_arg = VALUE string_table( ( `1` ) ) ).
    mo_test->event( `ADD_TEXT` ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = 12 act = lines( ls_form-t_element ) ).
    cl_abap_unit_assert=>assert_equals( exp = `Text` act = ls_form-t_element[ 3 ]-text ).
    cl_abap_unit_assert=>assert_equals( exp = `Address` act = ls_form-t_element[ 2 ]-name ).
    " and the new element is the selected one
    cl_abap_unit_assert=>assert_equals( exp = `Information` act = mo_test->model( `/MT_LIST/2/HIGHLIGHT` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `Text` act = mo_test->model( `/MS_EDIT/TEXT` ) ).

    " with the last element selected it goes to the end
    mo_test->event( val   = `SELECT`
                    t_arg = VALUE string_table( ( `11` ) ) ).
    mo_test->event( `ADD_SPACE` ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = zabaputil_cl_util_pdf_form=>cs_type-spacer act = ls_form-t_element[ 13 ]-type ).
  ENDMETHOD.

  METHOD add_every_type.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    mo_test->event( `NEW` ).
    mo_test->event( `ADD_TEXT` ).
    mo_test->event( `ADD_TABLE` ).
    mo_test->event( `ADD_LINE` ).
    mo_test->event( `ADD_RECT` ).
    mo_test->event( `ADD_SPACE` ).
    mo_test->event( `ADD_PAGE_BREAK` ).
    ls_form = form( ).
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
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    mo_test->event( val   = `SELECT`
                    t_arg = VALUE string_table( ( `10` ) ) ).
    mo_test->event( `DELETE` ).
    ls_form = form( ).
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
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    mo_test->event( val   = `SELECT`
                    t_arg = VALUE string_table( ( `1` ) ) ).
    mo_test->event( `UP` ).
    ls_form = form( ).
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
    DATA lv_index TYPE i.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    lv_index = first_of( zabaputil_cl_util_pdf_form=>cs_type-table ).
    mo_test->event( val   = `SELECT`
                    t_arg = VALUE string_table( ( |{ lv_index - 1 }| ) ) ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/TABLE` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `MATNR` act = mo_test->model( `/MT_COLUMN/1/NAME` ) ).

    mo_test->event( `COLUMN_ADD` ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = 6 act = lines( ls_form-t_element[ lv_index ]-t_column ) ).

    " the new column gets its component, the first one goes
    mo_test->set_model( path = `/MT_COLUMN/5/NAME`
                        val  = `EXTRA` ).
    mo_test->event( val   = `COLUMN_DELETE`
                    t_arg = VALUE string_table( ( `0` ) ) ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = 5 act = lines( ls_form-t_element[ lv_index ]-t_column ) ).
    cl_abap_unit_assert=>assert_equals( exp = `MATNR` act = ls_form-t_element[ lv_index ]-t_column[ 1 ]-name ).
    cl_abap_unit_assert=>assert_equals( exp = `EXTRA` act = ls_form-t_element[ lv_index ]-t_column[ 5 ]-name ).
    cl_abap_unit_assert=>assert_equals( exp = `5 columns from T_ITEMS`
                                        act = mo_test->model( |/MT_LIST/{ lv_index - 1 }/INFO| ) ).
  ENDMETHOD.

  METHOD form_properties.
    DATA lv_before TYPE string.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    lv_before = mo_test->model( `/MV_PREVIEW` ).
    mo_test->set_model( path = `/MS_HEAD/ORIENTATION`
                        val  = `L` ).
    mo_test->set_model( path = `/MS_HEAD/MARGIN_LEFT`
                        val  = 30 ).
    mo_test->set_model( path = `/MS_HEAD/FOOTER`
                        val  = `Footer` ).
    mo_test->event( `APPLY` ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = `L` act = ls_form-orientation ).
    cl_abap_unit_assert=>assert_equals( exp = 30 act = ls_form-margin_left ).
    cl_abap_unit_assert=>assert_equals( exp = `Footer` act = ls_form-footer ).
    cl_abap_unit_assert=>assert_differs( exp = lv_before act = mo_test->model( `/MV_PREVIEW` ) ).
  ENDMETHOD.

  METHOD new_form_is_empty.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    mo_test->event( `NEW` ).
    ls_form = form( ).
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
    DATA lv_before TYPE string.
    DATA lt_message TYPE /z2ui5/cl_ui5_test=>ty_t_message.
    lv_before = mo_test->model( `/MV_PREVIEW` ).
    mo_test->set_model( path = `/MS_EDIT/COLOR`
                        val  = `red` ).
    mo_test->event( `APPLY` ).
    cl_abap_unit_assert=>assert_equals( exp = lv_before act = mo_test->model( `/MV_PREVIEW` ) ).
    lt_message = mo_test->messages( ).
    cl_abap_unit_assert=>assert_equals( exp = 1 act = lines( lt_message ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( lt_message[ 1 ]-text CS `red` ) ).

    mo_test->set_model( path = `/MS_EDIT/COLOR`
                        val  = `FF0000` ).
    mo_test->event( `APPLY` ).
    cl_abap_unit_assert=>assert_differs( exp = lv_before act = mo_test->model( `/MV_PREVIEW` ) ).
    cl_abap_unit_assert=>assert_initial( mo_test->messages( ) ).
  ENDMETHOD.

  METHOD download_hands_over_pdf.
    DATA lt_action TYPE /z2ui5/cl_ui5_test=>ty_t_action.
    DATA lv_response TYPE string.
    mo_test->event( `DOWNLOAD` ).
    lt_action = mo_test->actions( ).
    cl_abap_unit_assert=>assert_equals( exp = 1 act = lines( lt_action ) ).
    lv_response = mo_test->response( ).
    cl_abap_unit_assert=>assert_true( xsdbool( lv_response CS `DOWNLOAD_B64_FILE` ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( lv_response CS `zcl_delivery_note.pdf` ) ).
  ENDMETHOD.

  METHOD field_index.
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    FIELD-SYMBOLS <field> LIKE LINE OF lo_app->mt_field.
    lo_app = CAST /z2ui5/cl_pdf_editor( mo_test->app( ) ).
    LOOP AT lo_app->mt_field ASSIGNING <field>.
      IF <field>-path = path AND <field>-kind = kind.
        result = sy-tabix.
        RETURN.
      ENDIF.
    ENDLOOP.
  ENDMETHOD.

  METHOD data_class_offers_fields.
    " the fields are what the definition declares: its public attributes,
    " a structure as a level of the path, a table with its columns
    DATA lv_view TYPE string.
    cl_abap_unit_assert=>assert_true( xsdbool( field_index( path = `VBELN` kind = `VALUE` ) > 0 ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( field_index( path = `ADDRESS-CITY` kind = `VALUE` ) > 0 ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( field_index( path = `T_ITEMS` kind = `TABLE` ) > 0 ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( field_index( path = `MATNR` kind = `COLUMN` ) > 0 ) ).
    " in the order they are declared; a value shows how a text names it
    " the left pane shows one of three: the class, the elements, the fields
    mo_test->set_model( path = `/MV_TAB`
                        val  = `FIELDS` ).
    mo_test->event( `TAB` ).
    lv_view = mo_test->view_xml( ).
    cl_abap_unit_assert=>assert_true( xsdbool( lv_view CS `{PATH}` ) ).
    cl_abap_unit_assert=>assert_false( xsdbool( lv_view CS `ADD_BARCODE` ) ).
    cl_abap_unit_assert=>assert_false( xsdbool( lv_view CS `<code:CodeEditor` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `VBELN` act = mo_test->model( `/MT_FIELD/0/PATH` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `{VBELN}` act = mo_test->model( `/MT_FIELD/0/INFO` ) ).
    mo_test->set_model( path = `/MV_TAB`
                        val  = `CLASS` ).
    mo_test->event( `TAB` ).
    cl_abap_unit_assert=>assert_true( xsdbool( mo_test->view_xml( ) CS `<code:CodeEditor` ) ).
  ENDMETHOD.

  METHOD data_class_fills_preview.
    " the definition is the model: an attribute typed into it is a field
    " of the form at once, and the printout has a value for it
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    DATA lv_before LIKE lo_app->mv_preview.
    DATA lv_definition TYPE string.
    DATA lv_text TYPE i.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    lo_app = CAST /z2ui5/cl_pdf_editor( mo_test->app( ) ).
    lv_before = lo_app->mv_preview.
    lv_definition = replace( val  = lo_app->mv_definition
                                   sub  = |    DATA vbeln   TYPE string.\n|
                                   with = |    DATA vbeln   TYPE string.\n    DATA route   TYPE string.\n| ).
    cl_abap_unit_assert=>assert_differs( exp = lo_app->mv_definition act = lv_definition ).
    mo_test->set_model( path = `/MV_DEFINITION`
                        val  = lv_definition ).
    mo_test->event( `MODEL` ).
    cl_abap_unit_assert=>assert_true( xsdbool( field_index( path = `ROUTE` kind = `VALUE` ) > 0 ) ).
    cl_abap_unit_assert=>assert_initial( mo_test->messages( ) ).

    " used in a text, it prints with its sample value: another file
    lv_text = first_of( zabaputil_cl_util_pdf_form=>cs_type-text ).
    mo_test->event( val   = `SELECT`
                    t_arg = VALUE string_table( ( |{ lv_text - 1 }| ) ) ).
    mo_test->event( val   = `FIELD`
                    t_arg = VALUE string_table( ( |{ field_index( path = `ROUTE` kind = `VALUE` ) - 1 }| ) ) ).
    lo_app = CAST /z2ui5/cl_pdf_editor( mo_test->app( ) ).
    cl_abap_unit_assert=>assert_differs( exp = lv_before act = lo_app->mv_preview ).
    ls_form = lo_app->form( ).
    cl_abap_unit_assert=>assert_true( xsdbool( ls_form-t_element[ lv_text ]-text CS `{ROUTE}` ) ).

    " renamed in the source, the class has another name everywhere
    lv_definition = replace( val  = lv_definition
                             sub  = `zcl_delivery_note`
                             with = `zcl_renamed` ).
    mo_test->set_model( path = `/MV_DEFINITION`
                        val  = lv_definition ).
    mo_test->event( `MODEL` ).
    cl_abap_unit_assert=>assert_equals( exp = `PDF Form Editor: zcl_renamed` act = mo_test->model( `/MV_TITLE` ) ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = `ZCL_RENAMED` act = ls_form-data_class ).
  ENDMETHOD.

  METHOD data_class_that_is_none.
    " a source somebody is in the middle of, and no source at all: no
    " complaint, the fields that can be read, and the form still prints -
    " with its placeholders where there is no class
    DATA lt_source TYPE string_table.
    DATA lv_source LIKE LINE OF lt_source.
    lt_source = VALUE #(
        ( |CLASS zcl_half DEFINITION.\n  PUBLIC SECTION.\n    DATA ok TYPE string.\n    DATA half TYPE | )
        ( `this is no class` )
        ( `` ) ).
    LOOP AT lt_source INTO lv_source.
      mo_test->set_model( path = `/MV_DEFINITION`
                          val  = lv_source ).
      mo_test->event( `MODEL` ).
      cl_abap_unit_assert=>assert_initial( mo_test->messages( ) ).
      cl_abap_unit_assert=>assert_true(
          xsdbool( CAST /z2ui5/cl_pdf_editor( mo_test->app( ) )->mv_preview CS `data:application/pdf;base64,` ) ).
    ENDLOOP.
    cl_abap_unit_assert=>assert_initial( CAST /z2ui5/cl_pdf_editor( mo_test->app( ) )->mt_field ).
    cl_abap_unit_assert=>assert_equals( exp = `PDF Form Editor` act = mo_test->model( `/MV_TITLE` ) ).
  ENDMETHOD.

  METHOD field_into_a_text.
    DATA lv_text TYPE i.
    DATA lv_field TYPE i.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA ls_before TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    lv_text = first_of( zabaputil_cl_util_pdf_form=>cs_type-text ).
    mo_test->event( val   = `SELECT`
                    t_arg = VALUE string_table( ( |{ lv_text - 1 }| ) ) ).
    mo_test->set_model( path = `/MS_EDIT/TEXT`
                        val  = `To: ` ).
    lv_field = field_index( path = `ADDRESS-CITY`
                                  kind = `VALUE` ).
    mo_test->event( val   = `FIELD`
                    t_arg = VALUE string_table( ( |{ lv_field - 1 }| ) ) ).
    " behind what was typed in the same roundtrip
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = `To: {ADDRESS-CITY}` act = ls_form-t_element[ lv_text ]-text ).
    cl_abap_unit_assert=>assert_equals( exp = `To: {ADDRESS-CITY}` act = mo_test->model( `/MS_EDIT/TEXT` ) ).

    " a value is no property of a box: a hint, nothing changes
    mo_test->event( val   = `SELECT`
                    t_arg = VALUE string_table( ( `0` ) ) ).
    ls_before = form( ).
    mo_test->event( val   = `FIELD`
                    t_arg = VALUE string_table( ( |{ lv_field - 1 }| ) ) ).
    cl_abap_unit_assert=>assert_equals( exp = 1 act = lines( mo_test->messages( ) ) ).
    cl_abap_unit_assert=>assert_equals( exp = ls_before act = form( ) ).
  ENDMETHOD.

  METHOD field_table_and_column.
    DATA lv_table TYPE i.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA lv_column TYPE i.
    " with no table selected a click on a table adds one, with its columns
    mo_test->event( `NEW` ).
    mo_test->set_model( path = `/MS_HEAD/DATA_CLASS`
                        val  = `ZABAPUTIL_CL_UTIL_PDF_DEMO` ).
    mo_test->event( `APPLY` ).
    lv_table = field_index( path = `T_ITEMS`
                                  kind = `TABLE` ).
    mo_test->event( val   = `FIELD`
                    t_arg = VALUE string_table( ( |{ lv_table - 1 }| ) ) ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = 1 act = lines( ls_form-t_element ) ).
    cl_abap_unit_assert=>assert_equals( exp = `TABLE` act = ls_form-t_element[ 1 ]-type ).
    cl_abap_unit_assert=>assert_equals( exp = `T_ITEMS` act = ls_form-t_element[ 1 ]-source ).
    cl_abap_unit_assert=>assert_equals( exp = 5 act = lines( ls_form-t_element[ 1 ]-t_column ) ).
    cl_abap_unit_assert=>assert_equals( exp = `POSNR` act = ls_form-t_element[ 1 ]-t_column[ 1 ]-name ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/TABLE` ) ).

    " a column goes into the selected table once more
    lv_column = field_index( path = `MATNR`
                                   kind = `COLUMN` ).
    mo_test->event( val   = `FIELD`
                    t_arg = VALUE string_table( ( |{ lv_column - 1 }| ) ) ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = 6 act = lines( ls_form-t_element[ 1 ]-t_column ) ).
    cl_abap_unit_assert=>assert_equals( exp = `MATNR` act = ls_form-t_element[ 1 ]-t_column[ 6 ]-name ).

    " a position that is no field is ignored
    mo_test->event( val   = `FIELD`
                    t_arg = VALUE string_table( ( `99` ) ) ).
    cl_abap_unit_assert=>assert_equals( exp = ls_form act = form( ) ).
  ENDMETHOD.

  METHOD absolute_shows_the_canvas.
    " the sample has a flow: its third pane is the printout
    DATA ls_absolute TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA lv_view TYPE string.
    DATA ls_flow TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    cl_abap_unit_assert=>assert_false( xsdbool( mo_test->view_xml( ) CS `<z2ui5_cci:PdfDesigner` ) ).

    mo_test->event( val   = `SAMPLE`
                    t_arg = VALUE string_table( ( `DELIVERY_CANVAS` ) ) ).
    ls_absolute = form( ).
    cl_abap_unit_assert=>assert_true( ls_absolute-absolute ).
    lv_view = mo_test->view_xml( ).
    cl_abap_unit_assert=>assert_true( xsdbool( lv_view CS `xmlns:z2ui5_cci="z2ui5_cci.cc"` ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( lv_view CS `<z2ui5_cci:PdfDesigner` ) ).
    cl_abap_unit_assert=>assert_false( xsdbool( lv_view CS `<core:HTML` ) ).

    " and back
    mo_test->event( `SAMPLE` ).
    ls_flow = form( ).
    cl_abap_unit_assert=>assert_false( ls_flow-absolute ).
    cl_abap_unit_assert=>assert_false( xsdbool( mo_test->view_xml( ) CS `<z2ui5_cci:PdfDesigner` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `[]` act = mo_test->model( `/MT_DESIGN` ) ).
  ENDMETHOD.

  METHOD canvas_rows_of_the_form.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA lv_table TYPE i.
    DATA lt_value TYPE /z2ui5/cl_pdf_editor=>ty_t_value.
    mo_test->event( val   = `SAMPLE`
                    t_arg = VALUE string_table( ( `DELIVERY_CANVAS` ) ) ).
    ls_form = form( ).
    " one row per element, found again by its position
    cl_abap_unit_assert=>assert_equals( exp = `2` act = mo_test->model( `/MT_DESIGN/1/ID` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `RECT` act = mo_test->model( `/MT_DESIGN/1/TYPE` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `Address window` act = mo_test->model( `/MT_DESIGN/1/NAME` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `45.00` act = mo_test->model( `/MT_DESIGN/1/Y` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MT_DESIGN/0/EVERY_PAGE` ) ).
    lv_table = first_of( zabaputil_cl_util_pdf_form=>cs_type-table ).
    cl_abap_unit_assert=>assert_equals(
        exp = |POSNR\|Item\|15.00\|R\nMATNR\|Material\|35.00\|L\nARKTX\|Description\|0.00\|L\n| &&
              |LFIMG\|Quantity\|25.00\|R\nMEINS\|Unit\|15.00\|L|
        act = mo_test->model( |/MT_DESIGN/{ lv_table - 1 }/COLUMNS| ) ).
    cl_abap_unit_assert=>assert_equals( exp = lines( ls_form-t_element )
                                        act = lines( CAST /z2ui5/cl_pdf_editor( mo_test->app( ) )->mt_design ) ).
    " what the placeholders show on the canvas
    lt_value = CAST /z2ui5/cl_pdf_editor( mo_test->app( ) )->mt_value.
    " - the sample values: the class sets none, so a text shows its name
    cl_abap_unit_assert=>assert_equals( exp = `VBELN` act = lt_value[ path = `VBELN` ]-value ).
    cl_abap_unit_assert=>assert_equals( exp = `CITY` act = lt_value[ path = `ADDRESS-CITY` ]-value ).
  ENDMETHOD.

  METHOD canvas_moves_an_element.
    DATA lv_before TYPE string.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    mo_test->event( val   = `SAMPLE`
                    t_arg = VALUE string_table( ( `DELIVERY_CANVAS` ) ) ).
    lv_before = CAST /z2ui5/cl_pdf_editor( mo_test->app( ) )->mv_preview.
    mo_test->set_model( path = `/MT_DESIGN/7/X`
                        val  = 35 ).
    mo_test->set_model( path = `/MT_DESIGN/7/Y`
                        val  = `183.25` ).
    mo_test->event( `DESIGN` ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = `Closing` act = ls_form-t_element[ 8 ]-name ).
    cl_abap_unit_assert=>assert_equals( exp = 35 act = ls_form-t_element[ 8 ]-x ).
    cl_abap_unit_assert=>assert_equals( exp = `183.25` act = |{ ls_form-t_element[ 8 ]-y }| ).
    " everything the canvas does not draw is still there
    cl_abap_unit_assert=>assert_equals( exp = `Helvetica` act = ls_form-t_element[ 8 ]-font ).
    cl_abap_unit_assert=>assert_equals( exp = 5 act = lines( ls_form-t_element[ 6 ]-t_column ) ).
    " a drag needs no file: the printout is made when somebody looks at it
    cl_abap_unit_assert=>assert_equals( exp = lv_before
                                        act = CAST /z2ui5/cl_pdf_editor( mo_test->app( ) )->mv_preview ).
    mo_test->set_model( path = `/MV_VIEW`
                        val  = `PDF` ).
    mo_test->event( `VIEW` ).
    cl_abap_unit_assert=>assert_differs( exp = lv_before
                                         act = CAST /z2ui5/cl_pdf_editor( mo_test->app( ) )->mv_preview ).
    " or downloads it: the file is the form as it is drawn now
    mo_test->set_model( path = `/MV_VIEW`
                        val  = `CANVAS` ).
    mo_test->event( `VIEW` ).
    lv_before = CAST /z2ui5/cl_pdf_editor( mo_test->app( ) )->mv_preview.
    mo_test->set_model( path = `/MT_DESIGN/7/X`
                        val  = 50 ).
    mo_test->event( `DESIGN` ).
    mo_test->event( `DOWNLOAD` ).
    cl_abap_unit_assert=>assert_true( xsdbool( mo_test->response( ) CS `DOWNLOAD_B64_FILE` ) ).
    cl_abap_unit_assert=>assert_differs( exp = lv_before
                                         act = CAST /z2ui5/cl_pdf_editor( mo_test->app( ) )->mv_preview ).
  ENDMETHOD.

  METHOD canvas_removes_and_adds.
    DATA lt_design TYPE /z2ui5/cl_pdf_editor=>ty_t_design.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    mo_test->event( val   = `SAMPLE`
                    t_arg = VALUE string_table( ( `DELIVERY_CANVAS` ) ) ).
    " the headline is selected, the canvas removes the box before it and
    " draws a new text
    mo_test->event( val   = `SELECT`
                    t_arg = VALUE string_table( ( `3` ) ) ).
    lt_design = CAST /z2ui5/cl_pdf_editor( mo_test->app( ) )->mt_design.
    DELETE lt_design INDEX 2.
    INSERT VALUE #( type = zabaputil_cl_util_pdf_form=>cs_type-text
                    name = `field1`
                    x    = 30
                    y    = 200
                    w    = 45
                    h    = 10
                    text = `Drawn`
                    size = 13 ) INTO TABLE lt_design.
    mo_test->set_model( path = `/MT_DESIGN`
                        val  = lt_design ).
    mo_test->event( `DESIGN` ).

    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = 8 act = lines( ls_form-t_element ) ).
    cl_abap_unit_assert=>assert_equals( exp = `Address` act = ls_form-t_element[ 2 ]-name ).
    cl_abap_unit_assert=>assert_equals( exp = `Drawn` act = ls_form-t_element[ 8 ]-text ).
    cl_abap_unit_assert=>assert_equals( exp = 200 act = ls_form-t_element[ 8 ]-y ).
    " the selection followed its element one row up
    cl_abap_unit_assert=>assert_equals( exp = `Headline` act = mo_test->model( `/MS_EDIT/NAME` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `Information` act = mo_test->model( `/MT_LIST/2/HIGHLIGHT` ) ).
    " and the rows are numbered again
    cl_abap_unit_assert=>assert_equals( exp = `8` act = mo_test->model( `/MT_DESIGN/7/ID` ) ).
  ENDMETHOD.

  METHOD canvas_columns.
    DATA lv_table TYPE i.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA lt_column TYPE zabaputil_cl_util_pdf_form=>ty_t_column.
    mo_test->event( val   = `SAMPLE`
                    t_arg = VALUE string_table( ( `DELIVERY_CANVAS` ) ) ).
    lv_table = first_of( zabaputil_cl_util_pdf_form=>cs_type-table ).
    mo_test->set_model( path = |/MT_DESIGN/{ lv_table - 1 }/COLUMNS|
                        val  = |POSNR\|Pos\|20\|R\nARKTX\|Text\|wide\|\n\n\|New\|12.5\|C| ).
    mo_test->event( `DESIGN` ).
    ls_form = form( ).
    lt_column = ls_form-t_element[ lv_table ]-t_column.
    cl_abap_unit_assert=>assert_equals( exp = 3 act = lines( lt_column ) ).
    cl_abap_unit_assert=>assert_equals( exp = `Pos` act = lt_column[ 1 ]-title ).
    cl_abap_unit_assert=>assert_equals( exp = 20 act = lt_column[ 1 ]-width ).
    " a width that is no number is none, an alignment that is missing is left
    cl_abap_unit_assert=>assert_equals( exp = 0 act = lt_column[ 2 ]-width ).
    cl_abap_unit_assert=>assert_equals( exp = `L` act = lt_column[ 2 ]-align ).
    cl_abap_unit_assert=>assert_initial( lt_column[ 3 ]-name ).
    cl_abap_unit_assert=>assert_equals( exp = `12.50` act = |{ lt_column[ 3 ]-width }| ).
    cl_abap_unit_assert=>assert_equals( exp = `C` act = lt_column[ 3 ]-align ).
  ENDMETHOD.

  METHOD canvas_and_properties.
    " the closing line is selected and dragged; its properties on screen
    " still say where it was - they do not put it back
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    mo_test->event( val   = `SAMPLE`
                    t_arg = VALUE string_table( ( `DELIVERY_CANVAS` ) ) ).
    mo_test->event( val   = `SELECT`
                    t_arg = VALUE string_table( ( `7` ) ) ).
    cl_abap_unit_assert=>assert_equals( exp = `156.00` act = mo_test->model( `/MS_EDIT/Y` ) ).
    mo_test->set_model( path = `/MT_DESIGN/7/Y`
                        val  = 200 ).
    mo_test->event( `DESIGN` ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = 200 act = ls_form-t_element[ 8 ]-y ).
    cl_abap_unit_assert=>assert_equals( exp = `200.00` act = mo_test->model( `/MS_EDIT/Y` ) ).

    " typed and drawn in one roundtrip: both arrive
    mo_test->set_model( path = `/MS_EDIT/TEXT`
                        val  = `Typed` ).
    mo_test->set_model( path = `/MT_DESIGN/7/X`
                        val  = 40 ).
    mo_test->event( `APPLY` ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = `Typed` act = ls_form-t_element[ 8 ]-text ).
    cl_abap_unit_assert=>assert_equals( exp = 40 act = ls_form-t_element[ 8 ]-x ).
    cl_abap_unit_assert=>assert_equals( exp = 200 act = ls_form-t_element[ 8 ]-y ).

    " a position typed into the properties moves the element on the canvas
    mo_test->set_model( path = `/MS_EDIT/Y`
                        val  = 210 ).
    mo_test->event( `APPLY` ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = 210 act = ls_form-t_element[ 8 ]-y ).
    cl_abap_unit_assert=>assert_equals( exp = `210.00` act = mo_test->model( `/MT_DESIGN/7/Y` ) ).
  ENDMETHOD.

  METHOD canvas_before_any_event.
    " a button pressed before the canvas raised its own event: what was
    " drawn is not lost
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    mo_test->event( val   = `SAMPLE`
                    t_arg = VALUE string_table( ( `DELIVERY_CANVAS` ) ) ).
    mo_test->set_model( path = `/MT_DESIGN/1/W`
                        val  = 90 ).
    mo_test->event( `ADD_LINE` ).
    " the new line went in behind the selected element, before the box
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = 9 act = lines( ls_form-t_element ) ).
    cl_abap_unit_assert=>assert_equals( exp = 90 act = ls_form-t_element[ name = `Address window` ]-w ).
  ENDMETHOD.

  METHOD printout_instead_of_canvas.
    DATA lv_view TYPE string.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    mo_test->event( val   = `SAMPLE`
                    t_arg = VALUE string_table( ( `DELIVERY_CANVAS` ) ) ).
    mo_test->set_model( path = `/MV_VIEW`
                        val  = `PDF` ).
    mo_test->event( `VIEW` ).
    lv_view = mo_test->view_xml( ).
    cl_abap_unit_assert=>assert_true( xsdbool( lv_view CS `<core:HTML` ) ).
    cl_abap_unit_assert=>assert_false( xsdbool( lv_view CS `<z2ui5_cci:PdfDesigner` ) ).
    cl_abap_unit_assert=>assert_true(
        xsdbool( CAST /z2ui5/cl_pdf_editor( mo_test->app( ) )->mv_preview CS `data:application/pdf;base64,` ) ).

    " there is no canvas on screen: its rows are nobody's to change
    mo_test->set_model( path = `/MT_DESIGN/1/W`
                        val  = 90 ).
    mo_test->event( `APPLY` ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = 85 act = ls_form-t_element[ 2 ]-w ).

    mo_test->set_model( path = `/MV_VIEW`
                        val  = `CANVAS` ).
    mo_test->event( `VIEW` ).
    cl_abap_unit_assert=>assert_true( xsdbool( mo_test->view_xml( ) CS `<z2ui5_cci:PdfDesigner` ) ).
  ENDMETHOD.

  METHOD view_stays_with_the_sample.
    DATA lv_view TYPE string.
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.

    " the printout of a drawn form, chosen with the switch
    mo_test->event( val   = `SAMPLE`
                    t_arg = VALUE string_table( ( `DELIVERY_CANVAS` ) ) ).
    lo_app ?= mo_test->app( ).
    cl_abap_unit_assert=>assert_equals( exp = `CANVAS` act = lo_app->mv_view ).
    mo_test->set_model( path = `/MV_VIEW`
                        val  = `PDF` ).
    mo_test->event( `VIEW` ).
    lv_view = mo_test->view_xml( ).
    cl_abap_unit_assert=>assert_false( xsdbool( lv_view CS `<z2ui5_cci:PdfDesigner` ) ).

    " a form of the flow has the printout only, and the switch says so
    mo_test->event( val   = `SAMPLE`
                    t_arg = VALUE string_table( ( `PAYMENT_ADVICE` ) ) ).
    lo_app ?= mo_test->app( ).
    cl_abap_unit_assert=>assert_equals( exp = `PDF` act = lo_app->mv_view ).
    cl_abap_unit_assert=>assert_true( xsdbool( mo_test->view_xml( ) CS `<SegmentedButton` ) ).

    " the next drawn form opens as the printout still - the choice stays
    mo_test->event( val   = `SAMPLE`
                    t_arg = VALUE string_table( ( `STATEMENT` ) ) ).
    lv_view = mo_test->view_xml( ).
    cl_abap_unit_assert=>assert_false( xsdbool( lv_view CS `<z2ui5_cci:PdfDesigner` ) ).
    lo_app ?= mo_test->app( ).
    cl_abap_unit_assert=>assert_equals( exp = `PDF` act = lo_app->mv_view ).

    " and back to the canvas
    mo_test->set_model( path = `/MV_VIEW`
                        val  = `CANVAS` ).
    mo_test->event( `VIEW` ).
    cl_abap_unit_assert=>assert_true( xsdbool( mo_test->view_xml( ) CS `<z2ui5_cci:PdfDesigner` ) ).
  ENDMETHOD.

  METHOD layout_is_a_form_property.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    mo_test->set_model( path = `/MS_HEAD/ABSOLUTE`
                        val  = abap_true ).
    mo_test->event( `LAYOUT` ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_true( ls_form-absolute ).
    cl_abap_unit_assert=>assert_true( xsdbool( mo_test->view_xml( ) CS `<z2ui5_cci:PdfDesigner` ) ).
    cl_abap_unit_assert=>assert_equals( exp = lines( ls_form-t_element )
                                        act = lines( CAST /z2ui5/cl_pdf_editor( mo_test->app( ) )->mt_design ) ).
    " a new form keeps the layout
    mo_test->event( `NEW` ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_true( ls_form-absolute ).
  ENDMETHOD.

  METHOD add_on_the_canvas.
    " a new element of an absolute form has a place and a size
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    mo_test->event( val   = `SAMPLE`
                    t_arg = VALUE string_table( ( `DELIVERY_CANVAS` ) ) ).
    mo_test->event( `NEW` ).
    mo_test->event( `ADD_TEXT` ).
    mo_test->event( `ADD_LINE` ).
    mo_test->event( `ADD_TABLE` ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = 3 act = lines( ls_form-t_element ) ).
    cl_abap_unit_assert=>assert_equals( exp = 20 act = ls_form-t_element[ 1 ]-x ).
    cl_abap_unit_assert=>assert_equals( exp = 20 act = ls_form-t_element[ 1 ]-y ).
    cl_abap_unit_assert=>assert_equals( exp = 80 act = ls_form-t_element[ 1 ]-w ).
    cl_abap_unit_assert=>assert_equals( exp = 100 act = ls_form-t_element[ 2 ]-w ).
    cl_abap_unit_assert=>assert_equals( exp = 20 act = ls_form-t_element[ 3 ]-h ).
    " and position and width are among its properties
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/POSITION` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MS_SHOW/FIXED` ) ).
  ENDMETHOD.

  METHOD code_is_the_method_get.
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    DATA lv_code LIKE lo_app->mv_code.
    DATA lt_line TYPE string_table.
    DATA lv_call LIKE lo_app->mv_call.
    DATA lv_popup TYPE string.
    " Export shows the whole class: the definition as it is in the editor,
    " and an implementation with the form in its get( ) - and how to print
    mo_test->event( `CODE` ).
    lo_app = CAST /z2ui5/cl_pdf_editor( mo_test->app( ) ).
    lv_code = lo_app->mv_code.
    cl_abap_unit_assert=>assert_equals( exp = 0
                                        act = find( val = lv_code
                                                    sub = lo_app->mv_definition ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( lv_code CS |ENDCLASS.\n\nCLASS zcl_delivery_note IMPLEMENTATION.\n\n| ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( lv_code CS |  METHOD zabaputil_if_util_pdf_data~get.\n\n    result = `<form version="1">| ) ).
    cl_abap_unit_assert=>assert_equals( exp = 1 act = count( val = lv_code sub = `~get.` ) ).
    " the class names the form: the text carries neither name
    cl_abap_unit_assert=>assert_false( xsdbool( lv_code CS `DATA_CLASS` ) ).
    " nothing a line of source could not hold, nothing a system would trim
    SPLIT lv_code AT |\n| INTO TABLE lt_line.
    LOOP AT lt_line INTO DATA(lv_line).
      cl_abap_unit_assert=>assert_true( xsdbool( strlen( lv_line ) <= 130 ) ).
      cl_abap_unit_assert=>assert_differs( exp = ` ` act = substring( val = lv_line && `.` off = strlen( lv_line ) ) ).
    ENDLOOP.

    " the call: an instance, a value for every attribute, one call
    lv_call = lo_app->mv_call.
    cl_abap_unit_assert=>assert_true( xsdbool( lv_call CS |DATA(lo_form) = NEW zcl_delivery_note( ).\n| ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( lv_call CS |lo_form->vbeln = `...`.\n| ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( lv_call CS |lo_form->address-city = `...`.\n| ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( lv_call CS |INSERT VALUE #( posnr = 1\n| ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( lv_call CS |DATA(lv_pdf) = zabaputil_cl_util_pdf_form=>print( lo_form ).\n| ) ).

    " on screen as source, each with its copy button - the call also for
    " a release before 7.40
    lv_popup = mo_test->popup_xml( ).
    cl_abap_unit_assert=>assert_equals( exp = 3 act = count( val = lv_popup sub = `<code:CodeEditor` ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( lv_popup CS `CODE_COPY` ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( lv_popup CS `CALL_COPY` ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( lv_popup CS `type="Information"` ) ).
  ENDMETHOD.

  METHOD code_reads_as_the_form.
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA ls_read TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    " a text with everything a literal and XML have a meaning for
    mo_test->set_model( path = `/MS_EDIT/TEXT`
                        val  = |a `tick` and ``two``, <b> & "c" 'd'\nnext line \{VBELN\} `| ).
    mo_test->event( `APPLY` ).
    lo_app = CAST /z2ui5/cl_pdf_editor( mo_test->app( ) ).
    ls_form = lo_app->form( ).
    ls_read = zabaputil_cl_util_pdf_form=>parse( zabaputil_cl_util_pdf_source=>form_text( lo_app->code( ) ) ).
    cl_abap_unit_assert=>assert_equals( exp = ls_form-t_element act = ls_read-t_element ).
    cl_abap_unit_assert=>assert_equals( exp = ls_form-footer act = ls_read-footer ).
    cl_abap_unit_assert=>assert_initial( ls_read-data_class ).
  ENDMETHOD.

  METHOD code_in_statements.
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    DATA lv_code TYPE string.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA ls_read TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    " a long form - one with an image - is more literals than one
    " expression should chain: a statement per hundred
    mo_test->set_model( path = `/MS_EDIT/TEXT`
                        val  = repeat( val = `0123456789 `
                                       occ = 2500 ) ).
    mo_test->event( `APPLY` ).
    lo_app = CAST /z2ui5/cl_pdf_editor( mo_test->app( ) ).
    lv_code = lo_app->code( ).
    cl_abap_unit_assert=>assert_true( xsdbool( count( val = lv_code sub = `result = result &&` ) >= 2 ) ).
    ls_form = lo_app->form( ).
    ls_read = zabaputil_cl_util_pdf_form=>parse( zabaputil_cl_util_pdf_source=>form_text( lv_code ) ).
    cl_abap_unit_assert=>assert_equals( exp = ls_form-t_element act = ls_read-t_element ).
  ENDMETHOD.

  METHOD code_is_copied.
    DATA lv_response TYPE string.
    mo_test->event( `CODE` ).
    mo_test->event( `CODE_COPY` ).
    lv_response = mo_test->response( ).
    cl_abap_unit_assert=>assert_true( xsdbool( lv_response CS `CLIPBOARD_COPY` ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( lv_response CS `zcl_delivery_note IMPLEMENTATION` ) ).
    mo_test->event( `CALL_COPY` ).
    lv_response = mo_test->response( ).
    cl_abap_unit_assert=>assert_true( xsdbool( lv_response CS `CLIPBOARD_COPY` ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( lv_response CS `=>print( lo_form )` ) ).
  ENDMETHOD.

  METHOD paste_opens_a_form.
    DATA lv_source TYPE string.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    mo_test->event( `PASTE` ).
    cl_abap_unit_assert=>assert_true( xsdbool( mo_test->popup_xml( ) CS `PASTE_OPEN` ) ).
    " the method of another form, as it was copied out of a class
    lv_source = |  METHOD zif_any~get.\n\n    result = `<form version="1"><FORMAT>A5</FORMAT><ABSOLUTE>X</ABSO` &&\n| &&
                      |             `LUTE><T_ELEMENT><item><TYPE>TEXT</TYPE><TEXT>Pasted</TEXT><X>10.00</X></item>` &&\n| &&
                      |             `</T_ELEMENT></form>`.\n\n  ENDMETHOD.\n|.
    mo_test->set_model( path = `/MV_PASTE`
                        val  = lv_source ).
    mo_test->event( `PASTE_OPEN` ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = `A5` act = ls_form-format ).
    cl_abap_unit_assert=>assert_true( ls_form-absolute ).
    cl_abap_unit_assert=>assert_equals( exp = 1 act = lines( ls_form-t_element ) ).
    cl_abap_unit_assert=>assert_equals( exp = `Pasted` act = ls_form-t_element[ 1 ]-text ).
    cl_abap_unit_assert=>assert_equals( exp = 10 act = ls_form-t_element[ 1 ]-x ).
    " a method alone: the class in the editor is still the class of the form
    cl_abap_unit_assert=>assert_equals( exp = `ZCL_DELIVERY_NOTE` act = ls_form-data_class ).
    " an absolute form: the canvas
    cl_abap_unit_assert=>assert_true( xsdbool( mo_test->view_xml( ) CS `<z2ui5_cci:PdfDesigner` ) ).
    cl_abap_unit_assert=>assert_initial( mo_test->messages( ) ).
  ENDMETHOD.

  METHOD paste_that_is_no_form.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    mo_test->event( `PASTE` ).
    mo_test->set_model( path = `/MV_PASTE`
                        val  = `result = 'something else'.` ).
    mo_test->event( `PASTE_OPEN` ).
    cl_abap_unit_assert=>assert_equals( exp = 1 act = lines( mo_test->messages( ) ) ).
    " what was on screen is still there
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = 11 act = lines( ls_form-t_element ) ).
  ENDMETHOD.

  METHOD a_class.
    result =
      |CLASS zcl_not_here DEFINITION PUBLIC FINAL CREATE PUBLIC.\n\n  PUBLIC SECTION.\n\n| &&
      |    INTERFACES zmy_if_pdf_data.\n\n| &&
      |    TYPES:\n      BEGIN OF ty_s_item,\n        posnr TYPE i,\n        arktx TYPE string,\n      END OF ty_s_item.\n| &&
      |    TYPES ty_t_item TYPE STANDARD TABLE OF ty_s_item WITH EMPTY KEY.\n\n| &&
      |    DATA vbeln   TYPE string.\n    DATA t_items TYPE ty_t_item.\n\n| &&
      |    METHODS read.\n\nENDCLASS.\n\n| &&
      |CLASS zcl_not_here IMPLEMENTATION.\n\n  METHOD read.\n    vbeln = `1`.\n  ENDMETHOD.\n\n| &&
      |  METHOD zmy_if_pdf_data~get.\n\n| &&
      |    result = `<form version="1"><FORMAT>A5</FORMAT><T_ELEMENT><item><TYPE>TEXT</TYPE><TEXT>No. \{VBELN\}</TEXT>` &&\n| &&
      |             `</item></T_ELEMENT></form>`.\n\n  ENDMETHOD.\n\nENDCLASS.\n|.
  ENDMETHOD.

  METHOD class_in_class_out.
    DATA lv_definition TYPE string.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    DATA lv_code LIKE lo_app->mv_code.
    DATA ls_read TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    " a class the system does not have is pasted: its name, its form, and
    " its fields from its declarations - without a word of complaint
    mo_test->event( `PASTE` ).
    mo_test->set_model( path = `/MV_PASTE`
                        val  = a_class( ) ).
    mo_test->event( `PASTE_OPEN` ).
    cl_abap_unit_assert=>assert_initial( mo_test->messages( ) ).
    cl_abap_unit_assert=>assert_equals( exp = `PDF Form Editor: zcl_not_here` act = mo_test->model( `/MV_TITLE` ) ).
    " its definition is the model in the editor - without the implementation
    lv_definition = CAST /z2ui5/cl_pdf_editor( mo_test->app( ) )->mv_definition.
    cl_abap_unit_assert=>assert_equals( exp = zabaputil_cl_util_pdf_source=>definition( a_class( ) ) act = lv_definition ).
    cl_abap_unit_assert=>assert_false( xsdbool( lv_definition CS `IMPLEMENTATION` ) ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = `A5` act = ls_form-format ).
    cl_abap_unit_assert=>assert_equals( exp = `No. {VBELN}` act = ls_form-t_element[ 1 ]-text ).
    cl_abap_unit_assert=>assert_true( xsdbool( field_index( path = `VBELN` kind = `VALUE` ) > 0 ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( field_index( path = `T_ITEMS` kind = `TABLE` ) > 0 ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( field_index( path = `ARKTX` kind = `COLUMN` ) > 0 ) ).
    " nothing can be created of it: the printout shows the placeholders
    cl_abap_unit_assert=>assert_true(
        xsdbool( CAST /z2ui5/cl_pdf_editor( mo_test->app( ) )->mv_preview CS `data:application/pdf;base64,` ) ).

    " the form is changed - a field of the class into the text - and Code
    " hands the class back: all of it, with the form of now in its get( )
    mo_test->event( val   = `SELECT`
                    t_arg = VALUE string_table( ( `0` ) ) ).
    mo_test->set_model( path = `/MS_EDIT/TEXT`
                        val  = `Delivery {VBELN}` ).
    mo_test->event( `CODE` ).
    cl_abap_unit_assert=>assert_initial( mo_test->messages( ) ).
    lo_app = CAST /z2ui5/cl_pdf_editor( mo_test->app( ) ).
    lv_code = lo_app->mv_code.
    cl_abap_unit_assert=>assert_true( xsdbool( lv_code CS `CLASS zcl_not_here DEFINITION PUBLIC FINAL CREATE PUBLIC.` ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( lv_code CS `    DATA t_items TYPE ty_t_item.` ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( lv_code CS |  METHOD read.\n    vbeln = `1`.\n  ENDMETHOD.| ) ).
    " the method of the class's own interface, once
    cl_abap_unit_assert=>assert_equals( exp = 1 act = count( val = lv_code sub = `METHOD zmy_if_pdf_data~get.` ) ).
    cl_abap_unit_assert=>assert_false( xsdbool( lv_code CS `No. {VBELN}` ) ).
    ls_read = zabaputil_cl_util_pdf_form=>parse( zabaputil_cl_util_pdf_source=>form_text( lv_code ) ).
    ls_form = lo_app->form( ).
    cl_abap_unit_assert=>assert_equals( exp = `Delivery {VBELN}` act = ls_read-t_element[ 1 ]-text ).
    cl_abap_unit_assert=>assert_equals( exp = ls_form-t_element act = ls_read-t_element ).
    " the call of this class
    cl_abap_unit_assert=>assert_true( xsdbool( lo_app->mv_call CS |DATA(lo_form) = NEW zcl_not_here( ).\n| ) ).

    " what comes out goes in again
    mo_test->event( `PASTE` ).
    mo_test->set_model( path = `/MV_PASTE`
                        val  = lv_code ).
    mo_test->event( `PASTE_OPEN` ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = `Delivery {VBELN}` act = ls_form-t_element[ 1 ]-text ).
    cl_abap_unit_assert=>assert_initial( mo_test->messages( ) ).
  ENDMETHOD.

  METHOD class_without_a_form.
    " a class that is nothing but its attributes yet: an empty form to
    " start on, its fields to click, and a class with a get( ) at the end
    DATA lv_class TYPE string.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA lt_field TYPE /z2ui5/cl_pdf_editor=>ty_t_field.
    DATA lv_code TYPE string.
    DATA ls_read TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    lv_class = |class zcl_new_form definition public.\n  public section.\n| &&
                     |    interfaces zmy_if_pdf_data.\n    data name type string.\nendclass.\n|.
    mo_test->event( `PASTE` ).
    mo_test->set_model( path = `/MV_PASTE`
                        val  = lv_class ).
    mo_test->event( `PASTE_OPEN` ).
    cl_abap_unit_assert=>assert_initial( mo_test->messages( ) ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_initial( ls_form-t_element ).
    cl_abap_unit_assert=>assert_equals( exp = `A4` act = ls_form-format ).
    lt_field = CAST /z2ui5/cl_pdf_editor( mo_test->app( ) )->mt_field.
    cl_abap_unit_assert=>assert_equals( exp = `NAME` act = lt_field[ 1 ]-path ).

    mo_test->event( `ADD_TEXT` ).
    lv_code = CAST /z2ui5/cl_pdf_editor( mo_test->app( ) )->code( ).
    cl_abap_unit_assert=>assert_true( xsdbool( lv_code CS |endclass.\n\nCLASS zcl_new_form IMPLEMENTATION.\n\n  METHOD zmy_if_pdf_data~get.| ) ).
    ls_read = zabaputil_cl_util_pdf_form=>parse( zabaputil_cl_util_pdf_source=>form_text( lv_code ) ).
    cl_abap_unit_assert=>assert_equals( exp = 1 act = lines( ls_read-t_element ) ).
  ENDMETHOD.

  METHOD class_for_a_form_alone.
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    DATA lv_code LIKE lo_app->mv_code.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    " no class in the editor: Export makes one whose attributes are the
    " fields the form names - and Import reads it back with those fields
    mo_test->set_model( path = `/MV_DEFINITION`
                        val  = `` ).
    mo_test->event( `NEW` ).
    mo_test->event( `ADD_TEXT` ).
    mo_test->set_model( path = `/MS_EDIT/TEXT`
                        val  = `Order {ORDER_ID} for {CUSTOMER-NAME}` ).
    mo_test->event( `CODE` ).
    lo_app = CAST /z2ui5/cl_pdf_editor( mo_test->app( ) ).
    lv_code = lo_app->mv_code.
    cl_abap_unit_assert=>assert_equals( exp = 0
                                        act = find( val = lv_code
                                                    sub = `CLASS zcl_my_form DEFINITION` ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( lv_code CS |    DATA order_id TYPE string.\n| ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( lv_code CS |    DATA customer TYPE ty_s_customer.\n| ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( lo_app->mv_call CS |lo_form->customer-name = `...`.\n| ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( mo_test->popup_xml( ) CS `There is no class in the editor` ) ).

    mo_test->event( `PASTE` ).
    mo_test->set_model( path = `/MV_PASTE`
                        val  = lv_code ).
    mo_test->event( `PASTE_OPEN` ).
    cl_abap_unit_assert=>assert_equals( exp = `PDF Form Editor: zcl_my_form` act = mo_test->model( `/MV_TITLE` ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( field_index( path = `ORDER_ID` kind = `VALUE` ) > 0 ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( field_index( path = `CUSTOMER-NAME` kind = `VALUE` ) > 0 ) ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = `Order {ORDER_ID} for {CUSTOMER-NAME}` act = ls_form-t_element[ 1 ]-text ).
  ENDMETHOD.

  METHOD every_sample_opens.
    " each sample of the menu: its class into the editor, its form on
    " screen, a printout, and a class to export that reads as the form
    DATA ls_sample TYPE /z2ui5/cl_pdf_samples=>ty_s_sample.
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA ls_sample_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA lv_view TYPE string.
    DATA ls_read TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    LOOP AT /z2ui5/cl_pdf_samples=>list( ) INTO ls_sample.
      mo_test->event( val   = `SAMPLE`
                      t_arg = VALUE string_table( ( ls_sample-id ) ) ).
      cl_abap_unit_assert=>assert_initial( act = mo_test->messages( )
                                           msg = ls_sample-id ).
      lo_app = CAST /z2ui5/cl_pdf_editor( mo_test->app( ) ).
      cl_abap_unit_assert=>assert_equals( exp = /z2ui5/cl_pdf_samples=>definition( ls_sample-id )
                                          act = lo_app->mv_definition
                                          msg = ls_sample-id ).
      ls_form = lo_app->form( ).
      ls_sample_form = /z2ui5/cl_pdf_samples=>form( ls_sample-id ).
      cl_abap_unit_assert=>assert_equals( exp = ls_sample_form-t_element
                                          act = ls_form-t_element
                                          msg = ls_sample-id ).
      cl_abap_unit_assert=>assert_not_initial( act = lo_app->mt_field
                                               msg = ls_sample-id ).
      cl_abap_unit_assert=>assert_true( act = xsdbool( lo_app->mv_preview CS `data:application/pdf;base64,` )
                                        msg = ls_sample-id ).
      " a drawn form is on the canvas, one that flows shows its printout
      lv_view = mo_test->view_xml( ).
      cl_abap_unit_assert=>assert_equals( exp = ls_sample_form-absolute
                                          act = xsdbool( lv_view CS `<z2ui5_cci:PdfDesigner` )
                                          msg = ls_sample-id ).
      ls_read = zabaputil_cl_util_pdf_form=>parse( zabaputil_cl_util_pdf_source=>form_text( lo_app->code( ) ) ).
      cl_abap_unit_assert=>assert_equals( exp = ls_form-t_element
                                          act = ls_read-t_element
                                          msg = ls_sample-id ).
    ENDLOOP.
  ENDMETHOD.

  METHOD export_warns_of_interface.
    " a class that does not name the interface of a form would not compile
    " with a get( ) of it: Export says so
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    DATA lv_popup TYPE string.
    lo_app = CAST /z2ui5/cl_pdf_editor( mo_test->app( ) ).
    mo_test->set_model( path = `/MV_DEFINITION`
                        val  = replace( val  = lo_app->mv_definition
                                        sub  = |    INTERFACES zabaputil_if_util_pdf_data.\n|
                                        with = `` ) ).
    mo_test->event( `CODE` ).
    lv_popup = mo_test->popup_xml( ).
    cl_abap_unit_assert=>assert_true( xsdbool( lv_popup CS `type="Warning"` ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( lv_popup CS `INTERFACES zabaputil_if_util_pdf_data.` ) ).
  ENDMETHOD.

  METHOD import_keeps_other_methods.
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    DATA lv_code TYPE string.
    " the implementation of an imported class is not on screen, and comes
    " back with the export: its other methods, around the new form - also
    " after the definition was changed in the editor
    mo_test->event( `PASTE` ).
    mo_test->set_model( path = `/MV_PASTE`
                        val  = a_class( ) ).
    mo_test->event( `PASTE_OPEN` ).
    lo_app = CAST /z2ui5/cl_pdf_editor( mo_test->app( ) ).
    mo_test->set_model( path = `/MV_DEFINITION`
                        val  = replace( val  = lo_app->mv_definition
                                        sub  = |    DATA vbeln   TYPE string.\n|
                                        with = |    DATA vbeln   TYPE string.\n    DATA added   TYPE i.\n| ) ).
    mo_test->event( `MODEL` ).
    lo_app = CAST /z2ui5/cl_pdf_editor( mo_test->app( ) ).
    lv_code = lo_app->code( ).
    cl_abap_unit_assert=>assert_true( xsdbool( lv_code CS |    DATA added   TYPE i.\n| ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( lv_code CS |  METHOD read.\n    vbeln = `1`.\n  ENDMETHOD.| ) ).
    cl_abap_unit_assert=>assert_equals( exp = 1 act = count( val = lv_code sub = `CLASS zcl_not_here IMPLEMENTATION.` ) ).
    cl_abap_unit_assert=>assert_equals( exp = 1 act = count( val = lv_code sub = `METHOD zmy_if_pdf_data~get.` ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( lo_app->call( ) CS |lo_form->added = 1.\n| ) ).

    " a sample afterwards is a class of its own: nothing of the import is left
    mo_test->event( val   = `SAMPLE`
                    t_arg = VALUE string_table( ( `LETTER` ) ) ).
    lv_code = CAST /z2ui5/cl_pdf_editor( mo_test->app( ) )->code( ).
    cl_abap_unit_assert=>assert_false( xsdbool( lv_code CS `METHOD read.` ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( lv_code CS `CLASS zcl_letter IMPLEMENTATION.` ) ).
  ENDMETHOD.


  METHOD barcode_and_image.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    " the two kinds of element a warehouse document needs
    mo_test->event( `NEW` ).
    mo_test->event( `ADD_BARCODE` ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = `BARCODE` act = ls_form-t_element[ 1 ]-type ).
    " the first value of the class is what it encodes
    cl_abap_unit_assert=>assert_equals( exp = `{VBELN}` act = ls_form-t_element[ 1 ]-text ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/BARCODE` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MS_SHOW/TEXT` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/HEIGHT` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `sap-icon://bar-code` act = mo_test->model( `/MT_LIST/0/ICON` ) ).

    mo_test->event( `ADD_IMAGE` ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = `IMAGE` act = ls_form-t_element[ 2 ]-type ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/IMAGE` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MS_SHOW/BYTES` ) ).
    " the view has the picker of a file
    cl_abap_unit_assert=>assert_true( xsdbool( mo_test->view_xml( ) CS `<z2ui5:FileUploader` ) ).
    " and the form prints: an image without bytes is left out
    cl_abap_unit_assert=>assert_initial( mo_test->messages( ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( mo_test->model( `/MV_PREVIEW` ) CS `data:application/pdf;base64,` ) ).
  ENDMETHOD.

  METHOD image_upload.
    " a PNG picked in the browser: its bytes into the form, a size that
    " keeps its proportions
    DATA lv_logo TYPE xstring.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA ls_image TYPE zabaputil_cl_util_pdf_form=>ty_s_element.
    lv_logo = /z2ui5/cl_pdf_samples=>logo( ).
    mo_test->event( `NEW` ).
    mo_test->event( `ADD_IMAGE` ).
    mo_test->set_model( path = `/MV_UPLOAD`
                        val  = |data:image/png;base64,{ zabaputil_cl_util_pdf_context=>conv_encode_x_base64( lv_logo ) }| ).
    mo_test->set_model( path = `/MV_UPLOAD_NAME`
                        val  = `logo.png` ).
    mo_test->event( `IMAGE_UPLOAD` ).
    cl_abap_unit_assert=>assert_initial( mo_test->messages( ) ).
    ls_form = form( ).
    ls_image = ls_form-t_element[ 1 ].
    cl_abap_unit_assert=>assert_equals( exp = lv_logo act = ls_image-image ).
    cl_abap_unit_assert=>assert_equals( exp = `logo.png` act = ls_image-name ).
    " 160 pixels at 96 per inch
    cl_abap_unit_assert=>assert_equals( exp = `42.33` act = |{ ls_image-w }| ).
    cl_abap_unit_assert=>assert_equals( exp = ls_image-w act = ls_image-h ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/BYTES` ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( mo_test->model( `/MS_EDIT/IMAGE_INFO` ) CS `PNG, 160 x 160 pixels` ) ).

    mo_test->event( `IMAGE_CLEAR` ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_initial( ls_form-t_element[ 1 ]-image ).
  ENDMETHOD.

  METHOD image_upload_refused.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    " a file that is no image: the user is told, the element stays as it was
    mo_test->event( `NEW` ).
    mo_test->event( `ADD_IMAGE` ).
    mo_test->set_model( path = `/MV_UPLOAD`
                        val  = `data:image/gif;base64,R0lGODlhAQABAAAAACw=` ).
    mo_test->set_model( path = `/MV_UPLOAD_NAME`
                        val  = `anim.gif` ).
    mo_test->event( `IMAGE_UPLOAD` ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_initial( ls_form-t_element[ 1 ]-image ).
    cl_abap_unit_assert=>assert_true( xsdbool( mo_test->response( ) CS `anim.gif` ) ).
  ENDMETHOD.

  METHOD unknown_placeholder.
    " a name the class does not have is marked in the list, in the
    " properties and in the export - and still prints as it is written
    DATA lv_index TYPE i.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA ls_element LIKE LINE OF ls_form-t_element.
    lv_index = 0.
    ls_form = form( ).
    LOOP AT ls_form-t_element INTO ls_element.
      IF ls_element-name = `Headline`.
        lv_index = sy-tabix - 1.
      ENDIF.
    ENDLOOP.
    mo_test->event( val   = `SELECT`
                    t_arg = VALUE string_table( ( |{ lv_index }| ) ) ).
    mo_test->set_model( path = `/MS_EDIT/TEXT`
                        val  = `Delivery note {VBELNX}` ).
    mo_test->event( `APPLY` ).
    cl_abap_unit_assert=>assert_equals( exp = `Warning` act = mo_test->model( |/MT_LIST/{ lv_index }/STATE| ) ).
    cl_abap_unit_assert=>assert_equals( exp = `VBELNX` act = mo_test->model( |/MT_LIST/{ lv_index }/STATUS| ) ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/UNKNOWN` ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( mo_test->model( `/MV_UNKNOWN` ) CS `VBELNX` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `None` act = mo_test->model( `/MT_LIST/0/STATE` ) ).
    mo_test->event( `CODE` ).
    cl_abap_unit_assert=>assert_true( xsdbool( mo_test->model( `/MV_UNKNOWN_ALL` ) CS `{VBELNX}` ) ).
  ENDMETHOD.

  METHOD flow_to_canvas_places.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA ls_headline TYPE zabaputil_cl_util_pdf_form=>ty_s_element.
    DATA ls_table TYPE zabaputil_cl_util_pdf_form=>ty_s_element.
    " the flow sample on the canvas: every element where the flow put it,
    " the spaces gone - the headline below the address window, the table
    " below the headline
    mo_test->set_model( path = `/MS_HEAD/ABSOLUTE`
                        val  = abap_true ).
    mo_test->event( `LAYOUT` ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = 0 act = first_of( zabaputil_cl_util_pdf_form=>cs_type-spacer ) ).
    ls_headline = ls_form-t_element[ name = `Headline` ].
    ls_table = ls_form-t_element[ first_of( zabaputil_cl_util_pdf_form=>cs_type-table ) ].
    cl_abap_unit_assert=>assert_true( xsdbool( ls_headline-y > 85 ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( ls_table-y > ls_headline-y + ls_headline-h ) ).
    cl_abap_unit_assert=>assert_equals( exp = 170 act = ls_table-w ).
    " and back: the flow follows the page from the top
    mo_test->set_model( path = `/MS_HEAD/ABSOLUTE`
                        val  = abap_false ).
    mo_test->event( `LAYOUT` ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_false( ls_form-absolute ).
  ENDMETHOD.

  METHOD definition_is_checked.
    " a definition that is not closed is said so above the code
    DATA lv_definition TYPE string.
    lv_definition = CAST /z2ui5/cl_pdf_editor( mo_test->app( ) )->mv_definition.
    mo_test->set_model( path = `/MV_TAB`
                        val  = `CLASS` ).
    mo_test->event( `TAB` ).
    cl_abap_unit_assert=>assert_false( xsdbool( mo_test->view_xml( ) CS `type="Error"` ) ).
    mo_test->set_model( path = `/MV_DEFINITION`
                        val  = replace( val  = lv_definition
                                        sub  = `ENDCLASS.`
                                        with = `` ) ).
    mo_test->event( `MODEL` ).
    " the strip is drawn again with the view, as an error
    cl_abap_unit_assert=>assert_true( xsdbool( mo_test->view_xml( ) CS `ENDCLASS. is missing` ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( mo_test->view_xml( ) CS `type="Error"` ) ).
  ENDMETHOD.

  METHOD export_for_702.
    DATA lv_call TYPE string.
    " the call for a release before 7.40: no NEW, no VALUE, a work area
    mo_test->event( `CODE` ).
    lv_call = CAST /z2ui5/cl_pdf_editor( mo_test->app( ) )->mv_call_classic.
    cl_abap_unit_assert=>assert_true( xsdbool( lv_call CS `CREATE OBJECT lo_form.` ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( lv_call CS `DATA ls_t_items LIKE LINE OF lo_form->t_items.` ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( lv_call CS `APPEND ls_t_items TO lo_form->t_items.` ) ).
    cl_abap_unit_assert=>assert_false( xsdbool( lv_call CS `NEW ` ) ).
    cl_abap_unit_assert=>assert_false( xsdbool( lv_call CS `VALUE #` ) ).
    cl_abap_unit_assert=>assert_false( xsdbool( lv_call CS `DATA(` ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( mo_test->popup_xml( ) CS `CALL_COPY_CLASSIC` ) ).
    mo_test->event( `CALL_COPY_CLASSIC` ).
    cl_abap_unit_assert=>assert_true( xsdbool( mo_test->response( ) CS `CREATE OBJECT lo_form` ) ).
  ENDMETHOD.

  METHOD draft_is_stored.
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    DATA lo_fresh TYPE REF TO /z2ui5/cl_ui5_test.
    " after a change the class goes into the storage of the browser
    mo_test->event( `ADD_TEXT` ).
    cl_abap_unit_assert=>assert_true( xsdbool( mo_test->response( ) CS `STORE_DATA` ) ).
    lo_app = CAST /z2ui5/cl_pdf_editor( mo_test->app( ) ).
    cl_abap_unit_assert=>assert_equals( exp = lo_app->code( ) act = lo_app->ms_draft-value ).
    cl_abap_unit_assert=>assert_equals( exp = `local` act = lo_app->ms_draft-type ).
    " the first view reads the draft, a view drawn again does not
    lo_fresh = /z2ui5/cl_ui5_test=>start( NEW /z2ui5/cl_pdf_editor( ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( lo_fresh->view_xml( ) CS `<z2ui5:Storage` ) ).
    cl_abap_unit_assert=>assert_false( xsdbool( mo_test->view_xml( ) CS `<z2ui5:Storage` ) ).
  ENDMETHOD.

  METHOD draft_comes_back.
    " the storage hands the class of the last session over: it is opened
    mo_test->event( val   = `DRAFT`
                    t_arg = VALUE string_table( ( a_class( ) ) ) ).
    cl_abap_unit_assert=>assert_equals( exp = `PDF Form Editor: zcl_not_here` act = mo_test->model( `/MV_TITLE` ) ).
    cl_abap_unit_assert=>assert_equals( exp = 1 act = lines( mo_test->messages( ) ) ).
    " what is no form changes nothing
    mo_test->event( val   = `DRAFT`
                    t_arg = VALUE string_table( ( `no class at all` ) ) ).
    cl_abap_unit_assert=>assert_equals( exp = `PDF Form Editor: zcl_not_here` act = mo_test->model( `/MV_TITLE` ) ).
  ENDMETHOD.

  METHOD text_conditions_and_more.
    " a text printed only with a field filled, with markup, a bookmark
    DATA lv_text TYPE i.
    DATA ls_now1 TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA ls_element TYPE zabaputil_cl_util_pdf_form=>ty_s_element.
    lv_text = first_of( zabaputil_cl_util_pdf_form=>cs_type-text ).
    mo_test->event( val   = `SELECT`
                    t_arg = VALUE string_table( ( |{ lv_text - 1 }| ) ) ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/CONDITION` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/MARKUP` ) ).
    mo_test->set_model( path = `/MS_EDIT/CONDITION`
                        val  = ` VBELN ` ).
    mo_test->set_model( path = `/MS_EDIT/MARKUP`
                        val  = abap_true ).
    mo_test->set_model( path = `/MS_EDIT/BOOKMARK`
                        val  = 1 ).
    mo_test->set_model( path = `/MS_EDIT/ALIGN`
                        val  = `J` ).
    mo_test->event( `APPLY` ).
    ls_now1 = form( ).
    ls_element = ls_now1-t_element[ lv_text ].
    cl_abap_unit_assert=>assert_equals( exp = `VBELN` act = ls_element-condition ).
    cl_abap_unit_assert=>assert_true( ls_element-markup ).
    cl_abap_unit_assert=>assert_equals( exp = 1 act = ls_element-bookmark ).
    cl_abap_unit_assert=>assert_equals( exp = `J` act = ls_element-align ).
    cl_abap_unit_assert=>assert_true( xsdbool( mo_test->model( |/MT_LIST/{ lv_text - 1 }/INFO| ) CS `if VBELN` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `None` act = mo_test->model( |/MT_LIST/{ lv_text - 1 }/STATE| ) ).

    " a field the class does not have is marked as the placeholders are
    mo_test->set_model( path = `/MS_EDIT/CONDITION`
                        val  = `!NOPE` ).
    mo_test->event( `APPLY` ).
    cl_abap_unit_assert=>assert_equals( exp = `Warning` act = mo_test->model( |/MT_LIST/{ lv_text - 1 }/STATE| ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( mo_test->model( |/MT_LIST/{ lv_text - 1 }/STATUS| ) CS `condition !NOPE` ) ).
    cl_abap_unit_assert=>assert_initial( mo_test->messages( ) ).
  ENDMETHOD.

  METHOD barcode_symbology.
    DATA ls_now2 TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA ls_now3 TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    mo_test->event( `NEW` ).
    mo_test->event( `ADD_BARCODE` ).
    " Code 128 is what a barcode without a symbology is
    cl_abap_unit_assert=>assert_equals( exp = `CODE128` act = mo_test->model( `/MS_EDIT/SYMBOLOGY` ) ).
    mo_test->set_model( path = `/MS_EDIT/SYMBOLOGY`
                        val  = `QR` ).
    mo_test->set_model( path = `/MS_EDIT/TEXT`
                        val  = `https://abap2ui5.github.io` ).
    mo_test->event( `APPLY` ).
    ls_now2 = form( ).
    cl_abap_unit_assert=>assert_equals( exp = `QR` act = ls_now2-t_element[ 1 ]-symbology ).
    cl_abap_unit_assert=>assert_true( xsdbool( mo_test->model( `/MT_LIST/0/INFO` ) CS `QR` ) ).
    cl_abap_unit_assert=>assert_initial( mo_test->messages( ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( mo_test->model( `/MV_PREVIEW` ) CS `data:application/pdf;base64,` ) ).
    mo_test->set_model( path = `/MS_EDIT/SYMBOLOGY`
                        val  = `CODE128` ).
    mo_test->event( `APPLY` ).
    ls_now3 = form( ).
    cl_abap_unit_assert=>assert_initial( ls_now3-t_element[ 1 ]-symbology ).
  ENDMETHOD.

  METHOD table_sums_and_lines.
    DATA lv_table TYPE i.
    DATA ls_now4 TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA ls_options TYPE zabaputil_cl_util_pdf_layout=>ty_s_table_options.
    lv_table = first_of( zabaputil_cl_util_pdf_form=>cs_type-table ).
    mo_test->event( val   = `SELECT`
                    t_arg = VALUE string_table( ( |{ lv_table - 1 }| ) ) ).
    cl_abap_unit_assert=>assert_equals( exp = `GRID` act = mo_test->model( `/MS_EDIT/BORDER` ) ).
    mo_test->set_model( path = `/MS_EDIT/SUM`
                        val  = `lfimg, lfimg posnr` ).
    mo_test->set_model( path = `/MS_EDIT/BORDER`
                        val  = `ROWS` ).
    mo_test->set_model( path = `/MS_EDIT/ZEBRA`
                        val  = `F2F2F2` ).
    mo_test->set_model( path = `/MS_EDIT/CARRY`
                        val  = abap_true ).
    mo_test->event( `APPLY` ).
    ls_now4 = form( ).
    ls_options = ls_now4-t_element[ lv_table ]-options.
    cl_abap_unit_assert=>assert_equals( exp = VALUE string_table( ( `LFIMG` ) ( `POSNR` ) ) act = ls_options-t_sum ).
    cl_abap_unit_assert=>assert_equals( exp = `ROWS` act = ls_options-border ).
    cl_abap_unit_assert=>assert_equals( exp = `F2F2F2` act = ls_options-zebra ).
    cl_abap_unit_assert=>assert_true( ls_options-carry ).
    cl_abap_unit_assert=>assert_equals( exp = `LFIMG, POSNR` act = mo_test->model( `/MS_EDIT/SUM` ) ).
    cl_abap_unit_assert=>assert_initial( mo_test->messages( ) ).
  ENDMETHOD.

  METHOD block_per_row.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    " a block element takes the first table of the class; a text in it
    " names the components of a row
    mo_test->event( `NEW` ).
    mo_test->event( `ADD_REPEAT` ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = `REPEAT` act = ls_form-t_element[ 1 ]-type ).
    cl_abap_unit_assert=>assert_equals( exp = `T_ITEMS` act = ls_form-t_element[ 1 ]-source ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/ROWS` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MS_SHOW/BLOCK` ) ).
    mo_test->event( `ADD_TEXT` ).
    mo_test->set_model( path = `/MS_EDIT/TEXT`
                        val  = `{POSNR} {ARKTX}` ).
    mo_test->set_model( path = `/MS_EDIT/BLOCK`
                        val  = ls_form-t_element[ 1 ]-name ).
    mo_test->event( `APPLY` ).
    " the components of the row are no unknown names
    cl_abap_unit_assert=>assert_equals( exp = `None` act = mo_test->model( `/MT_LIST/1/STATE` ) ).
    cl_abap_unit_assert=>assert_initial( mo_test->messages( ) ).
    " a block nobody repeats is
    mo_test->set_model( path = `/MS_EDIT/BLOCK`
                        val  = `NOWHERE` ).
    mo_test->event( `APPLY` ).
    cl_abap_unit_assert=>assert_equals( exp = `Warning` act = mo_test->model( `/MT_LIST/1/STATE` ) ).
  ENDMETHOD.

  METHOD header_footer_areas.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA ls_read TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    mo_test->set_model( path = `/MS_HEAD/HEADER_LEFT`
                        val  = `{NAME}` ).
    mo_test->set_model( path = `/MS_HEAD/FOOTER_RIGHT`
                        val  = `{page} / {pages}` ).
    mo_test->set_model( path = `/MS_HEAD/FIRST_PAGE`
                        val  = abap_true ).
    mo_test->set_model( path = `/MS_HEAD/FIRST_HEADER_CENTER`
                        val  = `Delivery` ).
    mo_test->set_model( path = `/MS_HEAD/SPACE_AFTER`
                        val  = `2` ).
    mo_test->set_model( path = `/MS_HEAD/KEEP_LINES`
                        val  = 2 ).
    mo_test->event( `APPLY` ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = `{NAME}` act = ls_form-header_area-left ).
    cl_abap_unit_assert=>assert_equals( exp = `{page} / {pages}` act = ls_form-footer_area-right ).
    cl_abap_unit_assert=>assert_true( ls_form-first_page ).
    cl_abap_unit_assert=>assert_equals( exp = `Delivery` act = ls_form-header_first-center ).
    cl_abap_unit_assert=>assert_equals( exp = 2 act = ls_form-space_after ).
    cl_abap_unit_assert=>assert_equals( exp = 2 act = ls_form-keep_lines ).
    cl_abap_unit_assert=>assert_initial( mo_test->messages( ) ).
    " the export reads them again
    ls_read = zabaputil_cl_util_pdf_form=>parse( zabaputil_cl_util_pdf_source=>form_text(
                        CAST /z2ui5/cl_pdf_editor( mo_test->app( ) )->code( ) ) ).
    cl_abap_unit_assert=>assert_equals( exp = `Delivery` act = ls_read-header_first-center ).
  ENDMETHOD.

  METHOD field_with_a_format.
    DATA lv_text TYPE i.
    DATA lv_field TYPE i.
    DATA ls_now5 TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    lv_text = first_of( zabaputil_cl_util_pdf_form=>cs_type-text ).
    mo_test->event( val   = `SELECT`
                    t_arg = VALUE string_table( ( |{ lv_text - 1 }| ) ) ).
    mo_test->set_model( path = `/MS_EDIT/TEXT`
                        val  = `Shipped: ` ).
    mo_test->event( `APPLY` ).
    " the format is chosen above the list of the fields
    mo_test->set_model( path = `/MV_TAB`
                        val  = `FIELDS` ).
    mo_test->event( `TAB` ).
    mo_test->set_model( path = `/MV_FIELD_FORMAT`
                        val  = `date` ).
    lv_field = field_index( path = `VBELN`
                                  kind = `VALUE` ).
    mo_test->event( val   = `FIELD`
                    t_arg = VALUE string_table( ( |{ lv_field - 1 }| ) ) ).
    ls_now5 = form( ).
    cl_abap_unit_assert=>assert_equals( exp = `Shipped: {VBELN:date}` act = ls_now5-t_element[ lv_text ]-text ).
  ENDMETHOD.

  METHOD background_and_font.
    " a PDF as the background of every page; a file that is none is refused
    DATA lv_letterhead TYPE xstring.
    DATA ls_now6 TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA ls_now7 TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA ls_now8 TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA ls_now9 TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    lv_letterhead = zabaputil_cl_util_pdf_form=>render( zabaputil_cl_util_pdf_form=>new_form( ) ).
    mo_test->set_model( path = `/MV_UPLOAD`
                        val  = |data:application/pdf;base64,{ zabaputil_cl_util_pdf_context=>conv_encode_x_base64( lv_letterhead ) }| ).
    mo_test->set_model( path = `/MV_UPLOAD_NAME`
                        val  = `letterhead.pdf` ).
    mo_test->event( `BACKGROUND_UPLOAD` ).
    cl_abap_unit_assert=>assert_initial( mo_test->messages( ) ).
    ls_now6 = form( ).
    cl_abap_unit_assert=>assert_equals( exp = lv_letterhead act = ls_now6-background ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_HEAD/HAS_BACKGROUND` ) ).
    cl_abap_unit_assert=>assert_true( xsdbool( mo_test->model( `/MV_PREVIEW` ) CS `data:application/pdf;base64,` ) ).

    mo_test->set_model( path = `/MV_UPLOAD`
                        val  = `data:font/ttf;base64,AAEC` ).
    mo_test->set_model( path = `/MV_UPLOAD_NAME`
                        val  = `broken.ttf` ).
    mo_test->event( `FONT_UPLOAD` ).
    cl_abap_unit_assert=>assert_equals( exp = 1 act = lines( mo_test->messages( ) ) ).
    ls_now7 = form( ).
    cl_abap_unit_assert=>assert_initial( ls_now7-fallback_font ).

    mo_test->event( `BACKGROUND_CLEAR` ).
    ls_now8 = form( ).
    cl_abap_unit_assert=>assert_initial( ls_now8-background ).
    " and what is not on screen survives a roundtrip of something else
    mo_test->event( `APPLY` ).
    ls_now9 = form( ).
    cl_abap_unit_assert=>assert_initial( ls_now9-background ).
  ENDMETHOD.

  METHOD archive_and_e_invoice.
    DATA ls_now10 TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    " PDF/A without a font of its own is refused when it prints, and the
    " export shows how an e-invoice is attached
    mo_test->set_model( path = `/MS_HEAD/PDFA`
                        val  = abap_true ).
    mo_test->event( `APPLY` ).
    ls_now10 = form( ).
    cl_abap_unit_assert=>assert_true( ls_now10-pdfa ).
    mo_test->event( `CODE` ).
    cl_abap_unit_assert=>assert_true( xsdbool( mo_test->model( `/MV_CALL` ) CS `attach_invoice( lv_invoice_xml )` ) ).
    cl_abap_unit_assert=>assert_false( xsdbool( mo_test->model( `/MV_CALL_CLASSIC` ) CS `attach_invoice` ) ).
  ENDMETHOD.

  METHOD canvas_symbology_and_block.
    " what the canvas draws a QR code and a block with, and what it moves
    DATA lv_row TYPE i.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA ls_barcode TYPE zabaputil_cl_util_pdf_form=>ty_s_element.
    mo_test->event( val   = `SAMPLE`
                    t_arg = VALUE string_table( ( `DELIVERY_CANVAS` ) ) ).
    mo_test->event( `ADD_BARCODE` ).
    mo_test->set_model( path = `/MS_EDIT/SYMBOLOGY`
                        val  = `QR` ).
    mo_test->set_model( path = `/MS_EDIT/BLOCK`
                        val  = `ROW` ).
    mo_test->set_model( path = `/MS_EDIT/ANGLE`
                        val  = `30` ).
    mo_test->event( `APPLY` ).
    lv_row = first_of( zabaputil_cl_util_pdf_form=>cs_type-barcode ) - 1.
    cl_abap_unit_assert=>assert_equals( exp = `QR` act = mo_test->model( |/MT_DESIGN/{ lv_row }/SYMBOLOGY| ) ).
    cl_abap_unit_assert=>assert_equals( exp = `ROW` act = mo_test->model( |/MT_DESIGN/{ lv_row }/BLOCK| ) ).
    cl_abap_unit_assert=>assert_equals( exp = `30.00` act = mo_test->model( |/MT_DESIGN/{ lv_row }/ANGLE| ) ).

    " moved on the canvas: the place changes, the symbology stays
    mo_test->set_model( path = |/MT_DESIGN/{ lv_row }/X|
                        val  = `120` ).
    mo_test->event( `DESIGN` ).
    ls_form = form( ).
    ls_barcode = ls_form-t_element[ lv_row + 1 ].
    cl_abap_unit_assert=>assert_equals( exp = 120 act = ls_barcode-x ).
    cl_abap_unit_assert=>assert_equals( exp = `QR` act = ls_barcode-symbology ).
    cl_abap_unit_assert=>assert_equals( exp = `ROW` act = ls_barcode-block ).
    cl_abap_unit_assert=>assert_equals( exp = 30 act = ls_barcode-angle ).
  ENDMETHOD.

  METHOD html_element.
    " a text that is HTML: its source in the properties, what it says on
    " its row of the list
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    mo_test->event( `NEW` ).
    mo_test->event( `ADD_HTML` ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = 1 act = lines( ls_form-t_element ) ).
    cl_abap_unit_assert=>assert_equals( exp = zabaputil_cl_util_pdf_form=>cs_type-html act = ls_form-t_element[ 1 ]-type ).
    cl_abap_unit_assert=>assert_true( xsdbool( ls_form-t_element[ 1 ]-text CS `<h2>Heading</h2>` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `sap-icon://source-code` act = mo_test->model( `/MT_LIST/0/ICON` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `Heading` act = mo_test->model( `/MT_LIST/0/INFO` ) ).
    " its properties: the source, a font, an alignment, a direction - no
    " markup of the layout, no bookmark
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/HTML` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MS_SHOW/TEXT` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/FONT` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/ALIGN` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/RTL` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/COLOR` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MS_SHOW/MARKUP` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MS_SHOW/POSITION` ) ).
    " and the form prints
    cl_abap_unit_assert=>assert_true( xsdbool( mo_test->model( `/MV_PREVIEW` ) CS `data:application/pdf;base64,` ) ).

    " what is typed is the element
    mo_test->set_model( path = `/MS_EDIT/TEXT`
                        val  = `<p>Hello <b>world</b></p><p>second</p>` ).
    mo_test->set_model( path = `/MS_EDIT/RTL`
                        val  = abap_true ).
    mo_test->event( `APPLY` ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = `<p>Hello <b>world</b></p><p>second</p>` act = ls_form-t_element[ 1 ]-text ).
    cl_abap_unit_assert=>assert_true( ls_form-t_element[ 1 ]-options-rtl ).
    cl_abap_unit_assert=>assert_equals( exp = `Hello world` act = mo_test->model( `/MT_LIST/0/INFO` ) ).
    " an element without a text says so
    mo_test->set_model( path = `/MS_EDIT/TEXT`
                        val  = `<p></p>` ).
    mo_test->event( `APPLY` ).
    cl_abap_unit_assert=>assert_equals( exp = `HTML - empty` act = mo_test->model( `/MT_LIST/0/INFO` ) ).
  ENDMETHOD.

  METHOD html_takes_a_field.
    " a field of the class goes into the HTML as into a text, and one the
    " class does not have is reported for it
    DATA lv_field TYPE i.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    mo_test->event( `ADD_HTML` ).
    mo_test->set_model( path = `/MS_EDIT/TEXT`
                        val  = `<p>To: ` ).
    mo_test->set_model( path = `/MV_TAB`
                        val  = `FIELDS` ).
    mo_test->event( `TAB` ).
    lv_field = field_index( path = `ADDRESS-CITY`
                            kind = `VALUE` ).
    mo_test->event( val   = `FIELD`
                    t_arg = VALUE string_table( ( |{ lv_field - 1 }| ) ) ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = `<p>To: {ADDRESS-CITY}`
                                        act = ls_form-t_element[ first_of( zabaputil_cl_util_pdf_form=>cs_type-html ) ]-text ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MS_SHOW/UNKNOWN` ) ).
    mo_test->set_model( path = `/MS_EDIT/TEXT`
                        val  = `<p>{NOT_THERE}</p>` ).
    mo_test->event( `APPLY` ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/UNKNOWN` ) ).
  ENDMETHOD.

  METHOD html_on_the_canvas.
    " the canvas has no HTML: it is given a text that says what the HTML
    " says, in the box of the element - and what comes back of it is the
    " place and the size, never the text
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA lv_html TYPE string.
    mo_test->event( val   = `SAMPLE`
                    t_arg = VALUE string_table( ( `DELIVERY_CANVAS` ) ) ).
    mo_test->event( `NEW` ).
    mo_test->event( `ADD_HTML` ).
    ls_form = form( ).
    lv_html = ls_form-t_element[ 1 ]-text.
    cl_abap_unit_assert=>assert_equals( exp = 120 act = ls_form-t_element[ 1 ]-w ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/POSITION` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/WIDTH` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `TEXT` act = mo_test->model( `/MT_DESIGN/0/TYPE` ) ).
    cl_abap_unit_assert=>assert_equals( exp = |Heading\nA paragraph with a bold and an italic word.\none\ntwo|
                                        act = mo_test->model( `/MT_DESIGN/0/TEXT` ) ).

    " dragged and sized on the canvas
    mo_test->set_model( path = `/MT_DESIGN/0/X`
                        val  = 35 ).
    mo_test->set_model( path = `/MT_DESIGN/0/W`
                        val  = 90 ).
    mo_test->set_model( path = `/MT_DESIGN/0/TEXT`
                        val  = `typed on the canvas` ).
    mo_test->event( `DESIGN` ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = zabaputil_cl_util_pdf_form=>cs_type-html act = ls_form-t_element[ 1 ]-type ).
    cl_abap_unit_assert=>assert_equals( exp = lv_html act = ls_form-t_element[ 1 ]-text ).
    cl_abap_unit_assert=>assert_equals( exp = 35 act = ls_form-t_element[ 1 ]-x ).
    cl_abap_unit_assert=>assert_equals( exp = 90 act = ls_form-t_element[ 1 ]-w ).
    " a text next to it is still a text the canvas can change
    mo_test->event( `ADD_TEXT` ).
    mo_test->set_model( path = `/MT_DESIGN/1/TEXT`
                        val  = `typed on the canvas` ).
    mo_test->event( `DESIGN` ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = `typed on the canvas` act = ls_form-t_element[ 2 ]-text ).
    cl_abap_unit_assert=>assert_equals( exp = lv_html act = ls_form-t_element[ 1 ]-text ).
  ENDMETHOD.

  METHOD right_to_left.
    " a form from right to left, and a table of its own direction
    DATA lv_before TYPE string.
    DATA lv_table TYPE i.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    lv_before = mo_test->model( `/MV_PREVIEW` ).
    mo_test->set_model( path = `/MS_HEAD/RTL`
                        val  = abap_true ).
    mo_test->event( `APPLY` ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_true( ls_form-rtl ).
    cl_abap_unit_assert=>assert_differs( exp = lv_before act = mo_test->model( `/MV_PREVIEW` ) ).
    " it is part of what Export shows
    cl_abap_unit_assert=>assert_true( xsdbool( zabaputil_cl_util_pdf_form=>stringify( ls_form ) CS `<RTL>X</RTL>` ) ).
    mo_test->set_model( path = `/MS_HEAD/RTL`
                        val  = abap_false ).
    mo_test->event( `APPLY` ).
    cl_abap_unit_assert=>assert_false( form( )-rtl ).

    " one table alone
    lv_table = first_of( zabaputil_cl_util_pdf_form=>cs_type-table ).
    mo_test->event( val   = `SELECT`
                    t_arg = VALUE string_table( ( |{ lv_table - 1 }| ) ) ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/RTL` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MS_EDIT/RTL` ) ).
    mo_test->set_model( path = `/MS_EDIT/RTL`
                        val  = abap_true ).
    mo_test->event( `APPLY` ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_true( ls_form-t_element[ lv_table ]-options-rtl ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_EDIT/RTL` ) ).
    " a text has no direction of its own
    mo_test->event( val   = `SELECT`
                    t_arg = VALUE string_table( ( |{ first_of( zabaputil_cl_util_pdf_form=>cs_type-text ) - 1 }| ) ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MS_SHOW/RTL` ) ).
  ENDMETHOD.

ENDCLASS.
