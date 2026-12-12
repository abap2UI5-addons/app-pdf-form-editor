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
    DATA temp1 TYPE REF TO /z2ui5/cl_pdf_editor.
    CREATE OBJECT temp1 TYPE /z2ui5/cl_pdf_editor.
    mo_test = /z2ui5/cl_ui5_test=>start( temp1 ).
    mo_test->set_model( path = `/MV_TAB`
                        val  = `ELEMENTS` ).
    mo_test->event( `TAB` ).
  ENDMETHOD.

  METHOD form.
    " the instance of the last roundtrip - an older reference is a dead one
    DATA temp2 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp2 ?= mo_test->app( ).
    result = temp2->form( ).
  ENDMETHOD.

  METHOD element.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    ls_form = form( ).
    FIELD-SYMBOLS <temp3> LIKE LINE OF ls_form-t_element.
    DATA temp4 LIKE sy-tabix.
    temp4 = sy-tabix.
    READ TABLE ls_form-t_element INDEX index ASSIGNING <temp3>.
    sy-tabix = temp4.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    result = <temp3>.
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
    DATA temp5 TYPE string_table.
    CLEAR temp5.
    INSERT `2` INTO TABLE temp5.
    mo_test->event( val   = `SELECT`
                    t_arg = temp5 ).
    DATA temp7 TYPE string_table.
    CLEAR temp7.
    INSERT `0` INTO TABLE temp7.
    mo_test->event( val   = `DELETE`
                    t_arg = temp7 ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = lines( ls_before-t_element ) - 1 act = lines( ls_form-t_element ) ).
    FIELD-SYMBOLS <temp9> LIKE LINE OF ls_before-t_element.
    DATA temp10 LIKE sy-tabix.
    temp10 = sy-tabix.
    READ TABLE ls_before-t_element INDEX 2 ASSIGNING <temp9>.
    sy-tabix = temp10.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    FIELD-SYMBOLS <temp1> LIKE LINE OF ls_form-t_element.
    DATA temp2 LIKE sy-tabix.
    temp2 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp1>.
    sy-tabix = temp2.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = <temp9> act = <temp1> ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MT_LIST/1/SELECTED` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MT_LIST/0/SELECTED` ) ).
    " every row has its bin and its copy
    DATA temp1 TYPE xsdboolean.
    temp1 = boolc( mo_test->view_xml( ) CS `sap-icon://delete` ).
    cl_abap_unit_assert=>assert_true( temp1 ).
    DATA temp3 TYPE xsdboolean.
    temp3 = boolc( mo_test->view_xml( ) CS `<CustomListItem` ).
    cl_abap_unit_assert=>assert_true( temp3 ).
    " a row that is not there
    DATA temp11 TYPE string_table.
    CLEAR temp11.
    INSERT `99` INTO TABLE temp11.
    mo_test->event( val   = `DELETE`
                    t_arg = temp11 ).
    cl_abap_unit_assert=>assert_equals( exp = lines( ls_form-t_element ) act = lines( form( )-t_element ) ).
  ENDMETHOD.

  METHOD duplicate_an_element.
    DATA ls_before TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA ls_copy LIKE LINE OF ls_form-t_element.
    ls_before = form( ).
    DATA temp13 TYPE string_table.
    CLEAR temp13.
    INSERT `1` INTO TABLE temp13.
    mo_test->event( val   = `DUPLICATE`
                    t_arg = temp13 ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = lines( ls_before-t_element ) + 1 act = lines( ls_form-t_element ) ).
    " behind what it was made of, with its name - and selected
    FIELD-SYMBOLS <temp15> LIKE LINE OF ls_before-t_element.
    DATA temp16 LIKE sy-tabix.
    temp16 = sy-tabix.
    READ TABLE ls_before-t_element INDEX 2 ASSIGNING <temp15>.
    sy-tabix = temp16.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    ls_copy = <temp15>.
    ls_copy-name = |{ ls_copy-name } copy|.
    FIELD-SYMBOLS <temp17> LIKE LINE OF ls_form-t_element.
    DATA temp18 LIKE sy-tabix.
    temp18 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 3 ASSIGNING <temp17>.
    sy-tabix = temp18.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = ls_copy act = <temp17> ).
    FIELD-SYMBOLS <temp19> LIKE LINE OF ls_before-t_element.
    DATA temp20 LIKE sy-tabix.
    temp20 = sy-tabix.
    READ TABLE ls_before-t_element INDEX 3 ASSIGNING <temp19>.
    sy-tabix = temp20.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    FIELD-SYMBOLS <temp3> LIKE LINE OF ls_form-t_element.
    DATA temp4 LIKE sy-tabix.
    temp4 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 4 ASSIGNING <temp3>.
    sy-tabix = temp4.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = <temp19> act = <temp3> ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MT_LIST/2/SELECTED` ) ).

    " the key copies the selected element; on a canvas a copy stands apart
    mo_test->set_model( path = `/MS_HEAD/ABSOLUTE`
                        val  = abap_true ).
    mo_test->event( `LAYOUT` ).
    ls_before = form( ).
    mo_test->event( `DUPLICATE_KEY` ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = lines( ls_before-t_element ) + 1 act = lines( ls_form-t_element ) ).
    FIELD-SYMBOLS <temp21> LIKE LINE OF ls_before-t_element.
    DATA temp22 LIKE sy-tabix.
    temp22 = sy-tabix.
    READ TABLE ls_before-t_element INDEX 1 ASSIGNING <temp21>.
    sy-tabix = temp22.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    FIELD-SYMBOLS <temp5> LIKE LINE OF ls_form-t_element.
    DATA temp6 LIKE sy-tabix.
    temp6 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 2 ASSIGNING <temp5>.
    sy-tabix = temp6.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = <temp21>-x + 5 act = <temp5>-x ).
    FIELD-SYMBOLS <temp23> LIKE LINE OF ls_before-t_element.
    DATA temp24 LIKE sy-tabix.
    temp24 = sy-tabix.
    READ TABLE ls_before-t_element INDEX 1 ASSIGNING <temp23>.
    sy-tabix = temp24.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    FIELD-SYMBOLS <temp7> LIKE LINE OF ls_form-t_element.
    DATA temp8 LIKE sy-tabix.
    temp8 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 2 ASSIGNING <temp7>.
    sy-tabix = temp8.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = <temp23>-y + 5 act = <temp7>-y ).
  ENDMETHOD.

  METHOD drag_a_row.
    DATA ls_before TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    ls_before = form( ).
    " the first row behind the third
    DATA temp25 TYPE string_table.
    CLEAR temp25.
    INSERT `0` INTO TABLE temp25.
    INSERT `2` INTO TABLE temp25.
    INSERT `After` INTO TABLE temp25.
    mo_test->event( val   = `MOVE`
                    t_arg = temp25 ).
    ls_form = form( ).
    FIELD-SYMBOLS <temp27> LIKE LINE OF ls_before-t_element.
    DATA temp28 LIKE sy-tabix.
    temp28 = sy-tabix.
    READ TABLE ls_before-t_element INDEX 2 ASSIGNING <temp27>.
    sy-tabix = temp28.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    FIELD-SYMBOLS <temp9> LIKE LINE OF ls_form-t_element.
    DATA temp10 LIKE sy-tabix.
    temp10 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp9>.
    sy-tabix = temp10.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = <temp27> act = <temp9> ).
    FIELD-SYMBOLS <temp29> LIKE LINE OF ls_before-t_element.
    DATA temp30 LIKE sy-tabix.
    temp30 = sy-tabix.
    READ TABLE ls_before-t_element INDEX 3 ASSIGNING <temp29>.
    sy-tabix = temp30.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    FIELD-SYMBOLS <temp11> LIKE LINE OF ls_form-t_element.
    DATA temp12 LIKE sy-tabix.
    temp12 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 2 ASSIGNING <temp11>.
    sy-tabix = temp12.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = <temp29> act = <temp11> ).
    FIELD-SYMBOLS <temp31> LIKE LINE OF ls_before-t_element.
    DATA temp32 LIKE sy-tabix.
    temp32 = sy-tabix.
    READ TABLE ls_before-t_element INDEX 1 ASSIGNING <temp31>.
    sy-tabix = temp32.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    FIELD-SYMBOLS <temp13> LIKE LINE OF ls_form-t_element.
    DATA temp14 LIKE sy-tabix.
    temp14 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 3 ASSIGNING <temp13>.
    sy-tabix = temp14.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = <temp31> act = <temp13> ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MT_LIST/2/SELECTED` ) ).
    " and back to the top: before the first
    DATA temp33 TYPE string_table.
    CLEAR temp33.
    INSERT `2` INTO TABLE temp33.
    INSERT `0` INTO TABLE temp33.
    INSERT `Before` INTO TABLE temp33.
    mo_test->event( val   = `MOVE`
                    t_arg = temp33 ).
    cl_abap_unit_assert=>assert_equals( exp = ls_before-t_element act = form( )-t_element ).
    " onto itself is no move
    DATA temp35 TYPE string_table.
    CLEAR temp35.
    INSERT `1` INTO TABLE temp35.
    INSERT `1` INTO TABLE temp35.
    INSERT `After` INTO TABLE temp35.
    mo_test->event( val   = `MOVE`
                    t_arg = temp35 ).
    cl_abap_unit_assert=>assert_equals( exp = ls_before-t_element act = form( )-t_element ).
    DATA temp4 TYPE xsdboolean.
    temp4 = boolc( mo_test->view_xml( ) CS `<dnd:DragDropInfo` ).
    cl_abap_unit_assert=>assert_true( temp4 ).
  ENDMETHOD.

  METHOD undo_and_redo.
    DATA ls_before TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA ls_after TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    ls_before = form( ).
    " a selection is no step
    DATA temp37 TYPE string_table.
    CLEAR temp37.
    INSERT `3` INTO TABLE temp37.
    mo_test->event( val   = `SELECT`
                    t_arg = temp37 ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MV_CAN_UNDO` ) ).

    DATA temp39 TYPE string_table.
    CLEAR temp39.
    INSERT `3` INTO TABLE temp39.
    mo_test->event( val   = `DELETE`
                    t_arg = temp39 ).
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
    DATA temp5 TYPE xsdboolean.
    temp5 = boolc( mo_test->view_xml( ) CS `<core:HTML` ).
    cl_abap_unit_assert=>assert_true( temp5 ).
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
    FIELD-SYMBOLS <temp41> LIKE LINE OF ls_before-t_element.
    DATA temp42 LIKE sy-tabix.
    temp42 = sy-tabix.
    READ TABLE ls_before-t_element INDEX 1 ASSIGNING <temp41>.
    sy-tabix = temp42.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = <temp41>-name act = mo_test->model( `/MS_EDIT/NAME` ) ).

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
    DATA temp43 TYPE string_table.
    CLEAR temp43.
    INSERT /z2ui5/cl_pdf_samples=>cs_id-delivery INTO TABLE temp43.
    mo_test->event( val   = `SAMPLE`
                    t_arg = temp43 ).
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
    DATA temp6 TYPE xsdboolean.
    temp6 = boolc( lv_view CS `Position and size` ).
    cl_abap_unit_assert=>assert_true( temp6 ).
    DATA temp7 TYPE xsdboolean.
    temp7 = boolc( lv_view CS `Header and footer` ).
    cl_abap_unit_assert=>assert_true( temp7 ).

    mo_test->set_model( path = `/MV_PANE`
                        val  = `FORM` ).
    mo_test->event( `PANE` ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MS_PANE/ELEMENT` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_PANE/FORM` ) ).

    " an element that is selected or added shows its properties
    DATA temp45 TYPE string_table.
    CLEAR temp45.
    INSERT `1` INTO TABLE temp45.
    mo_test->event( val   = `SELECT`
                    t_arg = temp45 ).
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
    DATA temp47 TYPE string_table.
    CLEAR temp47.
    DATA temp15 LIKE LINE OF temp47.
    temp15 = |{ lv_text - 1 }|.
    INSERT temp15 INTO TABLE temp47.
    mo_test->event( val   = `SELECT`
                    t_arg = temp47 ).
    " the palette opens next to the field
    DATA temp49 TYPE string_table.
    CLEAR temp49.
    INSERT `COLOR` INTO TABLE temp49.
    mo_test->event( val   = `COLOR_PICK`
                    t_arg = temp49 ).
    DATA temp8 TYPE xsdboolean.
    temp8 = boolc( mo_test->popover_xml( ) CS `<ColorPalette` ).
    cl_abap_unit_assert=>assert_true( temp8 ).
    DATA temp9 TYPE xsdboolean.
    temp9 = boolc( mo_test->view_xml( ) CS `id="color_color"` ).
    cl_abap_unit_assert=>assert_true( temp9 ).

    " a colour as the palette says it, as the picker says it, and none
    DATA temp51 TYPE string_table.
    CLEAR temp51.
    INSERT `COLOR` INTO TABLE temp51.
    INSERT `#c00000` INTO TABLE temp51.
    mo_test->event( val   = `COLOR_SET`
                    t_arg = temp51 ).
    cl_abap_unit_assert=>assert_equals( exp = `C00000` act = element( lv_text )-color ).
    cl_abap_unit_assert=>assert_equals( exp = `C00000` act = mo_test->model( `/MS_EDIT/COLOR` ) ).
    DATA temp53 TYPE string_table.
    CLEAR temp53.
    INSERT `COLOR` INTO TABLE temp53.
    INSERT `rgb(0, 112, 242)` INTO TABLE temp53.
    mo_test->event( val   = `COLOR_SET`
                    t_arg = temp53 ).
    cl_abap_unit_assert=>assert_equals( exp = `0070F2` act = element( lv_text )-color ).
    DATA temp55 TYPE string_table.
    CLEAR temp55.
    INSERT `COLOR` INTO TABLE temp55.
    INSERT `#abc` INTO TABLE temp55.
    mo_test->event( val   = `COLOR_SET`
                    t_arg = temp55 ).
    cl_abap_unit_assert=>assert_equals( exp = `AABBCC` act = element( lv_text )-color ).
    " what is no colour changes nothing
    DATA temp57 TYPE string_table.
    CLEAR temp57.
    INSERT `COLOR` INTO TABLE temp57.
    INSERT `gold` INTO TABLE temp57.
    mo_test->event( val   = `COLOR_SET`
                    t_arg = temp57 ).
    cl_abap_unit_assert=>assert_equals( exp = `AABBCC` act = element( lv_text )-color ).
    DATA temp59 TYPE string_table.
    CLEAR temp59.
    INSERT `COLOR` INTO TABLE temp59.
    mo_test->event( val   = `COLOR_SET`
                    t_arg = temp59 ).
    cl_abap_unit_assert=>assert_initial( element( lv_text )-color ).
    " the picked colour prints
    cl_abap_unit_assert=>assert_initial( mo_test->messages( ) ).
  ENDMETHOD.

  METHOD keys_are_bound.
    DATA lo_fresh TYPE REF TO /z2ui5/cl_ui5_test.
    DATA lv_response TYPE string.
    " on the class the keys are the code editor's
    DATA temp61 TYPE REF TO /z2ui5/cl_pdf_editor.
    CREATE OBJECT temp61 TYPE /z2ui5/cl_pdf_editor.
    lo_fresh = /z2ui5/cl_ui5_test=>start( temp61 ).
    DATA temp10 TYPE xsdboolean.
    temp10 = boolc( lo_fresh->response( ) CS `KEYBOARD_SHORTCUT` ).
    cl_abap_unit_assert=>assert_false( temp10 ).
    " with the elements on screen they are the form's
    lo_fresh->set_model( path = `/MV_TAB`
                         val  = `ELEMENTS` ).
    lo_fresh->event( `TAB` ).
    lv_response = lo_fresh->response( ).
    DATA temp11 TYPE xsdboolean.
    temp11 = boolc( lv_response CS `KEYBOARD_SHORTCUT` ).
    cl_abap_unit_assert=>assert_true( temp11 ).
    DATA temp12 TYPE xsdboolean.
    temp12 = boolc( lv_response CS `UNDO_KEY` ).
    cl_abap_unit_assert=>assert_true( temp12 ).
    DATA temp13 TYPE xsdboolean.
    temp13 = boolc( lv_response CS `DUPLICATE_KEY` ).
    cl_abap_unit_assert=>assert_true( temp13 ).
    " once, not with every roundtrip
    lo_fresh->event( `ADD_TEXT` ).
    DATA temp14 TYPE xsdboolean.
    temp14 = boolc( lo_fresh->response( ) CS `KEYBOARD_SHORTCUT` ).
    cl_abap_unit_assert=>assert_false( temp14 ).
    " a dialog has a text of its own: the keys are free while it is open
    lo_fresh->event( `PASTE` ).
    lv_response = lo_fresh->response( ).
    DATA temp15 TYPE xsdboolean.
    temp15 = boolc( lv_response CS `KEYBOARD_SHORTCUT` ).
    cl_abap_unit_assert=>assert_true( temp15 ).
    DATA temp16 TYPE xsdboolean.
    temp16 = boolc( lv_response CS `UNDO_KEY` ).
    cl_abap_unit_assert=>assert_false( temp16 ).
    lo_fresh->event( `POPUP_CLOSED` ).
    DATA temp17 TYPE xsdboolean.
    temp17 = boolc( lo_fresh->response( ) CS `UNDO_KEY` ).
    cl_abap_unit_assert=>assert_true( temp17 ).
  ENDMETHOD.

  METHOD samples_with_a_printout.
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    DATA lv_first TYPE string.
    " the dialog lists every sample and prints the selected one
    mo_test->event( `SAMPLES` ).
    DATA temp62 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp62 ?= mo_test->app( ).
    lo_app = temp62.
    cl_abap_unit_assert=>assert_equals( exp = lines( /z2ui5/cl_pdf_samples=>list( ) ) act = lines( lo_app->mt_gallery ) ).
    cl_abap_unit_assert=>assert_equals( exp = 18 act = lines( lo_app->mt_gallery ) ).
    DATA temp18 TYPE xsdboolean.
    temp18 = boolc( mo_test->popup_xml( ) CS `SAMPLE_OPEN` ).
    cl_abap_unit_assert=>assert_true( temp18 ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MT_GALLERY/0/SELECTED` ) ).
    lv_first = mo_test->model( `/MV_GALLERY` ).
    DATA temp19 TYPE xsdboolean.
    temp19 = boolc( lv_first CS `src="data:application/pdf;base64,JVBERi0x` ).
    cl_abap_unit_assert=>assert_true( temp19 ).

    " another one: another printout, and nothing of the form on screen changes
    DATA temp63 TYPE string_table.
    CLEAR temp63.
    INSERT `1` INTO TABLE temp63.
    mo_test->event( val   = `SAMPLE_PICK`
                    t_arg = temp63 ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MT_GALLERY/0/SELECTED` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MT_GALLERY/1/SELECTED` ) ).
    cl_abap_unit_assert=>assert_differs( exp = lv_first act = mo_test->model( `/MV_GALLERY` ) ).
    cl_abap_unit_assert=>assert_equals( exp = /z2ui5/cl_pdf_samples=>form( /z2ui5/cl_pdf_samples=>cs_id-delivery )-t_element
                                        act = form( )-t_element ).

    " Open takes it
    DATA temp65 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp65 ?= mo_test->app( ).
    lo_app = temp65.
    FIELD-SYMBOLS <temp66> LIKE LINE OF lo_app->mt_gallery.
    DATA temp67 LIKE sy-tabix.
    temp67 = sy-tabix.
    READ TABLE lo_app->mt_gallery INDEX 2 ASSIGNING <temp66>.
    sy-tabix = temp67.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    lv_first = <temp66>-id.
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
    DATA temp68 TYPE string_table.
    CLEAR temp68.
    DATA temp16 LIKE LINE OF temp68.
    temp16 = |{ lv_text - 1 }|.
    INSERT temp16 INTO TABLE temp68.
    mo_test->event( val   = `SELECT`
                    t_arg = temp68 ).
    " a text is offered the values of the class
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/INSERT` ) ).
    DATA temp70 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp70 ?= mo_test->app( ).
    lo_app = temp70.
    cl_abap_unit_assert=>assert_not_initial( lo_app->mt_insert ).
    FIELD-SYMBOLS <temp71> LIKE LINE OF lo_app->mt_insert.
    DATA temp72 LIKE sy-tabix.
    temp72 = sy-tabix.
    READ TABLE lo_app->mt_insert INDEX 2 ASSIGNING <temp71>.
    sy-tabix = temp72.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    lv_path = <temp71>-path.
    FIELD-SYMBOLS <temp73> LIKE LINE OF lo_app->mt_insert.
    DATA temp74 LIKE sy-tabix.
    temp74 = sy-tabix.
    READ TABLE lo_app->mt_insert INDEX 2 ASSIGNING <temp73>.
    sy-tabix = temp74.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = zabaputil_cl_util_pdf_form=>cs_field_kind-value
                                        act = <temp73>-kind ).
    lv_before = element( lv_text )-text.
    DATA temp75 TYPE string_table.
    CLEAR temp75.
    INSERT `1` INTO TABLE temp75.
    mo_test->event( val   = `FIELD_INSERT`
                    t_arg = temp75 ).
    cl_abap_unit_assert=>assert_equals( exp = |{ lv_before }\{{ lv_path }\}| act = element( lv_text )-text ).
    DATA temp20 TYPE xsdboolean.
    temp20 = boolc( mo_test->view_xml( ) CS `FIELD_INSERT` ).
    cl_abap_unit_assert=>assert_true( temp20 ).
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
    DATA temp77 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp77 ?= mo_test->app( ).
    lo_app = temp77.
    DATA temp21 TYPE xsdboolean.
    DATA temp1 LIKE sy-subrc.
    READ TABLE lo_app->mt_insert WITH KEY kind = zabaputil_cl_util_pdf_form=>cs_field_kind-column TRANSPORTING NO FIELDS.
    temp1 = sy-subrc.
    temp21 = boolc( temp1 = 0 ).
    cl_abap_unit_assert=>assert_true( temp21 ).
  ENDMETHOD.

  METHOD several_rows_at_once.
    DATA ls_before TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    ls_before = form( ).
    " the list with a box on every row
    DATA temp22 TYPE xsdboolean.
    temp22 = boolc( mo_test->view_xml( ) CS `SingleSelectMaster` ).
    cl_abap_unit_assert=>assert_true( temp22 ).
    mo_test->set_model( path = `/MV_MULTI`
                        val  = abap_true ).
    mo_test->event( `MULTI` ).
    DATA temp23 TYPE xsdboolean.
    temp23 = boolc( mo_test->view_xml( ) CS `MultiSelect` ).
    cl_abap_unit_assert=>assert_true( temp23 ).
    DATA temp24 TYPE xsdboolean.
    temp24 = boolc( mo_test->view_xml( ) CS `MULTI_DELETE` ).
    cl_abap_unit_assert=>assert_true( temp24 ).

    " two ticked rows are duplicated: each copy behind its element
    mo_test->set_model( path = `/MT_LIST/0/MARK`
                        val  = abap_true ).
    mo_test->set_model( path = `/MT_LIST/2/MARK`
                        val  = abap_true ).
    " a click on a row shows its properties and keeps the ticks
    DATA temp78 TYPE string_table.
    CLEAR temp78.
    INSERT `4` INTO TABLE temp78.
    mo_test->event( val   = `SELECT`
                    t_arg = temp78 ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MT_LIST/2/MARK` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MT_LIST/1/MARK` ) ).
    mo_test->event( `MULTI_DUPLICATE` ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = lines( ls_before-t_element ) + 2 act = lines( ls_form-t_element ) ).
    FIELD-SYMBOLS <temp80> LIKE LINE OF ls_before-t_element.
    DATA temp81 LIKE sy-tabix.
    temp81 = sy-tabix.
    READ TABLE ls_before-t_element INDEX 1 ASSIGNING <temp80>.
    sy-tabix = temp81.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    FIELD-SYMBOLS <temp17> LIKE LINE OF ls_form-t_element.
    DATA temp18 LIKE sy-tabix.
    temp18 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 2 ASSIGNING <temp17>.
    sy-tabix = temp18.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = |{ <temp80>-name } copy| act = <temp17>-name ).
    FIELD-SYMBOLS <temp82> LIKE LINE OF ls_before-t_element.
    DATA temp83 LIKE sy-tabix.
    temp83 = sy-tabix.
    READ TABLE ls_before-t_element INDEX 3 ASSIGNING <temp82>.
    sy-tabix = temp83.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    FIELD-SYMBOLS <temp19> LIKE LINE OF ls_form-t_element.
    DATA temp20 LIKE sy-tabix.
    temp20 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 5 ASSIGNING <temp19>.
    sy-tabix = temp20.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = |{ <temp82>-name } copy| act = <temp19>-name ).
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
    DATA temp84 TYPE string_table.
    CLEAR temp84.
    INSERT `1` INTO TABLE temp84.
    mo_test->event( val   = `SELECT`
                    t_arg = temp84 ).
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
    FIELD-SYMBOLS <temp86> LIKE LINE OF ls_form-t_element.
    DATA temp87 LIKE sy-tabix.
    temp87 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp86>.
    sy-tabix = temp87.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = ls_copied act = <temp86> ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MT_LIST/0/SELECTED` ) ).
    " and once more, behind it
    mo_test->event( `PASTE_ELEMENTS` ).
    cl_abap_unit_assert=>assert_equals( exp = 2 act = lines( form( )-t_element ) ).
  ENDMETHOD.

  METHOD placeholder_is_declared.
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    DATA lv_text TYPE i.
    lv_text = first_of( zabaputil_cl_util_pdf_form=>cs_type-text ).
    DATA temp88 TYPE string_table.
    CLEAR temp88.
    DATA temp21 LIKE LINE OF temp88.
    temp21 = |{ lv_text - 1 }|.
    INSERT temp21 INTO TABLE temp88.
    mo_test->event( val   = `SELECT`
                    t_arg = temp88 ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MS_SHOW/DECLARE` ) ).
    " two placeholders the class does not have, one of them with a format
    mo_test->set_model( path = `/MS_EDIT/TEXT`
                        val  = `Route {ROUTE}, {FREIGHT:amount:WAERS} and {ROUTE}` ).
    mo_test->event( `APPLY` ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/UNKNOWN` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/DECLARE` ) ).

    mo_test->event( `DECLARE` ).
    DATA temp90 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp90 ?= mo_test->app( ).
    lo_app = temp90.
    cl_abap_unit_assert=>assert_equals( exp = 1 act = count( val = lo_app->mv_definition sub = `    DATA route TYPE string.` ) ).
    DATA temp25 TYPE xsdboolean.
    temp25 = boolc( lo_app->mv_definition CS `    DATA freight TYPE string.` ).
    cl_abap_unit_assert=>assert_true( temp25 ).
    " still the definition of a class, with the attributes in its public section
    cl_abap_unit_assert=>assert_initial( zabaputil_cl_util_pdf_source=>check( lo_app->mv_definition ) ).
    DATA temp26 TYPE xsdboolean.
    temp26 = boolc( field_index( path = `ROUTE`
kind = zabaputil_cl_util_pdf_form=>cs_field_kind-value ) > 0 ).
    cl_abap_unit_assert=>assert_true( temp26 ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MS_SHOW/DECLARE` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `None` act = mo_test->model( |/MT_LIST/{ lv_text - 1 }/STATE| ) ).
  ENDMETHOD.

  METHOD canvas_click_selects.
    DATA lv_name TYPE string.
    " a drawn form: the canvas says which row was clicked, counted from 0
    DATA temp91 TYPE string_table.
    CLEAR temp91.
    INSERT /z2ui5/cl_pdf_samples=>cs_id-delivery_canvas INTO TABLE temp91.
    mo_test->event( val   = `SAMPLE`
                    t_arg = temp91 ).
    DATA temp27 TYPE xsdboolean.
    temp27 = boolc( mo_test->view_xml( ) CS `CANVAS_SELECT` ).
    cl_abap_unit_assert=>assert_true( temp27 ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MT_LIST/0/SELECTED` ) ).
    lv_name = element( 4 )-name.
    DATA temp93 TYPE string_table.
    CLEAR temp93.
    INSERT `3` INTO TABLE temp93.
    mo_test->event( val   = `CANVAS_SELECT`
                    t_arg = temp93 ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MT_LIST/3/SELECTED` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MT_LIST/0/SELECTED` ) ).
    cl_abap_unit_assert=>assert_equals( exp = lv_name act = mo_test->model( `/MS_EDIT/NAME` ) ).
    " and the canvas is told which row the list has selected
    cl_abap_unit_assert=>assert_equals( exp = `3` act = mo_test->model( `/MV_CANVAS_ROW` ) ).
    DATA temp95 TYPE string_table.
    CLEAR temp95.
    INSERT `5` INTO TABLE temp95.
    mo_test->event( val   = `SELECT`
                    t_arg = temp95 ).
    cl_abap_unit_assert=>assert_equals( exp = `5` act = mo_test->model( `/MV_CANVAS_ROW` ) ).
    DATA temp97 TYPE string_table.
    CLEAR temp97.
    INSERT `3` INTO TABLE temp97.
    mo_test->event( val   = `CANVAS_SELECT`
                    t_arg = temp97 ).
    " a selection is no step, and no draft
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MV_CAN_UNDO` ) ).
    DATA temp28 TYPE xsdboolean.
    temp28 = boolc( mo_test->response( ) CS `STORE_DATA` ).
    cl_abap_unit_assert=>assert_false( temp28 ).

    " what was dragged comes with the click: the rows first, then the selection
    mo_test->set_model( path = `/MT_DESIGN/1/Y`
                        val  = `123.00` ).
    DATA temp99 TYPE string_table.
    CLEAR temp99.
    INSERT `1` INTO TABLE temp99.
    mo_test->event( val   = `CANVAS_SELECT`
                    t_arg = temp99 ).
    cl_abap_unit_assert=>assert_equals( exp = 123 act = element( 2 )-y ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MT_LIST/1/SELECTED` ) ).
    " a row that is not there selects nothing else
    DATA temp101 TYPE string_table.
    CLEAR temp101.
    INSERT `99` INTO TABLE temp101.
    mo_test->event( val   = `CANVAS_SELECT`
                    t_arg = temp101 ).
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
    DATA temp103 TYPE string_table.
    CLEAR temp103.
    DATA temp22 LIKE LINE OF temp103.
    temp22 = |{ lv_text - 1 }|.
    INSERT temp22 INTO TABLE temp103.
    mo_test->event( val   = `HIDE`
                    t_arg = temp103 ).
    cl_abap_unit_assert=>assert_true( element( lv_text )-hidden ).
    cl_abap_unit_assert=>assert_equals( exp = `sap-icon://hide` act = mo_test->model( |/MT_LIST/{ lv_text - 1 }/EYE| ) ).
    DATA temp29 TYPE xsdboolean.
    temp29 = boolc( mo_test->model( |/MT_LIST/{ lv_text - 1 }/INFO| ) CS `(hidden)` ).
    cl_abap_unit_assert=>assert_true( temp29 ).
    lv_hidden = mo_test->model( `/MV_PREVIEW` ).
    cl_abap_unit_assert=>assert_differs( exp = lv_before act = lv_hidden ).
    " the form says so, and so does the class that is exported
    DATA temp105 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp105 ?= mo_test->app( ).
    lo_app = temp105.
    DATA temp30 TYPE xsdboolean.
    temp30 = boolc( lo_app->code( ) CS `<HIDDEN>` ).
    cl_abap_unit_assert=>assert_true( temp30 ).

    " once more, and it is printed again; both are steps of the history
    DATA temp106 TYPE string_table.
    CLEAR temp106.
    DATA temp23 LIKE LINE OF temp106.
    temp23 = |{ lv_text - 1 }|.
    INSERT temp23 INTO TABLE temp106.
    mo_test->event( val   = `HIDE`
                    t_arg = temp106 ).
    cl_abap_unit_assert=>assert_false( element( lv_text )-hidden ).
    cl_abap_unit_assert=>assert_equals( exp = lv_before act = mo_test->model( `/MV_PREVIEW` ) ).
    mo_test->event( `UNDO` ).
    cl_abap_unit_assert=>assert_true( element( lv_text )-hidden ).
  ENDMETHOD.

  METHOD hidden_on_the_canvas.
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    DATA ls_before TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA temp108 TYPE string_table.
    CLEAR temp108.
    INSERT /z2ui5/cl_pdf_samples=>cs_id-delivery_canvas INTO TABLE temp108.
    mo_test->event( val   = `SAMPLE`
                    t_arg = temp108 ).
    ls_before = form( ).
    DATA temp110 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp110 ?= mo_test->app( ).
    lo_app = temp110.
    cl_abap_unit_assert=>assert_equals( exp = lines( ls_before-t_element ) act = lines( lo_app->mt_design ) ).

    " the canvas is not given what is hidden - the second and the last element
    DATA temp111 TYPE string_table.
    CLEAR temp111.
    INSERT `1` INTO TABLE temp111.
    mo_test->event( val   = `HIDE`
                    t_arg = temp111 ).
    DATA temp113 TYPE string_table.
    CLEAR temp113.
    DATA temp24 LIKE LINE OF temp113.
    temp24 = |{ lines( ls_before-t_element ) - 1 }|.
    INSERT temp24 INTO TABLE temp113.
    mo_test->event( val   = `HIDE`
                    t_arg = temp113 ).
    DATA temp115 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp115 ?= mo_test->app( ).
    lo_app = temp115.
    cl_abap_unit_assert=>assert_equals( exp = lines( ls_before-t_element ) - 2 act = lines( lo_app->mt_design ) ).
    FIELD-SYMBOLS <temp116> LIKE LINE OF lo_app->mt_design.
    DATA temp117 LIKE sy-tabix.
    temp117 = sy-tabix.
    READ TABLE lo_app->mt_design INDEX 2 ASSIGNING <temp116>.
    sy-tabix = temp117.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `3` act = <temp116>-id ).

    " a drag on the canvas: every element is still there, at its place
    mo_test->set_model( path = `/MT_DESIGN/1/Y`
                        val  = `123.00` ).
    mo_test->event( `DESIGN` ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = lines( ls_before-t_element ) act = lines( ls_form-t_element ) ).
    FIELD-SYMBOLS <temp118> LIKE LINE OF ls_form-t_element.
    DATA temp119 LIKE sy-tabix.
    temp119 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 3 ASSIGNING <temp118>.
    sy-tabix = temp119.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = 123 act = <temp118>-y ).
    FIELD-SYMBOLS <temp120> LIKE LINE OF ls_form-t_element.
    DATA temp121 LIKE sy-tabix.
    temp121 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 2 ASSIGNING <temp120>.
    sy-tabix = temp121.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_true( <temp120>-hidden ).
    FIELD-SYMBOLS <temp122> LIKE LINE OF ls_before-t_element.
    DATA temp123 LIKE sy-tabix.
    temp123 = sy-tabix.
    READ TABLE ls_before-t_element INDEX 2 ASSIGNING <temp122>.
    sy-tabix = temp123.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    FIELD-SYMBOLS <temp25> LIKE LINE OF ls_form-t_element.
    DATA temp26 LIKE sy-tabix.
    temp26 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 2 ASSIGNING <temp25>.
    sy-tabix = temp26.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = <temp122>-name act = <temp25>-name ).
    FIELD-SYMBOLS <temp124> LIKE LINE OF ls_form-t_element.
    DATA temp125 LIKE sy-tabix.
    temp125 = sy-tabix.
    READ TABLE ls_form-t_element INDEX lines( ls_form-t_element ) ASSIGNING <temp124>.
    sy-tabix = temp125.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_true( <temp124>-hidden ).
    FIELD-SYMBOLS <temp126> LIKE LINE OF ls_before-t_element.
    DATA temp127 LIKE sy-tabix.
    temp127 = sy-tabix.
    READ TABLE ls_before-t_element INDEX 1 ASSIGNING <temp126>.
    sy-tabix = temp127.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    FIELD-SYMBOLS <temp27> LIKE LINE OF ls_form-t_element.
    DATA temp28 LIKE sy-tabix.
    temp28 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp27>.
    sy-tabix = temp28.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = <temp126> act = <temp27> ).

    " a hidden element that is selected is no row of the canvas
    DATA temp128 TYPE string_table.
    CLEAR temp128.
    INSERT `1` INTO TABLE temp128.
    mo_test->event( val   = `SELECT`
                    t_arg = temp128 ).
    cl_abap_unit_assert=>assert_equals( exp = `-1` act = mo_test->model( `/MV_CANVAS_ROW` ) ).
    DATA temp130 TYPE string_table.
    CLEAR temp130.
    INSERT `2` INTO TABLE temp130.
    mo_test->event( val   = `SELECT`
                    t_arg = temp130 ).
    cl_abap_unit_assert=>assert_equals( exp = `1` act = mo_test->model( `/MV_CANVAS_ROW` ) ).

    " a click on the second element of the canvas is the third of the form
    DATA temp132 TYPE string_table.
    CLEAR temp132.
    INSERT `1` INTO TABLE temp132.
    mo_test->event( val   = `CANVAS_SELECT`
                    t_arg = temp132 ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MT_LIST/2/SELECTED` ) ).

    " an element removed on the canvas is gone, a hidden one is not
    DATA temp134 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp134 ?= mo_test->app( ).
    lo_app = temp134.
    DATA temp135 TYPE /z2ui5/cl_pdf_editor=>ty_t_design.
    CLEAR temp135.
    FIELD-SYMBOLS <temp29> LIKE LINE OF lo_app->mt_design.
    DATA temp30 LIKE sy-tabix.
    temp30 = sy-tabix.
    READ TABLE lo_app->mt_design INDEX 1 ASSIGNING <temp29>.
    sy-tabix = temp30.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    INSERT <temp29> INTO TABLE temp135.
    mo_test->set_model( path = `/MT_DESIGN`
                        val  = temp135 ).
    mo_test->event( `DESIGN` ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = 3 act = lines( ls_form-t_element ) ).
    FIELD-SYMBOLS <temp137> LIKE LINE OF ls_form-t_element.
    DATA temp138 LIKE sy-tabix.
    temp138 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp137>.
    sy-tabix = temp138.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_false( <temp137>-hidden ).
    FIELD-SYMBOLS <temp139> LIKE LINE OF ls_form-t_element.
    DATA temp140 LIKE sy-tabix.
    temp140 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 2 ASSIGNING <temp139>.
    sy-tabix = temp140.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_true( <temp139>-hidden ).
    FIELD-SYMBOLS <temp141> LIKE LINE OF ls_form-t_element.
    DATA temp142 LIKE sy-tabix.
    temp142 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 3 ASSIGNING <temp141>.
    sy-tabix = temp142.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_true( <temp141>-hidden ).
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
    DATA temp143 TYPE string_table.
    CLEAR temp143.
    INSERT `3` INTO TABLE temp143.
    mo_test->event( val   = `SELECT`
                    t_arg = temp143 ).
    cl_abap_unit_assert=>assert_initial( mo_test->messages( ) ).
    cl_abap_unit_assert=>assert_equals( exp = lv_before act = mo_test->model( `/MV_PREVIEW` ) ).
    mo_test->event( `UNDO` ).
    DATA temp145 TYPE string_table.
    CLEAR temp145.
    INSERT `3` INTO TABLE temp145.
    mo_test->event( val   = `SELECT`
                    t_arg = temp145 ).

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
    DATA temp31 TYPE xsdboolean.
    temp31 = boolc( mo_test->model( `/MV_HEAD_INFO` ) CS `Page {page} of {pages}` ).
    cl_abap_unit_assert=>assert_true( temp31 ).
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
    DATA temp32 TYPE xsdboolean.
    temp32 = boolc( mo_test->popup_xml( ) CS `SAMPLE_APPLY` ).
    cl_abap_unit_assert=>assert_true( temp32 ).
    cl_abap_unit_assert=>assert_equals( exp = `VBELN` act = mo_test->model( `/MT_SAMPLE/0/PATH` ) ).

    " a value of the user's is what the printout and the canvas show
    mo_test->set_model( path = `/MT_SAMPLE/0/VALUE`
                        val  = `A very long delivery number` ).
    mo_test->event( `SAMPLE_APPLY` ).
    cl_abap_unit_assert=>assert_differs( exp = lv_before act = mo_test->model( `/MV_PREVIEW` ) ).
    DATA temp147 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp147 ?= mo_test->app( ).
    lo_app = temp147.
    FIELD-SYMBOLS <temp148> LIKE LINE OF lo_app->mt_value.
    DATA temp149 LIKE sy-tabix.
    temp149 = sy-tabix.
    READ TABLE lo_app->mt_value INDEX 1 ASSIGNING <temp148>.
    sy-tabix = temp149.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `A very long delivery number` act = <temp148>-value ).
    " it is no part of the form: no step of the history
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MV_CAN_UNDO` ) ).
    " and it stays over other events
    mo_test->event( `ADD_LINE` ).
    DATA temp150 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp150 ?= mo_test->app( ).
    lo_app = temp150.
    FIELD-SYMBOLS <temp151> LIKE LINE OF lo_app->mt_value.
    DATA temp152 LIKE sy-tabix.
    temp152 = sy-tabix.
    READ TABLE lo_app->mt_value INDEX 1 ASSIGNING <temp151>.
    sy-tabix = temp152.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `A very long delivery number` act = <temp151>-value ).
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
    DATA temp153 TYPE string_table.
    CLEAR temp153.
    DATA temp31 LIKE LINE OF temp153.
    temp31 = |{ lv_text - 1 }|.
    INSERT temp31 INTO TABLE temp153.
    mo_test->event( val   = `SELECT`
                    t_arg = temp153 ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MS_SHOW/REF` ) ).
    " an amount asks for the field of its currency
    mo_test->set_model( path = `/MV_FIELD_FORMAT`
                        val  = `amount` ).
    mo_test->event( `APPLY` ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/REF` ) ).
    DATA temp155 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp155 ?= mo_test->app( ).
    lo_app = temp155.
    FIELD-SYMBOLS <temp156> LIKE LINE OF lo_app->mt_insert.
    DATA temp157 LIKE sy-tabix.
    temp157 = sy-tabix.
    READ TABLE lo_app->mt_insert INDEX 1 ASSIGNING <temp156>.
    sy-tabix = temp157.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    lv_path = <temp156>-path.

    mo_test->set_model( path = `/MV_FIELD_REF`
                        val  = `WAERS` ).
    DATA temp158 TYPE string_table.
    CLEAR temp158.
    INSERT `0` INTO TABLE temp158.
    mo_test->event( val   = `FIELD_INSERT`
                    t_arg = temp158 ).
    DATA temp33 TYPE xsdboolean.
    temp33 = boolc( element( lv_text )-text CS |\{{ lv_path }:amount:WAERS\}| ).
    cl_abap_unit_assert=>assert_true( temp33 ).
    " without one it is a number
    mo_test->set_model( path = `/MV_FIELD_REF`
                        val  = `` ).
    DATA temp160 TYPE string_table.
    CLEAR temp160.
    INSERT `0` INTO TABLE temp160.
    mo_test->event( val   = `FIELD_INSERT`
                    t_arg = temp160 ).
    DATA temp34 TYPE xsdboolean.
    temp34 = boolc( element( lv_text )-text CS |\{{ lv_path }:number:2\}| ).
    cl_abap_unit_assert=>assert_true( temp34 ).
    " a date is a date
    mo_test->set_model( path = `/MV_FIELD_FORMAT`
                        val  = `date` ).
    DATA temp162 TYPE string_table.
    CLEAR temp162.
    INSERT `0` INTO TABLE temp162.
    mo_test->event( val   = `FIELD_INSERT`
                    t_arg = temp162 ).
    DATA temp35 TYPE xsdboolean.
    temp35 = boolc( element( lv_text )-text CS |\{{ lv_path }:date\}| ).
    cl_abap_unit_assert=>assert_true( temp35 ).
  ENDMETHOD.

  METHOD choices_of_a_condition.
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    DATA lv_block TYPE i.
    " a condition names a value or a table of the class
    DATA temp164 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp164 ?= mo_test->app( ).
    lo_app = temp164.
    DATA temp36 TYPE xsdboolean.
    DATA temp2 LIKE sy-subrc.
    DATA temp3 LIKE sy-subrc.
    DATA temp4 LIKE sy-tabix.
    temp3 = sy-subrc.
    temp4 = sy-tabix.
    READ TABLE lo_app->mt_choice_cond WITH KEY path = `VBELN` TRANSPORTING NO FIELDS.
    temp2 = sy-subrc.
    sy-subrc = temp3.
    sy-tabix = temp4.
    temp36 = boolc( temp2 = 0 ).
    cl_abap_unit_assert=>assert_true( temp36 ).
    DATA temp37 TYPE xsdboolean.
    DATA temp5 LIKE sy-subrc.
    DATA temp6 LIKE sy-subrc.
    DATA temp7 LIKE sy-tabix.
    temp6 = sy-subrc.
    temp7 = sy-tabix.
    READ TABLE lo_app->mt_choice_cond WITH KEY path = `T_ITEMS` TRANSPORTING NO FIELDS.
    temp5 = sy-subrc.
    sy-subrc = temp6.
    sy-tabix = temp7.
    temp37 = boolc( temp5 = 0 ).
    cl_abap_unit_assert=>assert_true( temp37 ).
    DATA temp38 TYPE xsdboolean.
    DATA temp8 LIKE sy-subrc.
    DATA temp9 LIKE sy-subrc.
    DATA temp10 LIKE sy-tabix.
    temp9 = sy-subrc.
    temp10 = sy-tabix.
    READ TABLE lo_app->mt_choice_cond WITH KEY path = `MATNR` TRANSPORTING NO FIELDS.
    temp8 = sy-subrc.
    sy-subrc = temp9.
    sy-tabix = temp10.
    temp38 = boolc( temp8 = 0 ).
    cl_abap_unit_assert=>assert_false( temp38 ).
    cl_abap_unit_assert=>assert_initial( lo_app->mt_choice_block ).
    DATA temp39 TYPE xsdboolean.
    temp39 = boolc( mo_test->view_xml( ) CS `<ComboBox` ).
    cl_abap_unit_assert=>assert_true( temp39 ).
    " and an element is in one of the blocks the form has
    mo_test->event( `ADD_REPEAT` ).
    lv_block = first_of( zabaputil_cl_util_pdf_form=>cs_type-repeat ).
    DATA temp165 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp165 ?= mo_test->app( ).
    lo_app = temp165.
    FIELD-SYMBOLS <temp166> LIKE LINE OF lo_app->mt_choice_block.
    DATA temp167 LIKE sy-tabix.
    temp167 = sy-tabix.
    READ TABLE lo_app->mt_choice_block INDEX 1 ASSIGNING <temp166>.
    sy-tabix = temp167.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = element( lv_block )-name act = <temp166>-path ).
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
    DATA temp168 TYPE string_table.
    CLEAR temp168.
    DATA temp32 LIKE LINE OF temp168.
    temp32 = |{ lv_block + 2 }|.
    INSERT temp32 INTO TABLE temp168.
    DATA temp33 LIKE LINE OF temp168.
    temp33 = |{ lv_block - 1 }|.
    INSERT temp33 INTO TABLE temp168.
    INSERT `On` INTO TABLE temp168.
    mo_test->event( val   = `MOVE`
                    t_arg = temp168 ).
    cl_abap_unit_assert=>assert_equals( exp = lv_name act = element( lv_block + 1 )-block ).
    cl_abap_unit_assert=>assert_equals( exp = lv_moved act = element( lv_block + 1 )-text ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( |/MT_LIST/{ lv_block }/INDENT| ) ).
    " onto anything else it lands behind it, and is in no block
    lv_moved = element( 1 )-name.
    DATA temp170 TYPE string_table.
    CLEAR temp170.
    INSERT `0` INTO TABLE temp170.
    DATA temp34 LIKE LINE OF temp170.
    temp34 = |{ lv_block + 2 }|.
    INSERT temp34 INTO TABLE temp170.
    INSERT `On` INTO TABLE temp170.
    mo_test->event( val   = `MOVE`
                    t_arg = temp170 ).
    cl_abap_unit_assert=>assert_equals( exp = lv_moved act = element( lv_block + 3 )-name ).
    cl_abap_unit_assert=>assert_initial( element( lv_block + 3 )-block ).
    DATA temp40 TYPE xsdboolean.
    temp40 = boolc( mo_test->view_xml( ) CS `OnOrBetween` ).
    cl_abap_unit_assert=>assert_true( temp40 ).
  ENDMETHOD.

  METHOD columns_in_the_pane.
    DATA lv_table TYPE i.
    DATA ls_before TYPE zabaputil_cl_util_pdf_form=>ty_s_element.
    DATA ls_after TYPE zabaputil_cl_util_pdf_form=>ty_s_element.
    lv_table = first_of( zabaputil_cl_util_pdf_form=>cs_type-table ).
    DATA temp172 TYPE string_table.
    CLEAR temp172.
    DATA temp35 LIKE LINE OF temp172.
    temp35 = |{ lv_table - 1 }|.
    INSERT temp35 INTO TABLE temp172.
    mo_test->event( val   = `SELECT`
                    t_arg = temp172 ).
    ls_before = element( lv_table ).
    " a column is dragged to its place
    DATA temp174 TYPE string_table.
    CLEAR temp174.
    INSERT `0` INTO TABLE temp174.
    INSERT `2` INTO TABLE temp174.
    INSERT `After` INTO TABLE temp174.
    mo_test->event( val   = `COLUMN_MOVE`
                    t_arg = temp174 ).
    ls_after = element( lv_table ).
    FIELD-SYMBOLS <temp176> LIKE LINE OF ls_before-t_column.
    DATA temp177 LIKE sy-tabix.
    temp177 = sy-tabix.
    READ TABLE ls_before-t_column INDEX 2 ASSIGNING <temp176>.
    sy-tabix = temp177.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    FIELD-SYMBOLS <temp36> LIKE LINE OF ls_after-t_column.
    DATA temp37 LIKE sy-tabix.
    temp37 = sy-tabix.
    READ TABLE ls_after-t_column INDEX 1 ASSIGNING <temp36>.
    sy-tabix = temp37.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = <temp176> act = <temp36> ).
    FIELD-SYMBOLS <temp178> LIKE LINE OF ls_before-t_column.
    DATA temp179 LIKE sy-tabix.
    temp179 = sy-tabix.
    READ TABLE ls_before-t_column INDEX 1 ASSIGNING <temp178>.
    sy-tabix = temp179.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    FIELD-SYMBOLS <temp38> LIKE LINE OF ls_after-t_column.
    DATA temp39 LIKE sy-tabix.
    temp39 = sy-tabix.
    READ TABLE ls_after-t_column INDEX 3 ASSIGNING <temp38>.
    sy-tabix = temp39.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = <temp178> act = <temp38> ).
    cl_abap_unit_assert=>assert_equals( exp = lines( ls_before-t_column ) act = lines( ls_after-t_column ) ).

    " its barcode is a dialog on that row of the columns
    DATA temp180 TYPE string_table.
    CLEAR temp180.
    INSERT `1` INTO TABLE temp180.
    mo_test->event( val   = `COLUMN_MORE`
                    t_arg = temp180 ).
    DATA temp41 TYPE xsdboolean.
    temp41 = boolc( mo_test->popup_xml( ) CS `/MT_COLUMN/1/SYMBOLOGY` ).
    cl_abap_unit_assert=>assert_true( temp41 ).
    mo_test->set_model( path = `/MT_COLUMN/1/SYMBOLOGY`
                        val  = zabaputil_cl_util_pdf_barcode=>cs_type-qr ).
    mo_test->set_model( path = `/MT_COLUMN/1/HEIGHT`
                        val  = `12` ).
    mo_test->event( `COLUMN_OK` ).
    ls_after = element( lv_table ).
    FIELD-SYMBOLS <temp182> LIKE LINE OF ls_after-t_column.
    DATA temp183 LIKE sy-tabix.
    temp183 = sy-tabix.
    READ TABLE ls_after-t_column INDEX 2 ASSIGNING <temp182>.
    sy-tabix = temp183.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = zabaputil_cl_util_pdf_barcode=>cs_type-qr act = <temp182>-symbology ).
    FIELD-SYMBOLS <temp184> LIKE LINE OF ls_after-t_column.
    DATA temp185 LIKE sy-tabix.
    temp185 = sy-tabix.
    READ TABLE ls_after-t_column INDEX 2 ASSIGNING <temp184>.
    sy-tabix = temp185.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = 12 act = <temp184>-height ).
    cl_abap_unit_assert=>assert_initial( mo_test->messages( ) ).
  ENDMETHOD.

  METHOD check_lists_what_is_wrong.
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    DATA lv_text TYPE i.
    " the sample names only what its class has
    DATA temp186 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp186 ?= mo_test->app( ).
    lo_app = temp186.
    cl_abap_unit_assert=>assert_initial( lo_app->mt_problem ).
    cl_abap_unit_assert=>assert_equals( exp = `Check` act = mo_test->model( `/MV_PROBLEM_TEXT` ) ).

    " a placeholder the class does not have, and an element that is hidden
    lv_text = first_of( zabaputil_cl_util_pdf_form=>cs_type-text ).
    DATA temp187 TYPE string_table.
    CLEAR temp187.
    DATA temp40 LIKE LINE OF temp187.
    temp40 = |{ lv_text - 1 }|.
    INSERT temp40 INTO TABLE temp187.
    mo_test->event( val   = `SELECT`
                    t_arg = temp187 ).
    mo_test->set_model( path = `/MS_EDIT/TEXT`
                        val  = `Route {ROUTE}` ).
    mo_test->event( `APPLY` ).
    DATA temp189 TYPE string_table.
    CLEAR temp189.
    INSERT `0` INTO TABLE temp189.
    mo_test->event( val   = `HIDE`
                    t_arg = temp189 ).
    cl_abap_unit_assert=>assert_equals( exp = `Check (2)` act = mo_test->model( `/MV_PROBLEM_TEXT` ) ).
    DATA temp191 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp191 ?= mo_test->app( ).
    lo_app = temp191.
    FIELD-SYMBOLS <temp192> LIKE LINE OF lo_app->mt_problem.
    DATA temp193 LIKE sy-tabix.
    temp193 = sy-tabix.
    READ TABLE lo_app->mt_problem INDEX 1 ASSIGNING <temp192>.
    sy-tabix = temp193.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    DATA temp42 TYPE xsdboolean.
    temp42 = boolc( <temp192>-text CS `ROUTE` ).
    cl_abap_unit_assert=>assert_true( temp42 ).
    FIELD-SYMBOLS <temp194> LIKE LINE OF lo_app->mt_problem.
    DATA temp195 LIKE sy-tabix.
    temp195 = sy-tabix.
    READ TABLE lo_app->mt_problem INDEX 1 ASSIGNING <temp194>.
    sy-tabix = temp195.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = lv_text act = <temp194>-element ).

    " the list, and from a row of it to the element
    mo_test->event( `CHECK` ).
    DATA temp43 TYPE xsdboolean.
    temp43 = boolc( mo_test->popup_xml( ) CS `CHECK_GO` ).
    cl_abap_unit_assert=>assert_true( temp43 ).
    DATA temp196 TYPE string_table.
    CLEAR temp196.
    INSERT `1` INTO TABLE temp196.
    mo_test->event( val   = `CHECK_GO`
                    t_arg = temp196 ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MT_LIST/0/SELECTED` ) ).
    DATA temp198 TYPE string_table.
    CLEAR temp198.
    INSERT `0` INTO TABLE temp198.
    mo_test->event( val   = `CHECK_GO`
                    t_arg = temp198 ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( |/MT_LIST/{ lv_text - 1 }/SELECTED| ) ).
  ENDMETHOD.

  METHOD class_as_a_file.
    DATA lv_response TYPE string.
    DATA lv_file TYPE string.
    " Export hands the class over as a file
    mo_test->event( `CODE` ).
    DATA temp44 TYPE xsdboolean.
    temp44 = boolc( mo_test->popup_xml( ) CS `CODE_DOWNLOAD` ).
    cl_abap_unit_assert=>assert_true( temp44 ).
    mo_test->event( `CODE_DOWNLOAD` ).
    lv_response = mo_test->response( ).
    DATA temp45 TYPE xsdboolean.
    temp45 = boolc( lv_response CS `DOWNLOAD_B64_FILE` ).
    cl_abap_unit_assert=>assert_true( temp45 ).
    DATA temp46 TYPE xsdboolean.
    temp46 = boolc( lv_response CS `zcl_delivery_note.clas.abap` ).
    cl_abap_unit_assert=>assert_true( temp46 ).
    DATA temp47 TYPE xsdboolean.
    temp47 = boolc( lv_response CS `data:text/plain;base64,` ).
    cl_abap_unit_assert=>assert_true( temp47 ).

    " and Import reads a file as it reads what is pasted
    mo_test->event( `PASTE` ).
    DATA temp48 TYPE xsdboolean.
    temp48 = boolc( mo_test->popup_xml( ) CS `PASTE_FILE` ).
    cl_abap_unit_assert=>assert_true( temp48 ).
    lv_file = `data:text/plain;base64,` && zabaputil_cl_util_pdf_context=>conv_encode_x_base64(
                                               zabaputil_cl_util_pdf_context=>conv_get_xstring_by_string( a_class( ) ) ).
    mo_test->set_model( path = `/MV_UPLOAD`
                        val  = lv_file ).
    mo_test->event( `PASTE_FILE` ).
    cl_abap_unit_assert=>assert_equals( exp = `A5` act = form( )-format ).
    DATA temp49 TYPE xsdboolean.
    temp49 = boolc( mo_test->model( `/MV_TITLE` ) CS `zcl_not_here` ).
    cl_abap_unit_assert=>assert_true( temp49 ).
  ENDMETHOD.

  METHOD rows_of_a_sample_table.
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    DATA lv_before TYPE string.
    DATA lv_row TYPE i.
    lv_before = mo_test->model( `/MV_PREVIEW` ).
    " the dialog lists the table of the class with the rows it has
    mo_test->event( `SAMPLE_EDIT` ).
    DATA temp200 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp200 ?= mo_test->app( ).
    lo_app = temp200.
    DATA temp201 LIKE sy-subrc.
    READ TABLE lo_app->mt_sample WITH KEY path = `T_ITEMS` TRANSPORTING NO FIELDS.
    IF sy-subrc = 0.
      temp201 = sy-tabix.
    ELSE.
      temp201 = 0.
    ENDIF.
    lv_row = temp201.
    DATA temp50 TYPE xsdboolean.
    temp50 = boolc( lv_row > 0 ).
    cl_abap_unit_assert=>assert_true( temp50 ).
    FIELD-SYMBOLS <temp202> LIKE LINE OF lo_app->mt_sample.
    DATA temp203 LIKE sy-tabix.
    temp203 = sy-tabix.
    READ TABLE lo_app->mt_sample INDEX lv_row ASSIGNING <temp202>.
    sy-tabix = temp203.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `3` act = <temp202>-value ).

    " sixty rows are more than a page: the printout is a longer one
    mo_test->set_model( path = |/MT_SAMPLE/{ lv_row - 1 }/VALUE|
                        val  = `60` ).
    mo_test->event( `SAMPLE_APPLY` ).
    DATA temp51 TYPE xsdboolean.
    temp51 = boolc( strlen( mo_test->model( `/MV_PREVIEW` ) ) > strlen( lv_before ) + 2000 ).
    cl_abap_unit_assert=>assert_true( temp51 ).
    cl_abap_unit_assert=>assert_initial( mo_test->messages( ) ).
    mo_test->event( `SAMPLE_EDIT` ).
    DATA temp204 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp204 ?= mo_test->app( ).
    lo_app = temp204.
    FIELD-SYMBOLS <temp205> LIKE LINE OF lo_app->mt_sample.
    DATA temp206 LIKE sy-tabix.
    temp206 = sy-tabix.
    READ TABLE lo_app->mt_sample INDEX lv_row ASSIGNING <temp205>.
    sy-tabix = temp206.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `60` act = <temp205>-value ).
    " and none at all is a table without rows
    mo_test->set_model( path = |/MT_SAMPLE/{ lv_row - 1 }/VALUE|
                        val  = `0` ).
    mo_test->event( `SAMPLE_APPLY` ).
    DATA temp52 TYPE xsdboolean.
    temp52 = boolc( strlen( mo_test->model( `/MV_PREVIEW` ) ) < strlen( lv_before ) ).
    cl_abap_unit_assert=>assert_true( temp52 ).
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
    DATA temp53 TYPE xsdboolean.
    temp53 = boolc( mo_test->popup_xml( ) CS `CONFIRM_OK` ).
    cl_abap_unit_assert=>assert_true( temp53 ).
    cl_abap_unit_assert=>assert_equals( exp = ls_form-t_element act = form( )-t_element ).
    mo_test->event( `CONFIRM_OK` ).
    cl_abap_unit_assert=>assert_initial( form( )-t_element ).

    " nor by a sample - and a form without changes is
    mo_test->event( `UNDO` ).
    mo_test->event( `SAMPLES` ).
    DATA temp207 TYPE string_table.
    CLEAR temp207.
    INSERT `2` INTO TABLE temp207.
    mo_test->event( val   = `SAMPLE_PICK`
                    t_arg = temp207 ).
    mo_test->event( `SAMPLE_OPEN` ).
    DATA temp54 TYPE xsdboolean.
    temp54 = boolc( mo_test->popup_xml( ) CS `CONFIRM_OK` ).
    cl_abap_unit_assert=>assert_true( temp54 ).
    cl_abap_unit_assert=>assert_equals( exp = ls_form-t_element act = form( )-t_element ).
    mo_test->event( `CONFIRM_OK` ).
    DATA temp55 TYPE xsdboolean.
    temp55 = boolc( ls_form-t_element = form( )-t_element ).
    cl_abap_unit_assert=>assert_false( temp55 ).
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
    DATA temp209 TYPE string_table.
    CLEAR temp209.
    DATA temp41 LIKE LINE OF temp209.
    temp41 = |{ lv_first - 1 }|.
    INSERT temp41 INTO TABLE temp209.
    mo_test->event( val   = `SELECT`
                    t_arg = temp209 ).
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
    DATA temp56 TYPE xsdboolean.
    temp56 = boolc( mo_test->view_xml( ) CS `MULTI_LOOK` ).
    cl_abap_unit_assert=>assert_true( temp56 ).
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
    FIELD-SYMBOLS <temp211> LIKE LINE OF ls_form-t_element.
    DATA temp212 LIKE sy-tabix.
    temp212 = sy-tabix.
    READ TABLE ls_form-t_element INDEX lv_other ASSIGNING <temp211>.
    sy-tabix = temp212.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = <temp211>-text act = element( lv_other )-text ).
    cl_abap_unit_assert=>assert_initial( mo_test->messages( ) ).
  ENDMETHOD.

  METHOD outside_the_page.
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    " a box is always at its place: beyond the right edge of an A4 page
    mo_test->event( `ADD_RECT` ).
    DATA temp213 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp213 ?= mo_test->app( ).
    lo_app = temp213.
    cl_abap_unit_assert=>assert_initial( lo_app->mt_problem ).
    mo_test->set_model( path = `/MS_EDIT/X`
                        val  = 180 ).
    mo_test->event( `APPLY` ).
    DATA temp214 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp214 ?= mo_test->app( ).
    lo_app = temp214.
    cl_abap_unit_assert=>assert_equals( exp = 1 act = lines( lo_app->mt_problem ) ).
    FIELD-SYMBOLS <temp215> LIKE LINE OF lo_app->mt_problem.
    DATA temp216 LIKE sy-tabix.
    temp216 = sy-tabix.
    READ TABLE lo_app->mt_problem INDEX 1 ASSIGNING <temp215>.
    sy-tabix = temp216.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    DATA temp57 TYPE xsdboolean.
    temp57 = boolc( <temp215>-text CS `outside the page` ).
    cl_abap_unit_assert=>assert_true( temp57 ).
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
    DATA temp58 TYPE xsdboolean.
    temp58 = boolc( mo_test->view_xml( ) CS `id="help_place"` ).
    cl_abap_unit_assert=>assert_true( temp58 ).
    DATA temp217 TYPE string_table.
    CLEAR temp217.
    INSERT `PLACE` INTO TABLE temp217.
    mo_test->event( val   = `HELP`
                    t_arg = temp217 ).
    DATA temp59 TYPE xsdboolean.
    temp59 = boolc( mo_test->popover_xml( ) CS `millimetres` ).
    cl_abap_unit_assert=>assert_true( temp59 ).

    " the palette offers the colours the form has, once there are two
    lv_text = first_of( zabaputil_cl_util_pdf_form=>cs_type-text ).
    DATA temp219 TYPE string_table.
    CLEAR temp219.
    DATA temp42 LIKE LINE OF temp219.
    temp42 = |{ lv_text - 1 }|.
    INSERT temp42 INTO TABLE temp219.
    mo_test->event( val   = `SELECT`
                    t_arg = temp219 ).
    DATA temp221 TYPE string_table.
    CLEAR temp221.
    INSERT `COLOR` INTO TABLE temp221.
    INSERT `#123456` INTO TABLE temp221.
    mo_test->event( val   = `COLOR_SET`
                    t_arg = temp221 ).
    DATA temp223 TYPE string_table.
    CLEAR temp223.
    INSERT `COLOR` INTO TABLE temp223.
    mo_test->event( val   = `COLOR_PICK`
                    t_arg = temp223 ).
    DATA temp60 TYPE xsdboolean.
    temp60 = boolc( mo_test->popover_xml( ) CS `In this form` ).
    cl_abap_unit_assert=>assert_true( temp60 ).
    DATA temp61 TYPE xsdboolean.
    temp61 = boolc( mo_test->popover_xml( ) CS `#123456` ).
    cl_abap_unit_assert=>assert_true( temp61 ).
    " a new form has none to offer
    mo_test->event( `NEW` ).
    mo_test->event( `CONFIRM_OK` ).
    mo_test->event( `ADD_TEXT` ).
    DATA temp225 TYPE string_table.
    CLEAR temp225.
    INSERT `COLOR` INTO TABLE temp225.
    mo_test->event( val   = `COLOR_PICK`
                    t_arg = temp225 ).
    DATA temp62 TYPE xsdboolean.
    temp62 = boolc( mo_test->popover_xml( ) CS `In this form` ).
    cl_abap_unit_assert=>assert_false( temp62 ).
  ENDMETHOD.

  METHOD data_of_a_real_document.
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    DATA lv_before TYPE string.
    DATA lv_json TYPE string.
    DATA lv_row TYPE i.
    lv_before = mo_test->model( `/MV_PREVIEW` ).
    mo_test->event( `SAMPLE_EDIT` ).
    DATA temp63 TYPE xsdboolean.
    temp63 = boolc( mo_test->popup_xml( ) CS `as JSON` ).
    cl_abap_unit_assert=>assert_true( temp63 ).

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
    DATA temp227 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp227 ?= mo_test->app( ).
    lo_app = temp227.
    FIELD-SYMBOLS <temp228> LIKE LINE OF lo_app->mt_value.
    DATA temp229 LIKE sy-tabix.
    temp229 = sy-tabix.
    READ TABLE lo_app->mt_value WITH KEY path = `VBELN` ASSIGNING <temp228>.
    sy-tabix = temp229.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `80004711` act = <temp228>-value ).
    FIELD-SYMBOLS <temp230> LIKE LINE OF lo_app->mt_value.
    DATA temp231 LIKE sy-tabix.
    temp231 = sy-tabix.
    READ TABLE lo_app->mt_value WITH KEY path = `NAME` ASSIGNING <temp230>.
    sy-tabix = temp231.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `Ada "the first" Lovelace` act = <temp230>-value ).
    FIELD-SYMBOLS <temp232> LIKE LINE OF lo_app->mt_value.
    DATA temp233 LIKE sy-tabix.
    temp233 = sy-tabix.
    READ TABLE lo_app->mt_value WITH KEY path = `ADDRESS-CITY` ASSIGNING <temp232>.
    sy-tabix = temp233.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `London` act = <temp232>-value ).
    " and its table has the rows of the document
    mo_test->event( `SAMPLE_EDIT` ).
    DATA temp234 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp234 ?= mo_test->app( ).
    lo_app = temp234.
    DATA temp235 LIKE sy-subrc.
    READ TABLE lo_app->mt_sample WITH KEY path = `T_ITEMS` TRANSPORTING NO FIELDS.
    IF sy-subrc = 0.
      temp235 = sy-tabix.
    ELSE.
      temp235 = 0.
    ENDIF.
    lv_row = temp235.
    FIELD-SYMBOLS <temp236> LIKE LINE OF lo_app->mt_sample.
    DATA temp237 LIKE sy-tabix.
    temp237 = sy-tabix.
    READ TABLE lo_app->mt_sample INDEX lv_row ASSIGNING <temp236>.
    sy-tabix = temp237.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `2` act = <temp236>-value ).
    cl_abap_unit_assert=>assert_equals( exp = lv_json act = mo_test->model( `/MV_SAMPLE_JSON` ) ).

    " a value typed in the dialog goes on top of it
    mo_test->set_model( path = `/MT_SAMPLE/0/VALUE`
                        val  = `90000001` ).
    mo_test->event( `SAMPLE_APPLY` ).
    DATA temp238 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp238 ?= mo_test->app( ).
    lo_app = temp238.
    FIELD-SYMBOLS <temp239> LIKE LINE OF lo_app->mt_value.
    DATA temp240 LIKE sy-tabix.
    temp240 = sy-tabix.
    READ TABLE lo_app->mt_value WITH KEY path = `VBELN` ASSIGNING <temp239>.
    sy-tabix = temp240.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `90000001` act = <temp239>-value ).
    FIELD-SYMBOLS <temp241> LIKE LINE OF lo_app->mt_value.
    DATA temp242 LIKE sy-tabix.
    temp242 = sy-tabix.
    READ TABLE lo_app->mt_value WITH KEY path = `ADDRESS-CITY` ASSIGNING <temp241>.
    sy-tabix = temp242.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `London` act = <temp241>-value ).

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
    DATA temp243 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp243 ?= mo_test->app( ).
    lo_app = temp243.
    FIELD-SYMBOLS <temp244> LIKE LINE OF lo_app->mt_value.
    DATA temp245 LIKE sy-tabix.
    temp245 = sy-tabix.
    READ TABLE lo_app->mt_value WITH KEY path = `VBELN` ASSIGNING <temp244>.
    sy-tabix = temp245.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_differs( exp = `90000001` act = <temp244>-value ).
    FIELD-SYMBOLS <temp246> LIKE LINE OF lo_app->mt_value.
    DATA temp247 LIKE sy-tabix.
    temp247 = sy-tabix.
    READ TABLE lo_app->mt_value WITH KEY path = `ADDRESS-CITY` ASSIGNING <temp246>.
    sy-tabix = temp247.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_differs( exp = `London` act = <temp246>-value ).
  ENDMETHOD.

  METHOD delete_key_in_the_list.
    DATA ls_before TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA lv_view TYPE string.
    " the key is the list's: a control listens for it there, and only there
    lv_view = mo_test->view_xml( ).
    DATA temp64 TYPE xsdboolean.
    temp64 = boolc( lv_view CS `KeyPress` ).
    cl_abap_unit_assert=>assert_true( temp64 ).
    DATA temp65 TYPE xsdboolean.
    temp65 = boolc( lv_view CS `within="elements"` ).
    cl_abap_unit_assert=>assert_true( temp65 ).
    DATA temp66 TYPE xsdboolean.
    temp66 = boolc( lv_view CS `id="elements"` ).
    cl_abap_unit_assert=>assert_true( temp66 ).

    " it deletes the selected element
    ls_before = form( ).
    DATA temp248 TYPE string_table.
    CLEAR temp248.
    INSERT `2` INTO TABLE temp248.
    mo_test->event( val   = `SELECT`
                    t_arg = temp248 ).
    mo_test->event( `DELETE_KEY` ).
    cl_abap_unit_assert=>assert_equals( exp = lines( ls_before-t_element ) - 1 act = lines( form( )-t_element ) ).
    FIELD-SYMBOLS <temp250> LIKE LINE OF ls_before-t_element.
    DATA temp251 LIKE sy-tabix.
    temp251 = sy-tabix.
    READ TABLE ls_before-t_element INDEX 4 ASSIGNING <temp250>.
    sy-tabix = temp251.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = <temp250> act = element( 3 ) ).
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
    FIELD-SYMBOLS <temp252> LIKE LINE OF ls_before-t_element.
    DATA temp253 LIKE sy-tabix.
    temp253 = sy-tabix.
    READ TABLE ls_before-t_element INDEX 3 ASSIGNING <temp252>.
    sy-tabix = temp253.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = <temp252> act = element( 1 ) ).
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
    DATA temp254 LIKE LINE OF lt_arg.
    temp254 = |{ lv_table - 1 }|.
    INSERT temp254 INTO TABLE lt_arg.
    mo_test->event( val   = `SELECT`
                    t_arg = lt_arg ).
    DATA temp67 TYPE xsdboolean.
    temp67 = boolc( mo_test->view_xml( ) CS `{SYMBOLOGY}` ).
    cl_abap_unit_assert=>assert_true( temp67 ).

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
    DATA temp255 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp255 ?= mo_test->app( ).
    lv_definition = temp255->mv_definition.
    cl_abap_unit_assert=>assert_equals( exp = 0
                                        act = find( val = lv_definition
                                                    sub = `CLASS zcl_delivery_note DEFINITION` ) ).
    DATA temp256 TYPE REF TO /z2ui5/cl_pdf_editor.
    CREATE OBJECT temp256 TYPE /z2ui5/cl_pdf_editor.
    lo_fresh = /z2ui5/cl_ui5_test=>start( temp256 ).
    cl_abap_unit_assert=>assert_equals( exp = `CLASS` act = lo_fresh->model( `/MV_TAB` ) ).
    DATA temp68 TYPE xsdboolean.
    temp68 = boolc( lo_fresh->view_xml( ) CS `<code:CodeEditor` ).
    cl_abap_unit_assert=>assert_true( temp68 ).
    DATA temp69 TYPE xsdboolean.
    temp69 = boolc( lo_fresh->view_xml( ) CS `ADD_BARCODE` ).
    cl_abap_unit_assert=>assert_false( temp69 ).

    " three panes: the elements, the properties, the printout
    lv_view = mo_test->view_xml( ).
    DATA temp70 TYPE xsdboolean.
    temp70 = boolc( lv_view CS `<l:Splitter` ).
    cl_abap_unit_assert=>assert_true( temp70 ).
    DATA temp71 TYPE xsdboolean.
    temp71 = boolc( lv_view CS `ADD_TABLE` ).
    cl_abap_unit_assert=>assert_true( temp71 ).
    DATA temp72 TYPE xsdboolean.
    temp72 = boolc( lv_view CS `<SegmentedButton` ).
    cl_abap_unit_assert=>assert_true( temp72 ).
    " the samples to start from - the menu Add has items of its own
    DATA temp73 TYPE xsdboolean.
    temp73 = boolc( lv_view CS `'SAMPLES'` ).
    cl_abap_unit_assert=>assert_true( temp73 ).
    DATA temp74 TYPE xsdboolean.
    temp74 = boolc( lv_view CS `<core:HTML` ).
    cl_abap_unit_assert=>assert_true( temp74 ).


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
    DATA temp75 TYPE xsdboolean.
    temp75 = boolc( lv_preview CS `<iframe ` ).
    cl_abap_unit_assert=>assert_true( temp75 ).
    DATA temp76 TYPE xsdboolean.
    temp76 = boolc( lv_preview CS `src="data:application/pdf;base64,JVBERi0x` ).
    cl_abap_unit_assert=>assert_true( temp76 ).
    DATA temp77 TYPE xsdboolean.
    temp77 = boolc( strlen( lv_preview ) > 1000 ).
    cl_abap_unit_assert=>assert_true( temp77 ).
  ENDMETHOD.

  METHOD select_shows_properties.
    " the position in the list counts from 0: the second element is the address
    DATA temp257 TYPE string_table.
    CLEAR temp257.
    INSERT `1` INTO TABLE temp257.
    mo_test->event( val   = `SELECT`
                    t_arg = temp257 ).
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
    DATA temp259 TYPE string_table.
    CLEAR temp259.
    DATA temp43 LIKE LINE OF temp259.
    temp43 = |{ lv_index - 1 }|.
    INSERT temp43 INTO TABLE temp259.
    mo_test->event( val   = `SELECT`
                    t_arg = temp259 ).
    mo_test->set_model( path = `/MS_EDIT/TEXT`
                        val  = `Changed text` ).
    mo_test->set_model( path = `/MS_EDIT/SIZE`
                        val  = 14 ).
    mo_test->event( `APPLY` ).

    ls_form = form( ).
    FIELD-SYMBOLS <temp261> LIKE LINE OF ls_form-t_element.
    DATA temp262 LIKE sy-tabix.
    temp262 = sy-tabix.
    READ TABLE ls_form-t_element INDEX lv_index ASSIGNING <temp261>.
    sy-tabix = temp262.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `Changed text` act = <temp261>-text ).
    FIELD-SYMBOLS <temp263> LIKE LINE OF ls_form-t_element.
    DATA temp264 LIKE sy-tabix.
    temp264 = sy-tabix.
    READ TABLE ls_form-t_element INDEX lv_index ASSIGNING <temp263>.
    sy-tabix = temp264.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = 14 act = <temp263>-size ).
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
    DATA temp265 TYPE string_table.
    CLEAR temp265.
    INSERT `3` INTO TABLE temp265.
    mo_test->event( val   = `SELECT`
                    t_arg = temp265 ).
    ls_form = form( ).
    FIELD-SYMBOLS <temp267> LIKE LINE OF ls_form-t_element.
    DATA temp268 LIKE sy-tabix.
    temp268 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp267>.
    sy-tabix = temp268.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `Renamed` act = <temp267>-name ).
    cl_abap_unit_assert=>assert_equals( exp = `Below the address` act = mo_test->model( `/MS_EDIT/NAME` ) ).
  ENDMETHOD.

  METHOD add_behind_the_selection.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA temp269 TYPE string_table.
    CLEAR temp269.
    INSERT `1` INTO TABLE temp269.
    mo_test->event( val   = `SELECT`
                    t_arg = temp269 ).
    mo_test->event( `ADD_TEXT` ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = 12 act = lines( ls_form-t_element ) ).
    FIELD-SYMBOLS <temp271> LIKE LINE OF ls_form-t_element.
    DATA temp272 LIKE sy-tabix.
    temp272 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 3 ASSIGNING <temp271>.
    sy-tabix = temp272.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `Text` act = <temp271>-text ).
    FIELD-SYMBOLS <temp273> LIKE LINE OF ls_form-t_element.
    DATA temp274 LIKE sy-tabix.
    temp274 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 2 ASSIGNING <temp273>.
    sy-tabix = temp274.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `Address` act = <temp273>-name ).
    " and the new element is the selected one
    cl_abap_unit_assert=>assert_equals( exp = `Information` act = mo_test->model( `/MT_LIST/2/HIGHLIGHT` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `Text` act = mo_test->model( `/MS_EDIT/TEXT` ) ).

    " with the last element selected it goes to the end
    DATA temp275 TYPE string_table.
    CLEAR temp275.
    INSERT `11` INTO TABLE temp275.
    mo_test->event( val   = `SELECT`
                    t_arg = temp275 ).
    mo_test->event( `ADD_SPACE` ).
    ls_form = form( ).
    FIELD-SYMBOLS <temp277> LIKE LINE OF ls_form-t_element.
    DATA temp278 LIKE sy-tabix.
    temp278 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 13 ASSIGNING <temp277>.
    sy-tabix = temp278.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = zabaputil_cl_util_pdf_form=>cs_type-spacer act = <temp277>-type ).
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
    FIELD-SYMBOLS <temp279> LIKE LINE OF ls_form-t_element.
    DATA temp280 LIKE sy-tabix.
    temp280 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp279>.
    sy-tabix = temp280.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `TEXT` act = <temp279>-type ).
    FIELD-SYMBOLS <temp281> LIKE LINE OF ls_form-t_element.
    DATA temp282 LIKE sy-tabix.
    temp282 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 2 ASSIGNING <temp281>.
    sy-tabix = temp282.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `TABLE` act = <temp281>-type ).
    FIELD-SYMBOLS <temp283> LIKE LINE OF ls_form-t_element.
    DATA temp284 LIKE sy-tabix.
    temp284 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 2 ASSIGNING <temp283>.
    sy-tabix = temp284.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = 2 act = lines( <temp283>-t_column ) ).
    FIELD-SYMBOLS <temp285> LIKE LINE OF ls_form-t_element.
    DATA temp286 LIKE sy-tabix.
    temp286 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 3 ASSIGNING <temp285>.
    sy-tabix = temp286.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `LINE` act = <temp285>-type ).
    FIELD-SYMBOLS <temp287> LIKE LINE OF ls_form-t_element.
    DATA temp288 LIKE sy-tabix.
    temp288 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 4 ASSIGNING <temp287>.
    sy-tabix = temp288.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `RECT` act = <temp287>-type ).
    FIELD-SYMBOLS <temp289> LIKE LINE OF ls_form-t_element.
    DATA temp290 LIKE sy-tabix.
    temp290 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 4 ASSIGNING <temp289>.
    sy-tabix = temp290.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_true( <temp289>-fixed ).
    FIELD-SYMBOLS <temp291> LIKE LINE OF ls_form-t_element.
    DATA temp292 LIKE sy-tabix.
    temp292 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 5 ASSIGNING <temp291>.
    sy-tabix = temp292.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `SPACE` act = <temp291>-type ).
    FIELD-SYMBOLS <temp293> LIKE LINE OF ls_form-t_element.
    DATA temp294 LIKE sy-tabix.
    temp294 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 6 ASSIGNING <temp293>.
    sy-tabix = temp294.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `PAGE_BREAK` act = <temp293>-type ).
    " a page break has nothing to set but its name
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/ELEMENT` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MS_SHOW/TEXT` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MS_SHOW/HEIGHT` ) ).
    " and the form still prints
    DATA temp78 TYPE xsdboolean.
    temp78 = boolc( mo_test->model( `/MV_PREVIEW` ) CS `data:application/pdf;base64,` ).
    cl_abap_unit_assert=>assert_true( temp78 ).
  ENDMETHOD.

  METHOD delete_selected.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA temp295 TYPE string_table.
    CLEAR temp295.
    INSERT `10` INTO TABLE temp295.
    mo_test->event( val   = `SELECT`
                    t_arg = temp295 ).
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
    DATA temp297 TYPE string_table.
    CLEAR temp297.
    INSERT `1` INTO TABLE temp297.
    mo_test->event( val   = `SELECT`
                    t_arg = temp297 ).
    mo_test->event( `UP` ).
    ls_form = form( ).
    FIELD-SYMBOLS <temp299> LIKE LINE OF ls_form-t_element.
    DATA temp300 LIKE sy-tabix.
    temp300 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp299>.
    sy-tabix = temp300.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `Address` act = <temp299>-name ).
    FIELD-SYMBOLS <temp301> LIKE LINE OF ls_form-t_element.
    DATA temp302 LIKE sy-tabix.
    temp302 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 2 ASSIGNING <temp301>.
    sy-tabix = temp302.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `Address window` act = <temp301>-name ).
    cl_abap_unit_assert=>assert_equals( exp = `Information` act = mo_test->model( `/MT_LIST/0/HIGHLIGHT` ) ).
    " it is the first one now: up does nothing
    mo_test->event( `UP` ).
    ls_form = form( ).
    FIELD-SYMBOLS <temp303> LIKE LINE OF ls_form-t_element.
    DATA temp304 LIKE sy-tabix.
    temp304 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp303>.
    sy-tabix = temp304.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `Address` act = <temp303>-name ).

    mo_test->event( `DOWN` ).
    mo_test->event( `DOWN` ).
    ls_form = form( ).
    FIELD-SYMBOLS <temp305> LIKE LINE OF ls_form-t_element.
    DATA temp306 LIKE sy-tabix.
    temp306 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 3 ASSIGNING <temp305>.
    sy-tabix = temp306.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `Address` act = <temp305>-name ).
    cl_abap_unit_assert=>assert_equals( exp = 11 act = lines( ls_form-t_element ) ).
  ENDMETHOD.

  METHOD columns_of_a_table.
    DATA lv_index TYPE i.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    lv_index = first_of( zabaputil_cl_util_pdf_form=>cs_type-table ).
    DATA temp307 TYPE string_table.
    CLEAR temp307.
    DATA temp44 LIKE LINE OF temp307.
    temp44 = |{ lv_index - 1 }|.
    INSERT temp44 INTO TABLE temp307.
    mo_test->event( val   = `SELECT`
                    t_arg = temp307 ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/TABLE` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `MATNR` act = mo_test->model( `/MT_COLUMN/1/NAME` ) ).

    mo_test->event( `COLUMN_ADD` ).
    ls_form = form( ).
    FIELD-SYMBOLS <temp309> LIKE LINE OF ls_form-t_element.
    DATA temp310 LIKE sy-tabix.
    temp310 = sy-tabix.
    READ TABLE ls_form-t_element INDEX lv_index ASSIGNING <temp309>.
    sy-tabix = temp310.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = 6 act = lines( <temp309>-t_column ) ).

    " the new column gets its component, the first one goes
    mo_test->set_model( path = `/MT_COLUMN/5/NAME`
                        val  = `EXTRA` ).
    DATA temp311 TYPE string_table.
    CLEAR temp311.
    INSERT `0` INTO TABLE temp311.
    mo_test->event( val   = `COLUMN_DELETE`
                    t_arg = temp311 ).
    ls_form = form( ).
    FIELD-SYMBOLS <temp313> LIKE LINE OF ls_form-t_element.
    DATA temp314 LIKE sy-tabix.
    temp314 = sy-tabix.
    READ TABLE ls_form-t_element INDEX lv_index ASSIGNING <temp313>.
    sy-tabix = temp314.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = 5 act = lines( <temp313>-t_column ) ).
    FIELD-SYMBOLS <temp315> LIKE LINE OF ls_form-t_element.
    DATA temp316 LIKE sy-tabix.
    temp316 = sy-tabix.
    READ TABLE ls_form-t_element INDEX lv_index ASSIGNING <temp315>.
    sy-tabix = temp316.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    FIELD-SYMBOLS <temp45> LIKE LINE OF <temp315>-t_column.
    DATA temp46 LIKE sy-tabix.
    temp46 = sy-tabix.
    READ TABLE <temp315>-t_column INDEX 1 ASSIGNING <temp45>.
    sy-tabix = temp46.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `MATNR` act = <temp45>-name ).
    FIELD-SYMBOLS <temp317> LIKE LINE OF ls_form-t_element.
    DATA temp318 LIKE sy-tabix.
    temp318 = sy-tabix.
    READ TABLE ls_form-t_element INDEX lv_index ASSIGNING <temp317>.
    sy-tabix = temp318.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    FIELD-SYMBOLS <temp47> LIKE LINE OF <temp317>-t_column.
    DATA temp48 LIKE sy-tabix.
    temp48 = sy-tabix.
    READ TABLE <temp317>-t_column INDEX 5 ASSIGNING <temp47>.
    sy-tabix = temp48.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `EXTRA` act = <temp47>-name ).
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
    DATA temp79 TYPE xsdboolean.
    temp79 = boolc( mo_test->model( `/MV_PREVIEW` ) CS `data:application/pdf;base64,` ).
    cl_abap_unit_assert=>assert_true( temp79 ).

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
    FIELD-SYMBOLS <temp319> LIKE LINE OF lt_message.
    DATA temp320 LIKE sy-tabix.
    temp320 = sy-tabix.
    READ TABLE lt_message INDEX 1 ASSIGNING <temp319>.
    sy-tabix = temp320.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    DATA temp80 TYPE xsdboolean.
    temp80 = boolc( <temp319>-text CS `red` ).
    cl_abap_unit_assert=>assert_true( temp80 ).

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
    DATA temp81 TYPE xsdboolean.
    temp81 = boolc( lv_response CS `DOWNLOAD_B64_FILE` ).
    cl_abap_unit_assert=>assert_true( temp81 ).
    DATA temp82 TYPE xsdboolean.
    temp82 = boolc( lv_response CS `zcl_delivery_note.pdf` ).
    cl_abap_unit_assert=>assert_true( temp82 ).
  ENDMETHOD.

  METHOD field_index.
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    FIELD-SYMBOLS <field> LIKE LINE OF lo_app->mt_field.
    DATA temp321 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp321 ?= mo_test->app( ).
    lo_app = temp321.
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
    DATA temp83 TYPE xsdboolean.
    temp83 = boolc( field_index( path = `VBELN` kind = `VALUE` ) > 0 ).
    cl_abap_unit_assert=>assert_true( temp83 ).
    DATA temp84 TYPE xsdboolean.
    temp84 = boolc( field_index( path = `ADDRESS-CITY` kind = `VALUE` ) > 0 ).
    cl_abap_unit_assert=>assert_true( temp84 ).
    DATA temp85 TYPE xsdboolean.
    temp85 = boolc( field_index( path = `T_ITEMS` kind = `TABLE` ) > 0 ).
    cl_abap_unit_assert=>assert_true( temp85 ).
    DATA temp86 TYPE xsdboolean.
    temp86 = boolc( field_index( path = `MATNR` kind = `COLUMN` ) > 0 ).
    cl_abap_unit_assert=>assert_true( temp86 ).
    " in the order they are declared; a value shows how a text names it
    " the left pane shows one of three: the class, the elements, the fields
    mo_test->set_model( path = `/MV_TAB`
                        val  = `FIELDS` ).
    mo_test->event( `TAB` ).
    lv_view = mo_test->view_xml( ).
    DATA temp87 TYPE xsdboolean.
    temp87 = boolc( lv_view CS `{PATH}` ).
    cl_abap_unit_assert=>assert_true( temp87 ).
    DATA temp88 TYPE xsdboolean.
    temp88 = boolc( lv_view CS `ADD_BARCODE` ).
    cl_abap_unit_assert=>assert_false( temp88 ).
    DATA temp89 TYPE xsdboolean.
    temp89 = boolc( lv_view CS `<code:CodeEditor` ).
    cl_abap_unit_assert=>assert_false( temp89 ).
    cl_abap_unit_assert=>assert_equals( exp = `VBELN` act = mo_test->model( `/MT_FIELD/0/PATH` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `{VBELN}` act = mo_test->model( `/MT_FIELD/0/INFO` ) ).
    mo_test->set_model( path = `/MV_TAB`
                        val  = `CLASS` ).
    mo_test->event( `TAB` ).
    DATA temp90 TYPE xsdboolean.
    temp90 = boolc( mo_test->view_xml( ) CS `<code:CodeEditor` ).
    cl_abap_unit_assert=>assert_true( temp90 ).
  ENDMETHOD.

  METHOD data_class_fills_preview.
    " the definition is the model: an attribute typed into it is a field
    " of the form at once, and the printout has a value for it
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    DATA lv_before LIKE lo_app->mv_preview.
    DATA lv_definition TYPE string.
    DATA lv_text TYPE i.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA temp322 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp322 ?= mo_test->app( ).
    lo_app = temp322.
    lv_before = lo_app->mv_preview.
    lv_definition = replace( val  = lo_app->mv_definition
                                   sub  = |    DATA vbeln   TYPE string.\n|
                                   with = |    DATA vbeln   TYPE string.\n    DATA route   TYPE string.\n| ).
    cl_abap_unit_assert=>assert_differs( exp = lo_app->mv_definition act = lv_definition ).
    mo_test->set_model( path = `/MV_DEFINITION`
                        val  = lv_definition ).
    mo_test->event( `MODEL` ).
    DATA temp91 TYPE xsdboolean.
    temp91 = boolc( field_index( path = `ROUTE` kind = `VALUE` ) > 0 ).
    cl_abap_unit_assert=>assert_true( temp91 ).
    cl_abap_unit_assert=>assert_initial( mo_test->messages( ) ).

    " used in a text, it prints with its sample value: another file
    lv_text = first_of( zabaputil_cl_util_pdf_form=>cs_type-text ).
    DATA temp323 TYPE string_table.
    CLEAR temp323.
    DATA temp49 LIKE LINE OF temp323.
    temp49 = |{ lv_text - 1 }|.
    INSERT temp49 INTO TABLE temp323.
    mo_test->event( val   = `SELECT`
                    t_arg = temp323 ).
    DATA temp325 TYPE string_table.
    CLEAR temp325.
    DATA temp50 LIKE LINE OF temp325.
    temp50 = |{ field_index( path = `ROUTE` kind = `VALUE` ) - 1 }|.
    INSERT temp50 INTO TABLE temp325.
    mo_test->event( val   = `FIELD`
                    t_arg = temp325 ).
    DATA temp327 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp327 ?= mo_test->app( ).
    lo_app = temp327.
    cl_abap_unit_assert=>assert_differs( exp = lv_before act = lo_app->mv_preview ).
    ls_form = lo_app->form( ).
    FIELD-SYMBOLS <temp328> LIKE LINE OF ls_form-t_element.
    DATA temp329 LIKE sy-tabix.
    temp329 = sy-tabix.
    READ TABLE ls_form-t_element INDEX lv_text ASSIGNING <temp328>.
    sy-tabix = temp329.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    DATA temp92 TYPE xsdboolean.
    temp92 = boolc( <temp328>-text CS `{ROUTE}` ).
    cl_abap_unit_assert=>assert_true( temp92 ).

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
    DATA temp330 TYPE string_table.
    CLEAR temp330.
    DATA temp51 LIKE LINE OF temp330.
    temp51 = |CLASS zcl_half DEFINITION.\n  PUBLIC SECTION.\n    DATA ok TYPE string.\n    DATA half TYPE |.
    INSERT temp51 INTO TABLE temp330.
    INSERT `this is no class` INTO TABLE temp330.
    INSERT `` INTO TABLE temp330.
    lt_source = temp330.
    LOOP AT lt_source INTO lv_source.
      mo_test->set_model( path = `/MV_DEFINITION`
                          val  = lv_source ).
      mo_test->event( `MODEL` ).
      cl_abap_unit_assert=>assert_initial( mo_test->messages( ) ).
      DATA temp332 TYPE REF TO /z2ui5/cl_pdf_editor.
      temp332 ?= mo_test->app( ).
      DATA temp93 TYPE xsdboolean.
      temp93 = boolc( temp332->mv_preview CS `data:application/pdf;base64,` ).
      cl_abap_unit_assert=>assert_true(
          temp93 ).
    ENDLOOP.
    DATA temp333 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp333 ?= mo_test->app( ).
    cl_abap_unit_assert=>assert_initial( temp333->mt_field ).
    cl_abap_unit_assert=>assert_equals( exp = `PDF Form Editor` act = mo_test->model( `/MV_TITLE` ) ).
  ENDMETHOD.

  METHOD field_into_a_text.
    DATA lv_text TYPE i.
    DATA lv_field TYPE i.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA ls_before TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    lv_text = first_of( zabaputil_cl_util_pdf_form=>cs_type-text ).
    DATA temp334 TYPE string_table.
    CLEAR temp334.
    DATA temp52 LIKE LINE OF temp334.
    temp52 = |{ lv_text - 1 }|.
    INSERT temp52 INTO TABLE temp334.
    mo_test->event( val   = `SELECT`
                    t_arg = temp334 ).
    mo_test->set_model( path = `/MS_EDIT/TEXT`
                        val  = `To: ` ).
    lv_field = field_index( path = `ADDRESS-CITY`
                                  kind = `VALUE` ).
    DATA temp336 TYPE string_table.
    CLEAR temp336.
    DATA temp53 LIKE LINE OF temp336.
    temp53 = |{ lv_field - 1 }|.
    INSERT temp53 INTO TABLE temp336.
    mo_test->event( val   = `FIELD`
                    t_arg = temp336 ).
    " behind what was typed in the same roundtrip
    ls_form = form( ).
    FIELD-SYMBOLS <temp338> LIKE LINE OF ls_form-t_element.
    DATA temp339 LIKE sy-tabix.
    temp339 = sy-tabix.
    READ TABLE ls_form-t_element INDEX lv_text ASSIGNING <temp338>.
    sy-tabix = temp339.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `To: {ADDRESS-CITY}` act = <temp338>-text ).
    cl_abap_unit_assert=>assert_equals( exp = `To: {ADDRESS-CITY}` act = mo_test->model( `/MS_EDIT/TEXT` ) ).

    " a value is no property of a box: a hint, nothing changes
    DATA temp340 TYPE string_table.
    CLEAR temp340.
    INSERT `0` INTO TABLE temp340.
    mo_test->event( val   = `SELECT`
                    t_arg = temp340 ).
    ls_before = form( ).
    DATA temp342 TYPE string_table.
    CLEAR temp342.
    DATA temp54 LIKE LINE OF temp342.
    temp54 = |{ lv_field - 1 }|.
    INSERT temp54 INTO TABLE temp342.
    mo_test->event( val   = `FIELD`
                    t_arg = temp342 ).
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
    DATA temp344 TYPE string_table.
    CLEAR temp344.
    DATA temp55 LIKE LINE OF temp344.
    temp55 = |{ lv_table - 1 }|.
    INSERT temp55 INTO TABLE temp344.
    mo_test->event( val   = `FIELD`
                    t_arg = temp344 ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = 1 act = lines( ls_form-t_element ) ).
    FIELD-SYMBOLS <temp346> LIKE LINE OF ls_form-t_element.
    DATA temp347 LIKE sy-tabix.
    temp347 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp346>.
    sy-tabix = temp347.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `TABLE` act = <temp346>-type ).
    FIELD-SYMBOLS <temp348> LIKE LINE OF ls_form-t_element.
    DATA temp349 LIKE sy-tabix.
    temp349 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp348>.
    sy-tabix = temp349.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `T_ITEMS` act = <temp348>-source ).
    FIELD-SYMBOLS <temp350> LIKE LINE OF ls_form-t_element.
    DATA temp351 LIKE sy-tabix.
    temp351 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp350>.
    sy-tabix = temp351.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = 5 act = lines( <temp350>-t_column ) ).
    FIELD-SYMBOLS <temp352> LIKE LINE OF ls_form-t_element.
    DATA temp353 LIKE sy-tabix.
    temp353 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp352>.
    sy-tabix = temp353.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    FIELD-SYMBOLS <temp56> LIKE LINE OF <temp352>-t_column.
    DATA temp57 LIKE sy-tabix.
    temp57 = sy-tabix.
    READ TABLE <temp352>-t_column INDEX 1 ASSIGNING <temp56>.
    sy-tabix = temp57.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `POSNR` act = <temp56>-name ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/TABLE` ) ).

    " a column goes into the selected table once more
    lv_column = field_index( path = `MATNR`
                                   kind = `COLUMN` ).
    DATA temp354 TYPE string_table.
    CLEAR temp354.
    DATA temp58 LIKE LINE OF temp354.
    temp58 = |{ lv_column - 1 }|.
    INSERT temp58 INTO TABLE temp354.
    mo_test->event( val   = `FIELD`
                    t_arg = temp354 ).
    ls_form = form( ).
    FIELD-SYMBOLS <temp356> LIKE LINE OF ls_form-t_element.
    DATA temp357 LIKE sy-tabix.
    temp357 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp356>.
    sy-tabix = temp357.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = 6 act = lines( <temp356>-t_column ) ).
    FIELD-SYMBOLS <temp358> LIKE LINE OF ls_form-t_element.
    DATA temp359 LIKE sy-tabix.
    temp359 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp358>.
    sy-tabix = temp359.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    FIELD-SYMBOLS <temp59> LIKE LINE OF <temp358>-t_column.
    DATA temp60 LIKE sy-tabix.
    temp60 = sy-tabix.
    READ TABLE <temp358>-t_column INDEX 6 ASSIGNING <temp59>.
    sy-tabix = temp60.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `MATNR` act = <temp59>-name ).

    " a position that is no field is ignored
    DATA temp360 TYPE string_table.
    CLEAR temp360.
    INSERT `99` INTO TABLE temp360.
    mo_test->event( val   = `FIELD`
                    t_arg = temp360 ).
    cl_abap_unit_assert=>assert_equals( exp = ls_form act = form( ) ).
  ENDMETHOD.

  METHOD absolute_shows_the_canvas.
    " the sample has a flow: its third pane is the printout
    DATA ls_absolute TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA lv_view TYPE string.
    DATA ls_flow TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA temp94 TYPE xsdboolean.
    temp94 = boolc( mo_test->view_xml( ) CS `<z2ui5_cci:PdfDesigner` ).
    cl_abap_unit_assert=>assert_false( temp94 ).

    DATA temp362 TYPE string_table.
    CLEAR temp362.
    INSERT `DELIVERY_CANVAS` INTO TABLE temp362.
    mo_test->event( val   = `SAMPLE`
                    t_arg = temp362 ).
    ls_absolute = form( ).
    cl_abap_unit_assert=>assert_true( ls_absolute-absolute ).
    lv_view = mo_test->view_xml( ).
    DATA temp95 TYPE xsdboolean.
    temp95 = boolc( lv_view CS `xmlns:z2ui5_cci="z2ui5_cci.cc"` ).
    cl_abap_unit_assert=>assert_true( temp95 ).
    DATA temp96 TYPE xsdboolean.
    temp96 = boolc( lv_view CS `<z2ui5_cci:PdfDesigner` ).
    cl_abap_unit_assert=>assert_true( temp96 ).
    DATA temp97 TYPE xsdboolean.
    temp97 = boolc( lv_view CS `<core:HTML` ).
    cl_abap_unit_assert=>assert_false( temp97 ).

    " and back
    mo_test->event( `SAMPLE` ).
    ls_flow = form( ).
    cl_abap_unit_assert=>assert_false( ls_flow-absolute ).
    DATA temp98 TYPE xsdboolean.
    temp98 = boolc( mo_test->view_xml( ) CS `<z2ui5_cci:PdfDesigner` ).
    cl_abap_unit_assert=>assert_false( temp98 ).
    cl_abap_unit_assert=>assert_equals( exp = `[]` act = mo_test->model( `/MT_DESIGN` ) ).
  ENDMETHOD.

  METHOD canvas_rows_of_the_form.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA lv_table TYPE i.
    DATA lt_value TYPE /z2ui5/cl_pdf_editor=>ty_t_value.
    DATA temp364 TYPE string_table.
    CLEAR temp364.
    INSERT `DELIVERY_CANVAS` INTO TABLE temp364.
    mo_test->event( val   = `SAMPLE`
                    t_arg = temp364 ).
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
    DATA temp366 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp366 ?= mo_test->app( ).
    cl_abap_unit_assert=>assert_equals( exp = lines( ls_form-t_element )
                                        act = lines( temp366->mt_design ) ).
    " what the placeholders show on the canvas
    DATA temp367 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp367 ?= mo_test->app( ).
    lt_value = temp367->mt_value.
    " - the sample values: the class sets none, so a text shows its name
    FIELD-SYMBOLS <temp368> LIKE LINE OF lt_value.
    DATA temp369 LIKE sy-tabix.
    temp369 = sy-tabix.
    READ TABLE lt_value WITH KEY path = `VBELN` ASSIGNING <temp368>.
    sy-tabix = temp369.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `VBELN` act = <temp368>-value ).
    FIELD-SYMBOLS <temp370> LIKE LINE OF lt_value.
    DATA temp371 LIKE sy-tabix.
    temp371 = sy-tabix.
    READ TABLE lt_value WITH KEY path = `ADDRESS-CITY` ASSIGNING <temp370>.
    sy-tabix = temp371.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `CITY` act = <temp370>-value ).
  ENDMETHOD.

  METHOD canvas_moves_an_element.
    DATA lv_before TYPE string.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA temp372 TYPE string_table.
    CLEAR temp372.
    INSERT `DELIVERY_CANVAS` INTO TABLE temp372.
    mo_test->event( val   = `SAMPLE`
                    t_arg = temp372 ).
    DATA temp374 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp374 ?= mo_test->app( ).
    lv_before = temp374->mv_preview.
    mo_test->set_model( path = `/MT_DESIGN/7/X`
                        val  = 35 ).
    mo_test->set_model( path = `/MT_DESIGN/7/Y`
                        val  = `183.25` ).
    mo_test->event( `DESIGN` ).
    ls_form = form( ).
    FIELD-SYMBOLS <temp375> LIKE LINE OF ls_form-t_element.
    DATA temp376 LIKE sy-tabix.
    temp376 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 8 ASSIGNING <temp375>.
    sy-tabix = temp376.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `Closing` act = <temp375>-name ).
    FIELD-SYMBOLS <temp377> LIKE LINE OF ls_form-t_element.
    DATA temp378 LIKE sy-tabix.
    temp378 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 8 ASSIGNING <temp377>.
    sy-tabix = temp378.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = 35 act = <temp377>-x ).
    FIELD-SYMBOLS <temp379> LIKE LINE OF ls_form-t_element.
    DATA temp380 LIKE sy-tabix.
    temp380 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 8 ASSIGNING <temp379>.
    sy-tabix = temp380.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `183.25` act = |{ <temp379>-y }| ).
    " everything the canvas does not draw is still there
    FIELD-SYMBOLS <temp381> LIKE LINE OF ls_form-t_element.
    DATA temp382 LIKE sy-tabix.
    temp382 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 8 ASSIGNING <temp381>.
    sy-tabix = temp382.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `Helvetica` act = <temp381>-font ).
    FIELD-SYMBOLS <temp383> LIKE LINE OF ls_form-t_element.
    DATA temp384 LIKE sy-tabix.
    temp384 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 6 ASSIGNING <temp383>.
    sy-tabix = temp384.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = 5 act = lines( <temp383>-t_column ) ).
    " a drag needs no file: the printout is made when somebody looks at it
    DATA temp385 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp385 ?= mo_test->app( ).
    cl_abap_unit_assert=>assert_equals( exp = lv_before
                                        act = temp385->mv_preview ).
    mo_test->set_model( path = `/MV_VIEW`
                        val  = `PDF` ).
    mo_test->event( `VIEW` ).
    DATA temp386 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp386 ?= mo_test->app( ).
    cl_abap_unit_assert=>assert_differs( exp = lv_before
                                         act = temp386->mv_preview ).
    " or downloads it: the file is the form as it is drawn now
    mo_test->set_model( path = `/MV_VIEW`
                        val  = `CANVAS` ).
    mo_test->event( `VIEW` ).
    DATA temp387 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp387 ?= mo_test->app( ).
    lv_before = temp387->mv_preview.
    mo_test->set_model( path = `/MT_DESIGN/7/X`
                        val  = 50 ).
    mo_test->event( `DESIGN` ).
    mo_test->event( `DOWNLOAD` ).
    DATA temp99 TYPE xsdboolean.
    temp99 = boolc( mo_test->response( ) CS `DOWNLOAD_B64_FILE` ).
    cl_abap_unit_assert=>assert_true( temp99 ).
    DATA temp388 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp388 ?= mo_test->app( ).
    cl_abap_unit_assert=>assert_differs( exp = lv_before
                                         act = temp388->mv_preview ).
  ENDMETHOD.

  METHOD canvas_removes_and_adds.
    DATA lt_design TYPE /z2ui5/cl_pdf_editor=>ty_t_design.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA temp389 TYPE string_table.
    CLEAR temp389.
    INSERT `DELIVERY_CANVAS` INTO TABLE temp389.
    mo_test->event( val   = `SAMPLE`
                    t_arg = temp389 ).
    " the headline is selected, the canvas removes the box before it and
    " draws a new text
    DATA temp391 TYPE string_table.
    CLEAR temp391.
    INSERT `3` INTO TABLE temp391.
    mo_test->event( val   = `SELECT`
                    t_arg = temp391 ).
    DATA temp393 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp393 ?= mo_test->app( ).
    lt_design = temp393->mt_design.
    DELETE lt_design INDEX 2.
    DATA temp394 TYPE /z2ui5/cl_cci_pdf_designer=>ty_s_element.
    CLEAR temp394.
    temp394-type = zabaputil_cl_util_pdf_form=>cs_type-text.
    temp394-name = `field1`.
    temp394-x = 30.
    temp394-y = 200.
    temp394-w = 45.
    temp394-h = 10.
    temp394-text = `Drawn`.
    temp394-size = 13.
    INSERT temp394 INTO TABLE lt_design.
    mo_test->set_model( path = `/MT_DESIGN`
                        val  = lt_design ).
    mo_test->event( `DESIGN` ).

    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = 8 act = lines( ls_form-t_element ) ).
    FIELD-SYMBOLS <temp395> LIKE LINE OF ls_form-t_element.
    DATA temp396 LIKE sy-tabix.
    temp396 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 2 ASSIGNING <temp395>.
    sy-tabix = temp396.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `Address` act = <temp395>-name ).
    FIELD-SYMBOLS <temp397> LIKE LINE OF ls_form-t_element.
    DATA temp398 LIKE sy-tabix.
    temp398 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 8 ASSIGNING <temp397>.
    sy-tabix = temp398.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `Drawn` act = <temp397>-text ).
    FIELD-SYMBOLS <temp399> LIKE LINE OF ls_form-t_element.
    DATA temp400 LIKE sy-tabix.
    temp400 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 8 ASSIGNING <temp399>.
    sy-tabix = temp400.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = 200 act = <temp399>-y ).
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
    DATA temp401 TYPE string_table.
    CLEAR temp401.
    INSERT `DELIVERY_CANVAS` INTO TABLE temp401.
    mo_test->event( val   = `SAMPLE`
                    t_arg = temp401 ).
    lv_table = first_of( zabaputil_cl_util_pdf_form=>cs_type-table ).
    mo_test->set_model( path = |/MT_DESIGN/{ lv_table - 1 }/COLUMNS|
                        val  = |POSNR\|Pos\|20\|R\nARKTX\|Text\|wide\|\n\n\|New\|12.5\|C| ).
    mo_test->event( `DESIGN` ).
    ls_form = form( ).
    FIELD-SYMBOLS <temp403> LIKE LINE OF ls_form-t_element.
    DATA temp404 LIKE sy-tabix.
    temp404 = sy-tabix.
    READ TABLE ls_form-t_element INDEX lv_table ASSIGNING <temp403>.
    sy-tabix = temp404.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    lt_column = <temp403>-t_column.
    cl_abap_unit_assert=>assert_equals( exp = 3 act = lines( lt_column ) ).
    FIELD-SYMBOLS <temp405> LIKE LINE OF lt_column.
    DATA temp406 LIKE sy-tabix.
    temp406 = sy-tabix.
    READ TABLE lt_column INDEX 1 ASSIGNING <temp405>.
    sy-tabix = temp406.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `Pos` act = <temp405>-title ).
    FIELD-SYMBOLS <temp407> LIKE LINE OF lt_column.
    DATA temp408 LIKE sy-tabix.
    temp408 = sy-tabix.
    READ TABLE lt_column INDEX 1 ASSIGNING <temp407>.
    sy-tabix = temp408.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = 20 act = <temp407>-width ).
    " a width that is no number is none, an alignment that is missing is left
    FIELD-SYMBOLS <temp409> LIKE LINE OF lt_column.
    DATA temp410 LIKE sy-tabix.
    temp410 = sy-tabix.
    READ TABLE lt_column INDEX 2 ASSIGNING <temp409>.
    sy-tabix = temp410.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = 0 act = <temp409>-width ).
    FIELD-SYMBOLS <temp411> LIKE LINE OF lt_column.
    DATA temp412 LIKE sy-tabix.
    temp412 = sy-tabix.
    READ TABLE lt_column INDEX 2 ASSIGNING <temp411>.
    sy-tabix = temp412.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `L` act = <temp411>-align ).
    FIELD-SYMBOLS <temp413> LIKE LINE OF lt_column.
    DATA temp414 LIKE sy-tabix.
    temp414 = sy-tabix.
    READ TABLE lt_column INDEX 3 ASSIGNING <temp413>.
    sy-tabix = temp414.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_initial( <temp413>-name ).
    FIELD-SYMBOLS <temp415> LIKE LINE OF lt_column.
    DATA temp416 LIKE sy-tabix.
    temp416 = sy-tabix.
    READ TABLE lt_column INDEX 3 ASSIGNING <temp415>.
    sy-tabix = temp416.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `12.50` act = |{ <temp415>-width }| ).
    FIELD-SYMBOLS <temp417> LIKE LINE OF lt_column.
    DATA temp418 LIKE sy-tabix.
    temp418 = sy-tabix.
    READ TABLE lt_column INDEX 3 ASSIGNING <temp417>.
    sy-tabix = temp418.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `C` act = <temp417>-align ).
  ENDMETHOD.

  METHOD canvas_and_properties.
    " the closing line is selected and dragged; its properties on screen
    " still say where it was - they do not put it back
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA temp419 TYPE string_table.
    CLEAR temp419.
    INSERT `DELIVERY_CANVAS` INTO TABLE temp419.
    mo_test->event( val   = `SAMPLE`
                    t_arg = temp419 ).
    DATA temp421 TYPE string_table.
    CLEAR temp421.
    INSERT `7` INTO TABLE temp421.
    mo_test->event( val   = `SELECT`
                    t_arg = temp421 ).
    cl_abap_unit_assert=>assert_equals( exp = `156.00` act = mo_test->model( `/MS_EDIT/Y` ) ).
    mo_test->set_model( path = `/MT_DESIGN/7/Y`
                        val  = 200 ).
    mo_test->event( `DESIGN` ).
    ls_form = form( ).
    FIELD-SYMBOLS <temp423> LIKE LINE OF ls_form-t_element.
    DATA temp424 LIKE sy-tabix.
    temp424 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 8 ASSIGNING <temp423>.
    sy-tabix = temp424.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = 200 act = <temp423>-y ).
    cl_abap_unit_assert=>assert_equals( exp = `200.00` act = mo_test->model( `/MS_EDIT/Y` ) ).

    " typed and drawn in one roundtrip: both arrive
    mo_test->set_model( path = `/MS_EDIT/TEXT`
                        val  = `Typed` ).
    mo_test->set_model( path = `/MT_DESIGN/7/X`
                        val  = 40 ).
    mo_test->event( `APPLY` ).
    ls_form = form( ).
    FIELD-SYMBOLS <temp425> LIKE LINE OF ls_form-t_element.
    DATA temp426 LIKE sy-tabix.
    temp426 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 8 ASSIGNING <temp425>.
    sy-tabix = temp426.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `Typed` act = <temp425>-text ).
    FIELD-SYMBOLS <temp427> LIKE LINE OF ls_form-t_element.
    DATA temp428 LIKE sy-tabix.
    temp428 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 8 ASSIGNING <temp427>.
    sy-tabix = temp428.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = 40 act = <temp427>-x ).
    FIELD-SYMBOLS <temp429> LIKE LINE OF ls_form-t_element.
    DATA temp430 LIKE sy-tabix.
    temp430 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 8 ASSIGNING <temp429>.
    sy-tabix = temp430.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = 200 act = <temp429>-y ).

    " a position typed into the properties moves the element on the canvas
    mo_test->set_model( path = `/MS_EDIT/Y`
                        val  = 210 ).
    mo_test->event( `APPLY` ).
    ls_form = form( ).
    FIELD-SYMBOLS <temp431> LIKE LINE OF ls_form-t_element.
    DATA temp432 LIKE sy-tabix.
    temp432 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 8 ASSIGNING <temp431>.
    sy-tabix = temp432.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = 210 act = <temp431>-y ).
    cl_abap_unit_assert=>assert_equals( exp = `210.00` act = mo_test->model( `/MT_DESIGN/7/Y` ) ).
  ENDMETHOD.

  METHOD canvas_before_any_event.
    " a button pressed before the canvas raised its own event: what was
    " drawn is not lost
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA temp433 TYPE string_table.
    CLEAR temp433.
    INSERT `DELIVERY_CANVAS` INTO TABLE temp433.
    mo_test->event( val   = `SAMPLE`
                    t_arg = temp433 ).
    mo_test->set_model( path = `/MT_DESIGN/1/W`
                        val  = 90 ).
    mo_test->event( `ADD_LINE` ).
    " the new line went in behind the selected element, before the box
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = 9 act = lines( ls_form-t_element ) ).
    FIELD-SYMBOLS <temp435> LIKE LINE OF ls_form-t_element.
    DATA temp436 LIKE sy-tabix.
    temp436 = sy-tabix.
    READ TABLE ls_form-t_element WITH KEY name = `Address window` ASSIGNING <temp435>.
    sy-tabix = temp436.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = 90 act = <temp435>-w ).
  ENDMETHOD.

  METHOD printout_instead_of_canvas.
    DATA lv_view TYPE string.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA temp437 TYPE string_table.
    CLEAR temp437.
    INSERT `DELIVERY_CANVAS` INTO TABLE temp437.
    mo_test->event( val   = `SAMPLE`
                    t_arg = temp437 ).
    mo_test->set_model( path = `/MV_VIEW`
                        val  = `PDF` ).
    mo_test->event( `VIEW` ).
    lv_view = mo_test->view_xml( ).
    DATA temp100 TYPE xsdboolean.
    temp100 = boolc( lv_view CS `<core:HTML` ).
    cl_abap_unit_assert=>assert_true( temp100 ).
    DATA temp101 TYPE xsdboolean.
    temp101 = boolc( lv_view CS `<z2ui5_cci:PdfDesigner` ).
    cl_abap_unit_assert=>assert_false( temp101 ).
    DATA temp439 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp439 ?= mo_test->app( ).
    DATA temp102 TYPE xsdboolean.
    temp102 = boolc( temp439->mv_preview CS `data:application/pdf;base64,` ).
    cl_abap_unit_assert=>assert_true(
        temp102 ).

    " there is no canvas on screen: its rows are nobody's to change
    mo_test->set_model( path = `/MT_DESIGN/1/W`
                        val  = 90 ).
    mo_test->event( `APPLY` ).
    ls_form = form( ).
    FIELD-SYMBOLS <temp440> LIKE LINE OF ls_form-t_element.
    DATA temp441 LIKE sy-tabix.
    temp441 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 2 ASSIGNING <temp440>.
    sy-tabix = temp441.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = 85 act = <temp440>-w ).

    mo_test->set_model( path = `/MV_VIEW`
                        val  = `CANVAS` ).
    mo_test->event( `VIEW` ).
    DATA temp103 TYPE xsdboolean.
    temp103 = boolc( mo_test->view_xml( ) CS `<z2ui5_cci:PdfDesigner` ).
    cl_abap_unit_assert=>assert_true( temp103 ).
  ENDMETHOD.

  METHOD view_stays_with_the_sample.
    DATA lv_view TYPE string.
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.

    " the printout of a drawn form, chosen with the switch
    DATA temp442 TYPE string_table.
    CLEAR temp442.
    INSERT `DELIVERY_CANVAS` INTO TABLE temp442.
    mo_test->event( val   = `SAMPLE`
                    t_arg = temp442 ).
    lo_app ?= mo_test->app( ).
    cl_abap_unit_assert=>assert_equals( exp = `CANVAS` act = lo_app->mv_view ).
    mo_test->set_model( path = `/MV_VIEW`
                        val  = `PDF` ).
    mo_test->event( `VIEW` ).
    lv_view = mo_test->view_xml( ).
    DATA temp104 TYPE xsdboolean.
    temp104 = boolc( lv_view CS `<z2ui5_cci:PdfDesigner` ).
    cl_abap_unit_assert=>assert_false( temp104 ).

    " a form of the flow has the printout only, and the switch says so
    DATA temp444 TYPE string_table.
    CLEAR temp444.
    INSERT `PAYMENT_ADVICE` INTO TABLE temp444.
    mo_test->event( val   = `SAMPLE`
                    t_arg = temp444 ).
    lo_app ?= mo_test->app( ).
    cl_abap_unit_assert=>assert_equals( exp = `PDF` act = lo_app->mv_view ).
    DATA temp105 TYPE xsdboolean.
    temp105 = boolc( mo_test->view_xml( ) CS `<SegmentedButton` ).
    cl_abap_unit_assert=>assert_true( temp105 ).

    " the next drawn form opens as the printout still - the choice stays
    DATA temp446 TYPE string_table.
    CLEAR temp446.
    INSERT `STATEMENT` INTO TABLE temp446.
    mo_test->event( val   = `SAMPLE`
                    t_arg = temp446 ).
    lv_view = mo_test->view_xml( ).
    DATA temp106 TYPE xsdboolean.
    temp106 = boolc( lv_view CS `<z2ui5_cci:PdfDesigner` ).
    cl_abap_unit_assert=>assert_false( temp106 ).
    lo_app ?= mo_test->app( ).
    cl_abap_unit_assert=>assert_equals( exp = `PDF` act = lo_app->mv_view ).

    " and back to the canvas
    mo_test->set_model( path = `/MV_VIEW`
                        val  = `CANVAS` ).
    mo_test->event( `VIEW` ).
    DATA temp107 TYPE xsdboolean.
    temp107 = boolc( mo_test->view_xml( ) CS `<z2ui5_cci:PdfDesigner` ).
    cl_abap_unit_assert=>assert_true( temp107 ).
  ENDMETHOD.

  METHOD layout_is_a_form_property.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    mo_test->set_model( path = `/MS_HEAD/ABSOLUTE`
                        val  = abap_true ).
    mo_test->event( `LAYOUT` ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_true( ls_form-absolute ).
    DATA temp108 TYPE xsdboolean.
    temp108 = boolc( mo_test->view_xml( ) CS `<z2ui5_cci:PdfDesigner` ).
    cl_abap_unit_assert=>assert_true( temp108 ).
    DATA temp448 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp448 ?= mo_test->app( ).
    cl_abap_unit_assert=>assert_equals( exp = lines( ls_form-t_element )
                                        act = lines( temp448->mt_design ) ).
    " a new form keeps the layout
    mo_test->event( `NEW` ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_true( ls_form-absolute ).
  ENDMETHOD.

  METHOD add_on_the_canvas.
    " a new element of an absolute form has a place and a size
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA temp449 TYPE string_table.
    CLEAR temp449.
    INSERT `DELIVERY_CANVAS` INTO TABLE temp449.
    mo_test->event( val   = `SAMPLE`
                    t_arg = temp449 ).
    mo_test->event( `NEW` ).
    mo_test->event( `ADD_TEXT` ).
    mo_test->event( `ADD_LINE` ).
    mo_test->event( `ADD_TABLE` ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = 3 act = lines( ls_form-t_element ) ).
    FIELD-SYMBOLS <temp451> LIKE LINE OF ls_form-t_element.
    DATA temp452 LIKE sy-tabix.
    temp452 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp451>.
    sy-tabix = temp452.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = 20 act = <temp451>-x ).
    FIELD-SYMBOLS <temp453> LIKE LINE OF ls_form-t_element.
    DATA temp454 LIKE sy-tabix.
    temp454 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp453>.
    sy-tabix = temp454.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = 20 act = <temp453>-y ).
    FIELD-SYMBOLS <temp455> LIKE LINE OF ls_form-t_element.
    DATA temp456 LIKE sy-tabix.
    temp456 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp455>.
    sy-tabix = temp456.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = 80 act = <temp455>-w ).
    FIELD-SYMBOLS <temp457> LIKE LINE OF ls_form-t_element.
    DATA temp458 LIKE sy-tabix.
    temp458 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 2 ASSIGNING <temp457>.
    sy-tabix = temp458.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = 100 act = <temp457>-w ).
    FIELD-SYMBOLS <temp459> LIKE LINE OF ls_form-t_element.
    DATA temp460 LIKE sy-tabix.
    temp460 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 3 ASSIGNING <temp459>.
    sy-tabix = temp460.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = 20 act = <temp459>-h ).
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
    DATA temp461 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp461 ?= mo_test->app( ).
    lo_app = temp461.
    lv_code = lo_app->mv_code.
    cl_abap_unit_assert=>assert_equals( exp = 0
                                        act = find( val = lv_code
                                                    sub = lo_app->mv_definition ) ).
    DATA temp109 TYPE xsdboolean.
    temp109 = boolc( lv_code CS |ENDCLASS.\n\nCLASS zcl_delivery_note IMPLEMENTATION.\n\n| ).
    cl_abap_unit_assert=>assert_true( temp109 ).
    DATA temp110 TYPE xsdboolean.
    temp110 = boolc( lv_code CS |  METHOD zabaputil_if_util_pdf_data~get.\n\n    result = `<form version="1">| ).
    cl_abap_unit_assert=>assert_true( temp110 ).
    cl_abap_unit_assert=>assert_equals( exp = 1 act = count( val = lv_code sub = `~get.` ) ).
    " the class names the form: the text carries neither name
    DATA temp111 TYPE xsdboolean.
    temp111 = boolc( lv_code CS `DATA_CLASS` ).
    cl_abap_unit_assert=>assert_false( temp111 ).
    " nothing a line of source could not hold, nothing a system would trim
    SPLIT lv_code AT |\n| INTO TABLE lt_line.
    DATA lv_line LIKE LINE OF lt_line.
    LOOP AT lt_line INTO lv_line.
      DATA temp112 TYPE xsdboolean.
      temp112 = boolc( strlen( lv_line ) <= 130 ).
      cl_abap_unit_assert=>assert_true( temp112 ).
      cl_abap_unit_assert=>assert_differs( exp = ` ` act = substring( val = lv_line && `.` off = strlen( lv_line ) ) ).
    ENDLOOP.

    " the call: an instance, a value for every attribute, one call
    lv_call = lo_app->mv_call.
    DATA temp113 TYPE xsdboolean.
    temp113 = boolc( lv_call CS |DATA(lo_form) = NEW zcl_delivery_note( ).\n| ).
    cl_abap_unit_assert=>assert_true( temp113 ).
    DATA temp114 TYPE xsdboolean.
    temp114 = boolc( lv_call CS |lo_form->vbeln = `...`.\n| ).
    cl_abap_unit_assert=>assert_true( temp114 ).
    DATA temp115 TYPE xsdboolean.
    temp115 = boolc( lv_call CS |lo_form->address-city = `...`.\n| ).
    cl_abap_unit_assert=>assert_true( temp115 ).
    DATA temp116 TYPE xsdboolean.
    temp116 = boolc( lv_call CS |INSERT VALUE #( posnr = 1\n| ).
    cl_abap_unit_assert=>assert_true( temp116 ).
    DATA temp117 TYPE xsdboolean.
    temp117 = boolc( lv_call CS |DATA(lv_pdf) = zabaputil_cl_util_pdf_form=>print( lo_form ).\n| ).
    cl_abap_unit_assert=>assert_true( temp117 ).

    " on screen as source, each with its copy button - the call also for
    " a release before 7.40
    lv_popup = mo_test->popup_xml( ).
    cl_abap_unit_assert=>assert_equals( exp = 3 act = count( val = lv_popup sub = `<code:CodeEditor` ) ).
    DATA temp118 TYPE xsdboolean.
    temp118 = boolc( lv_popup CS `CODE_COPY` ).
    cl_abap_unit_assert=>assert_true( temp118 ).
    DATA temp119 TYPE xsdboolean.
    temp119 = boolc( lv_popup CS `CALL_COPY` ).
    cl_abap_unit_assert=>assert_true( temp119 ).
    DATA temp120 TYPE xsdboolean.
    temp120 = boolc( lv_popup CS `type="Information"` ).
    cl_abap_unit_assert=>assert_true( temp120 ).
  ENDMETHOD.

  METHOD code_reads_as_the_form.
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA ls_read TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    " a text with everything a literal and XML have a meaning for
    mo_test->set_model( path = `/MS_EDIT/TEXT`
                        val  = |a `tick` and ``two``, <b> & "c" 'd'\nnext line \{VBELN\} `| ).
    mo_test->event( `APPLY` ).
    DATA temp462 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp462 ?= mo_test->app( ).
    lo_app = temp462.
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
    DATA temp463 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp463 ?= mo_test->app( ).
    lo_app = temp463.
    lv_code = lo_app->code( ).
    DATA temp121 TYPE xsdboolean.
    temp121 = boolc( count( val = lv_code sub = `result = result &&` ) >= 2 ).
    cl_abap_unit_assert=>assert_true( temp121 ).
    ls_form = lo_app->form( ).
    ls_read = zabaputil_cl_util_pdf_form=>parse( zabaputil_cl_util_pdf_source=>form_text( lv_code ) ).
    cl_abap_unit_assert=>assert_equals( exp = ls_form-t_element act = ls_read-t_element ).
  ENDMETHOD.

  METHOD code_is_copied.
    DATA lv_response TYPE string.
    mo_test->event( `CODE` ).
    mo_test->event( `CODE_COPY` ).
    lv_response = mo_test->response( ).
    DATA temp122 TYPE xsdboolean.
    temp122 = boolc( lv_response CS `CLIPBOARD_COPY` ).
    cl_abap_unit_assert=>assert_true( temp122 ).
    DATA temp123 TYPE xsdboolean.
    temp123 = boolc( lv_response CS `zcl_delivery_note IMPLEMENTATION` ).
    cl_abap_unit_assert=>assert_true( temp123 ).
    mo_test->event( `CALL_COPY` ).
    lv_response = mo_test->response( ).
    DATA temp124 TYPE xsdboolean.
    temp124 = boolc( lv_response CS `CLIPBOARD_COPY` ).
    cl_abap_unit_assert=>assert_true( temp124 ).
    DATA temp125 TYPE xsdboolean.
    temp125 = boolc( lv_response CS `=>print( lo_form )` ).
    cl_abap_unit_assert=>assert_true( temp125 ).
  ENDMETHOD.

  METHOD paste_opens_a_form.
    DATA lv_source TYPE string.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    mo_test->event( `PASTE` ).
    DATA temp126 TYPE xsdboolean.
    temp126 = boolc( mo_test->popup_xml( ) CS `PASTE_OPEN` ).
    cl_abap_unit_assert=>assert_true( temp126 ).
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
    FIELD-SYMBOLS <temp464> LIKE LINE OF ls_form-t_element.
    DATA temp465 LIKE sy-tabix.
    temp465 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp464>.
    sy-tabix = temp465.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `Pasted` act = <temp464>-text ).
    FIELD-SYMBOLS <temp466> LIKE LINE OF ls_form-t_element.
    DATA temp467 LIKE sy-tabix.
    temp467 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp466>.
    sy-tabix = temp467.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = 10 act = <temp466>-x ).
    " a method alone: the class in the editor is still the class of the form
    cl_abap_unit_assert=>assert_equals( exp = `ZCL_DELIVERY_NOTE` act = ls_form-data_class ).
    " an absolute form: the canvas
    DATA temp127 TYPE xsdboolean.
    temp127 = boolc( mo_test->view_xml( ) CS `<z2ui5_cci:PdfDesigner` ).
    cl_abap_unit_assert=>assert_true( temp127 ).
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
    DATA temp468 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp468 ?= mo_test->app( ).
    lv_definition = temp468->mv_definition.
    cl_abap_unit_assert=>assert_equals( exp = zabaputil_cl_util_pdf_source=>definition( a_class( ) ) act = lv_definition ).
    DATA temp128 TYPE xsdboolean.
    temp128 = boolc( lv_definition CS `IMPLEMENTATION` ).
    cl_abap_unit_assert=>assert_false( temp128 ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = `A5` act = ls_form-format ).
    FIELD-SYMBOLS <temp469> LIKE LINE OF ls_form-t_element.
    DATA temp470 LIKE sy-tabix.
    temp470 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp469>.
    sy-tabix = temp470.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `No. {VBELN}` act = <temp469>-text ).
    DATA temp129 TYPE xsdboolean.
    temp129 = boolc( field_index( path = `VBELN` kind = `VALUE` ) > 0 ).
    cl_abap_unit_assert=>assert_true( temp129 ).
    DATA temp130 TYPE xsdboolean.
    temp130 = boolc( field_index( path = `T_ITEMS` kind = `TABLE` ) > 0 ).
    cl_abap_unit_assert=>assert_true( temp130 ).
    DATA temp131 TYPE xsdboolean.
    temp131 = boolc( field_index( path = `ARKTX` kind = `COLUMN` ) > 0 ).
    cl_abap_unit_assert=>assert_true( temp131 ).
    " nothing can be created of it: the printout shows the placeholders
    DATA temp471 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp471 ?= mo_test->app( ).
    DATA temp132 TYPE xsdboolean.
    temp132 = boolc( temp471->mv_preview CS `data:application/pdf;base64,` ).
    cl_abap_unit_assert=>assert_true(
        temp132 ).

    " the form is changed - a field of the class into the text - and Code
    " hands the class back: all of it, with the form of now in its get( )
    DATA temp472 TYPE string_table.
    CLEAR temp472.
    INSERT `0` INTO TABLE temp472.
    mo_test->event( val   = `SELECT`
                    t_arg = temp472 ).
    mo_test->set_model( path = `/MS_EDIT/TEXT`
                        val  = `Delivery {VBELN}` ).
    mo_test->event( `CODE` ).
    cl_abap_unit_assert=>assert_initial( mo_test->messages( ) ).
    DATA temp474 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp474 ?= mo_test->app( ).
    lo_app = temp474.
    lv_code = lo_app->mv_code.
    DATA temp133 TYPE xsdboolean.
    temp133 = boolc( lv_code CS `CLASS zcl_not_here DEFINITION PUBLIC FINAL CREATE PUBLIC.` ).
    cl_abap_unit_assert=>assert_true( temp133 ).
    DATA temp134 TYPE xsdboolean.
    temp134 = boolc( lv_code CS `    DATA t_items TYPE ty_t_item.` ).
    cl_abap_unit_assert=>assert_true( temp134 ).
    DATA temp135 TYPE xsdboolean.
    temp135 = boolc( lv_code CS |  METHOD read.\n    vbeln = `1`.\n  ENDMETHOD.| ).
    cl_abap_unit_assert=>assert_true( temp135 ).
    " the method of the class's own interface, once
    cl_abap_unit_assert=>assert_equals( exp = 1 act = count( val = lv_code sub = `METHOD zmy_if_pdf_data~get.` ) ).
    DATA temp136 TYPE xsdboolean.
    temp136 = boolc( lv_code CS `No. {VBELN}` ).
    cl_abap_unit_assert=>assert_false( temp136 ).
    ls_read = zabaputil_cl_util_pdf_form=>parse( zabaputil_cl_util_pdf_source=>form_text( lv_code ) ).
    ls_form = lo_app->form( ).
    FIELD-SYMBOLS <temp475> LIKE LINE OF ls_read-t_element.
    DATA temp476 LIKE sy-tabix.
    temp476 = sy-tabix.
    READ TABLE ls_read-t_element INDEX 1 ASSIGNING <temp475>.
    sy-tabix = temp476.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `Delivery {VBELN}` act = <temp475>-text ).
    cl_abap_unit_assert=>assert_equals( exp = ls_form-t_element act = ls_read-t_element ).
    " the call of this class
    DATA temp137 TYPE xsdboolean.
    temp137 = boolc( lo_app->mv_call CS |DATA(lo_form) = NEW zcl_not_here( ).\n| ).
    cl_abap_unit_assert=>assert_true( temp137 ).

    " what comes out goes in again
    mo_test->event( `PASTE` ).
    mo_test->set_model( path = `/MV_PASTE`
                        val  = lv_code ).
    mo_test->event( `PASTE_OPEN` ).
    ls_form = form( ).
    FIELD-SYMBOLS <temp477> LIKE LINE OF ls_form-t_element.
    DATA temp478 LIKE sy-tabix.
    temp478 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp477>.
    sy-tabix = temp478.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `Delivery {VBELN}` act = <temp477>-text ).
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
    DATA temp479 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp479 ?= mo_test->app( ).
    lt_field = temp479->mt_field.
    FIELD-SYMBOLS <temp480> LIKE LINE OF lt_field.
    DATA temp481 LIKE sy-tabix.
    temp481 = sy-tabix.
    READ TABLE lt_field INDEX 1 ASSIGNING <temp480>.
    sy-tabix = temp481.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `NAME` act = <temp480>-path ).

    mo_test->event( `ADD_TEXT` ).
    DATA temp482 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp482 ?= mo_test->app( ).
    lv_code = temp482->code( ).
    DATA temp138 TYPE xsdboolean.
    temp138 = boolc( lv_code CS |endclass.\n\nCLASS zcl_new_form IMPLEMENTATION.\n\n  METHOD zmy_if_pdf_data~get.| ).
    cl_abap_unit_assert=>assert_true( temp138 ).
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
    DATA temp483 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp483 ?= mo_test->app( ).
    lo_app = temp483.
    lv_code = lo_app->mv_code.
    cl_abap_unit_assert=>assert_equals( exp = 0
                                        act = find( val = lv_code
                                                    sub = `CLASS zcl_my_form DEFINITION` ) ).
    DATA temp139 TYPE xsdboolean.
    temp139 = boolc( lv_code CS |    DATA order_id TYPE string.\n| ).
    cl_abap_unit_assert=>assert_true( temp139 ).
    DATA temp140 TYPE xsdboolean.
    temp140 = boolc( lv_code CS |    DATA customer TYPE ty_s_customer.\n| ).
    cl_abap_unit_assert=>assert_true( temp140 ).
    DATA temp141 TYPE xsdboolean.
    temp141 = boolc( lo_app->mv_call CS |lo_form->customer-name = `...`.\n| ).
    cl_abap_unit_assert=>assert_true( temp141 ).
    DATA temp142 TYPE xsdboolean.
    temp142 = boolc( mo_test->popup_xml( ) CS `There is no class in the editor` ).
    cl_abap_unit_assert=>assert_true( temp142 ).

    mo_test->event( `PASTE` ).
    mo_test->set_model( path = `/MV_PASTE`
                        val  = lv_code ).
    mo_test->event( `PASTE_OPEN` ).
    cl_abap_unit_assert=>assert_equals( exp = `PDF Form Editor: zcl_my_form` act = mo_test->model( `/MV_TITLE` ) ).
    DATA temp143 TYPE xsdboolean.
    temp143 = boolc( field_index( path = `ORDER_ID` kind = `VALUE` ) > 0 ).
    cl_abap_unit_assert=>assert_true( temp143 ).
    DATA temp144 TYPE xsdboolean.
    temp144 = boolc( field_index( path = `CUSTOMER-NAME` kind = `VALUE` ) > 0 ).
    cl_abap_unit_assert=>assert_true( temp144 ).
    ls_form = form( ).
    FIELD-SYMBOLS <temp484> LIKE LINE OF ls_form-t_element.
    DATA temp485 LIKE sy-tabix.
    temp485 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp484>.
    sy-tabix = temp485.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `Order {ORDER_ID} for {CUSTOMER-NAME}` act = <temp484>-text ).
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
    DATA temp486 TYPE /z2ui5/cl_pdf_samples=>ty_t_sample.
    temp486 = /z2ui5/cl_pdf_samples=>list( ).
    LOOP AT temp486 INTO ls_sample.
      DATA temp487 TYPE string_table.
      CLEAR temp487.
      INSERT ls_sample-id INTO TABLE temp487.
      mo_test->event( val   = `SAMPLE`
                      t_arg = temp487 ).
      cl_abap_unit_assert=>assert_initial( act = mo_test->messages( )
                                           msg = ls_sample-id ).
      DATA temp489 TYPE REF TO /z2ui5/cl_pdf_editor.
      temp489 ?= mo_test->app( ).
      lo_app = temp489.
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
      DATA temp145 TYPE xsdboolean.
      temp145 = boolc( lo_app->mv_preview CS `data:application/pdf;base64,` ).
      cl_abap_unit_assert=>assert_true( act = temp145
                                        msg = ls_sample-id ).
      " a drawn form is on the canvas, one that flows shows its printout
      lv_view = mo_test->view_xml( ).
      DATA temp146 TYPE xsdboolean.
      temp146 = boolc( lv_view CS `<z2ui5_cci:PdfDesigner` ).
      cl_abap_unit_assert=>assert_equals( exp = ls_sample_form-absolute
                                          act = temp146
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
    DATA temp490 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp490 ?= mo_test->app( ).
    lo_app = temp490.
    mo_test->set_model( path = `/MV_DEFINITION`
                        val  = replace( val  = lo_app->mv_definition
                                        sub  = |    INTERFACES zabaputil_if_util_pdf_data.\n|
                                        with = `` ) ).
    mo_test->event( `CODE` ).
    lv_popup = mo_test->popup_xml( ).
    DATA temp147 TYPE xsdboolean.
    temp147 = boolc( lv_popup CS `type="Warning"` ).
    cl_abap_unit_assert=>assert_true( temp147 ).
    DATA temp148 TYPE xsdboolean.
    temp148 = boolc( lv_popup CS `INTERFACES zabaputil_if_util_pdf_data.` ).
    cl_abap_unit_assert=>assert_true( temp148 ).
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
    DATA temp491 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp491 ?= mo_test->app( ).
    lo_app = temp491.
    mo_test->set_model( path = `/MV_DEFINITION`
                        val  = replace( val  = lo_app->mv_definition
                                        sub  = |    DATA vbeln   TYPE string.\n|
                                        with = |    DATA vbeln   TYPE string.\n    DATA added   TYPE i.\n| ) ).
    mo_test->event( `MODEL` ).
    DATA temp492 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp492 ?= mo_test->app( ).
    lo_app = temp492.
    lv_code = lo_app->code( ).
    DATA temp149 TYPE xsdboolean.
    temp149 = boolc( lv_code CS |    DATA added   TYPE i.\n| ).
    cl_abap_unit_assert=>assert_true( temp149 ).
    DATA temp150 TYPE xsdboolean.
    temp150 = boolc( lv_code CS |  METHOD read.\n    vbeln = `1`.\n  ENDMETHOD.| ).
    cl_abap_unit_assert=>assert_true( temp150 ).
    cl_abap_unit_assert=>assert_equals( exp = 1 act = count( val = lv_code sub = `CLASS zcl_not_here IMPLEMENTATION.` ) ).
    cl_abap_unit_assert=>assert_equals( exp = 1 act = count( val = lv_code sub = `METHOD zmy_if_pdf_data~get.` ) ).
    DATA temp151 TYPE xsdboolean.
    temp151 = boolc( lo_app->call( ) CS |lo_form->added = 1.\n| ).
    cl_abap_unit_assert=>assert_true( temp151 ).

    " a sample afterwards is a class of its own: nothing of the import is left
    DATA temp493 TYPE string_table.
    CLEAR temp493.
    INSERT `LETTER` INTO TABLE temp493.
    mo_test->event( val   = `SAMPLE`
                    t_arg = temp493 ).
    DATA temp495 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp495 ?= mo_test->app( ).
    lv_code = temp495->code( ).
    DATA temp152 TYPE xsdboolean.
    temp152 = boolc( lv_code CS `METHOD read.` ).
    cl_abap_unit_assert=>assert_false( temp152 ).
    DATA temp153 TYPE xsdboolean.
    temp153 = boolc( lv_code CS `CLASS zcl_letter IMPLEMENTATION.` ).
    cl_abap_unit_assert=>assert_true( temp153 ).
  ENDMETHOD.


  METHOD barcode_and_image.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    " the two kinds of element a warehouse document needs
    mo_test->event( `NEW` ).
    mo_test->event( `ADD_BARCODE` ).
    ls_form = form( ).
    FIELD-SYMBOLS <temp496> LIKE LINE OF ls_form-t_element.
    DATA temp497 LIKE sy-tabix.
    temp497 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp496>.
    sy-tabix = temp497.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `BARCODE` act = <temp496>-type ).
    " the first value of the class is what it encodes
    FIELD-SYMBOLS <temp498> LIKE LINE OF ls_form-t_element.
    DATA temp499 LIKE sy-tabix.
    temp499 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp498>.
    sy-tabix = temp499.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `{VBELN}` act = <temp498>-text ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/BARCODE` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MS_SHOW/TEXT` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/HEIGHT` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `sap-icon://bar-code` act = mo_test->model( `/MT_LIST/0/ICON` ) ).

    mo_test->event( `ADD_IMAGE` ).
    ls_form = form( ).
    FIELD-SYMBOLS <temp500> LIKE LINE OF ls_form-t_element.
    DATA temp501 LIKE sy-tabix.
    temp501 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 2 ASSIGNING <temp500>.
    sy-tabix = temp501.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `IMAGE` act = <temp500>-type ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/IMAGE` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MS_SHOW/BYTES` ) ).
    " the view has the picker of a file
    DATA temp154 TYPE xsdboolean.
    temp154 = boolc( mo_test->view_xml( ) CS `<z2ui5:FileUploader` ).
    cl_abap_unit_assert=>assert_true( temp154 ).
    " and the form prints: an image without bytes is left out
    cl_abap_unit_assert=>assert_initial( mo_test->messages( ) ).
    DATA temp155 TYPE xsdboolean.
    temp155 = boolc( mo_test->model( `/MV_PREVIEW` ) CS `data:application/pdf;base64,` ).
    cl_abap_unit_assert=>assert_true( temp155 ).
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
    FIELD-SYMBOLS <temp502> LIKE LINE OF ls_form-t_element.
    DATA temp503 LIKE sy-tabix.
    temp503 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp502>.
    sy-tabix = temp503.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    ls_image = <temp502>.
    cl_abap_unit_assert=>assert_equals( exp = lv_logo act = ls_image-image ).
    cl_abap_unit_assert=>assert_equals( exp = `logo.png` act = ls_image-name ).
    " 160 pixels at 96 per inch
    cl_abap_unit_assert=>assert_equals( exp = `42.33` act = |{ ls_image-w }| ).
    cl_abap_unit_assert=>assert_equals( exp = ls_image-w act = ls_image-h ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/BYTES` ) ).
    DATA temp156 TYPE xsdboolean.
    temp156 = boolc( mo_test->model( `/MS_EDIT/IMAGE_INFO` ) CS `PNG, 160 x 160 pixels` ).
    cl_abap_unit_assert=>assert_true( temp156 ).

    mo_test->event( `IMAGE_CLEAR` ).
    ls_form = form( ).
    FIELD-SYMBOLS <temp504> LIKE LINE OF ls_form-t_element.
    DATA temp505 LIKE sy-tabix.
    temp505 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp504>.
    sy-tabix = temp505.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_initial( <temp504>-image ).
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
    FIELD-SYMBOLS <temp506> LIKE LINE OF ls_form-t_element.
    DATA temp507 LIKE sy-tabix.
    temp507 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp506>.
    sy-tabix = temp507.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_initial( <temp506>-image ).
    DATA temp157 TYPE xsdboolean.
    temp157 = boolc( mo_test->response( ) CS `anim.gif` ).
    cl_abap_unit_assert=>assert_true( temp157 ).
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
    DATA temp508 TYPE string_table.
    CLEAR temp508.
    DATA temp61 LIKE LINE OF temp508.
    temp61 = |{ lv_index }|.
    INSERT temp61 INTO TABLE temp508.
    mo_test->event( val   = `SELECT`
                    t_arg = temp508 ).
    mo_test->set_model( path = `/MS_EDIT/TEXT`
                        val  = `Delivery note {VBELNX}` ).
    mo_test->event( `APPLY` ).
    cl_abap_unit_assert=>assert_equals( exp = `Warning` act = mo_test->model( |/MT_LIST/{ lv_index }/STATE| ) ).
    cl_abap_unit_assert=>assert_equals( exp = `VBELNX` act = mo_test->model( |/MT_LIST/{ lv_index }/STATUS| ) ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/UNKNOWN` ) ).
    DATA temp158 TYPE xsdboolean.
    temp158 = boolc( mo_test->model( `/MV_UNKNOWN` ) CS `VBELNX` ).
    cl_abap_unit_assert=>assert_true( temp158 ).
    cl_abap_unit_assert=>assert_equals( exp = `None` act = mo_test->model( `/MT_LIST/0/STATE` ) ).
    mo_test->event( `CODE` ).
    DATA temp159 TYPE xsdboolean.
    temp159 = boolc( mo_test->model( `/MV_UNKNOWN_ALL` ) CS `{VBELNX}` ).
    cl_abap_unit_assert=>assert_true( temp159 ).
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
    FIELD-SYMBOLS <temp510> LIKE LINE OF ls_form-t_element.
    DATA temp511 LIKE sy-tabix.
    temp511 = sy-tabix.
    READ TABLE ls_form-t_element WITH KEY name = `Headline` ASSIGNING <temp510>.
    sy-tabix = temp511.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    ls_headline = <temp510>.
    FIELD-SYMBOLS <temp512> LIKE LINE OF ls_form-t_element.
    DATA temp513 LIKE sy-tabix.
    temp513 = sy-tabix.
    READ TABLE ls_form-t_element INDEX first_of( zabaputil_cl_util_pdf_form=>cs_type-table ) ASSIGNING <temp512>.
    sy-tabix = temp513.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    ls_table = <temp512>.
    DATA temp160 TYPE xsdboolean.
    temp160 = boolc( ls_headline-y > 85 ).
    cl_abap_unit_assert=>assert_true( temp160 ).
    DATA temp161 TYPE xsdboolean.
    temp161 = boolc( ls_table-y > ls_headline-y + ls_headline-h ).
    cl_abap_unit_assert=>assert_true( temp161 ).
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
    DATA temp514 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp514 ?= mo_test->app( ).
    lv_definition = temp514->mv_definition.
    mo_test->set_model( path = `/MV_TAB`
                        val  = `CLASS` ).
    mo_test->event( `TAB` ).
    DATA temp162 TYPE xsdboolean.
    temp162 = boolc( mo_test->view_xml( ) CS `type="Error"` ).
    cl_abap_unit_assert=>assert_false( temp162 ).
    mo_test->set_model( path = `/MV_DEFINITION`
                        val  = replace( val  = lv_definition
                                        sub  = `ENDCLASS.`
                                        with = `` ) ).
    mo_test->event( `MODEL` ).
    " the strip is drawn again with the view, as an error
    DATA temp163 TYPE xsdboolean.
    temp163 = boolc( mo_test->view_xml( ) CS `ENDCLASS. is missing` ).
    cl_abap_unit_assert=>assert_true( temp163 ).
    DATA temp164 TYPE xsdboolean.
    temp164 = boolc( mo_test->view_xml( ) CS `type="Error"` ).
    cl_abap_unit_assert=>assert_true( temp164 ).
  ENDMETHOD.

  METHOD export_for_702.
    DATA lv_call TYPE string.
    " the call for a release before 7.40: no NEW, no VALUE, a work area
    mo_test->event( `CODE` ).
    DATA temp515 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp515 ?= mo_test->app( ).
    lv_call = temp515->mv_call_classic.
    DATA temp165 TYPE xsdboolean.
    temp165 = boolc( lv_call CS `CREATE OBJECT lo_form.` ).
    cl_abap_unit_assert=>assert_true( temp165 ).
    DATA temp166 TYPE xsdboolean.
    temp166 = boolc( lv_call CS `DATA ls_t_items LIKE LINE OF lo_form->t_items.` ).
    cl_abap_unit_assert=>assert_true( temp166 ).
    DATA temp167 TYPE xsdboolean.
    temp167 = boolc( lv_call CS `APPEND ls_t_items TO lo_form->t_items.` ).
    cl_abap_unit_assert=>assert_true( temp167 ).
    DATA temp168 TYPE xsdboolean.
    temp168 = boolc( lv_call CS `NEW ` ).
    cl_abap_unit_assert=>assert_false( temp168 ).
    DATA temp169 TYPE xsdboolean.
    temp169 = boolc( lv_call CS `VALUE #` ).
    cl_abap_unit_assert=>assert_false( temp169 ).
    DATA temp170 TYPE xsdboolean.
    temp170 = boolc( lv_call CS `DATA(` ).
    cl_abap_unit_assert=>assert_false( temp170 ).
    DATA temp171 TYPE xsdboolean.
    temp171 = boolc( mo_test->popup_xml( ) CS `CALL_COPY_CLASSIC` ).
    cl_abap_unit_assert=>assert_true( temp171 ).
    mo_test->event( `CALL_COPY_CLASSIC` ).
    DATA temp172 TYPE xsdboolean.
    temp172 = boolc( mo_test->response( ) CS `CREATE OBJECT lo_form` ).
    cl_abap_unit_assert=>assert_true( temp172 ).
  ENDMETHOD.

  METHOD draft_is_stored.
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    DATA lo_fresh TYPE REF TO /z2ui5/cl_ui5_test.
    " after a change the class goes into the storage of the browser
    mo_test->event( `ADD_TEXT` ).
    DATA temp173 TYPE xsdboolean.
    temp173 = boolc( mo_test->response( ) CS `STORE_DATA` ).
    cl_abap_unit_assert=>assert_true( temp173 ).
    DATA temp516 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp516 ?= mo_test->app( ).
    lo_app = temp516.
    cl_abap_unit_assert=>assert_equals( exp = lo_app->code( ) act = lo_app->ms_draft-value ).
    cl_abap_unit_assert=>assert_equals( exp = `local` act = lo_app->ms_draft-type ).
    " the first view reads the draft, a view drawn again does not
    DATA temp517 TYPE REF TO /z2ui5/cl_pdf_editor.
    CREATE OBJECT temp517 TYPE /z2ui5/cl_pdf_editor.
    lo_fresh = /z2ui5/cl_ui5_test=>start( temp517 ).
    DATA temp174 TYPE xsdboolean.
    temp174 = boolc( lo_fresh->view_xml( ) CS `<z2ui5:Storage` ).
    cl_abap_unit_assert=>assert_true( temp174 ).
    DATA temp175 TYPE xsdboolean.
    temp175 = boolc( mo_test->view_xml( ) CS `<z2ui5:Storage` ).
    cl_abap_unit_assert=>assert_false( temp175 ).
  ENDMETHOD.

  METHOD draft_comes_back.
    " the storage hands the class of the last session over: it is opened
    DATA temp518 TYPE string_table.
    CLEAR temp518.
    INSERT a_class( ) INTO TABLE temp518.
    mo_test->event( val   = `DRAFT`
                    t_arg = temp518 ).
    cl_abap_unit_assert=>assert_equals( exp = `PDF Form Editor: zcl_not_here` act = mo_test->model( `/MV_TITLE` ) ).
    cl_abap_unit_assert=>assert_equals( exp = 1 act = lines( mo_test->messages( ) ) ).
    " what is no form changes nothing
    DATA temp520 TYPE string_table.
    CLEAR temp520.
    INSERT `no class at all` INTO TABLE temp520.
    mo_test->event( val   = `DRAFT`
                    t_arg = temp520 ).
    cl_abap_unit_assert=>assert_equals( exp = `PDF Form Editor: zcl_not_here` act = mo_test->model( `/MV_TITLE` ) ).
  ENDMETHOD.

  METHOD text_conditions_and_more.
    " a text printed only with a field filled, with markup, a bookmark
    DATA lv_text TYPE i.
    DATA ls_now1 TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA ls_element TYPE zabaputil_cl_util_pdf_form=>ty_s_element.
    lv_text = first_of( zabaputil_cl_util_pdf_form=>cs_type-text ).
    DATA temp522 TYPE string_table.
    CLEAR temp522.
    DATA temp62 LIKE LINE OF temp522.
    temp62 = |{ lv_text - 1 }|.
    INSERT temp62 INTO TABLE temp522.
    mo_test->event( val   = `SELECT`
                    t_arg = temp522 ).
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
    FIELD-SYMBOLS <temp524> LIKE LINE OF ls_now1-t_element.
    DATA temp525 LIKE sy-tabix.
    temp525 = sy-tabix.
    READ TABLE ls_now1-t_element INDEX lv_text ASSIGNING <temp524>.
    sy-tabix = temp525.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    ls_element = <temp524>.
    cl_abap_unit_assert=>assert_equals( exp = `VBELN` act = ls_element-condition ).
    cl_abap_unit_assert=>assert_true( ls_element-markup ).
    cl_abap_unit_assert=>assert_equals( exp = 1 act = ls_element-bookmark ).
    cl_abap_unit_assert=>assert_equals( exp = `J` act = ls_element-align ).
    DATA temp176 TYPE xsdboolean.
    temp176 = boolc( mo_test->model( |/MT_LIST/{ lv_text - 1 }/INFO| ) CS `if VBELN` ).
    cl_abap_unit_assert=>assert_true( temp176 ).
    cl_abap_unit_assert=>assert_equals( exp = `None` act = mo_test->model( |/MT_LIST/{ lv_text - 1 }/STATE| ) ).

    " a field the class does not have is marked as the placeholders are
    mo_test->set_model( path = `/MS_EDIT/CONDITION`
                        val  = `!NOPE` ).
    mo_test->event( `APPLY` ).
    cl_abap_unit_assert=>assert_equals( exp = `Warning` act = mo_test->model( |/MT_LIST/{ lv_text - 1 }/STATE| ) ).
    DATA temp177 TYPE xsdboolean.
    temp177 = boolc( mo_test->model( |/MT_LIST/{ lv_text - 1 }/STATUS| ) CS `condition !NOPE` ).
    cl_abap_unit_assert=>assert_true( temp177 ).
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
    FIELD-SYMBOLS <temp526> LIKE LINE OF ls_now2-t_element.
    DATA temp527 LIKE sy-tabix.
    temp527 = sy-tabix.
    READ TABLE ls_now2-t_element INDEX 1 ASSIGNING <temp526>.
    sy-tabix = temp527.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `QR` act = <temp526>-symbology ).
    DATA temp178 TYPE xsdboolean.
    temp178 = boolc( mo_test->model( `/MT_LIST/0/INFO` ) CS `QR` ).
    cl_abap_unit_assert=>assert_true( temp178 ).
    cl_abap_unit_assert=>assert_initial( mo_test->messages( ) ).
    DATA temp179 TYPE xsdboolean.
    temp179 = boolc( mo_test->model( `/MV_PREVIEW` ) CS `data:application/pdf;base64,` ).
    cl_abap_unit_assert=>assert_true( temp179 ).
    mo_test->set_model( path = `/MS_EDIT/SYMBOLOGY`
                        val  = `CODE128` ).
    mo_test->event( `APPLY` ).
    ls_now3 = form( ).
    FIELD-SYMBOLS <temp528> LIKE LINE OF ls_now3-t_element.
    DATA temp529 LIKE sy-tabix.
    temp529 = sy-tabix.
    READ TABLE ls_now3-t_element INDEX 1 ASSIGNING <temp528>.
    sy-tabix = temp529.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_initial( <temp528>-symbology ).
  ENDMETHOD.

  METHOD table_sums_and_lines.
    DATA lv_table TYPE i.
    DATA ls_now4 TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA ls_options TYPE zabaputil_cl_util_pdf_layout=>ty_s_table_options.
    lv_table = first_of( zabaputil_cl_util_pdf_form=>cs_type-table ).
    DATA temp530 TYPE string_table.
    CLEAR temp530.
    DATA temp63 LIKE LINE OF temp530.
    temp63 = |{ lv_table - 1 }|.
    INSERT temp63 INTO TABLE temp530.
    mo_test->event( val   = `SELECT`
                    t_arg = temp530 ).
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
    FIELD-SYMBOLS <temp532> LIKE LINE OF ls_now4-t_element.
    DATA temp533 LIKE sy-tabix.
    temp533 = sy-tabix.
    READ TABLE ls_now4-t_element INDEX lv_table ASSIGNING <temp532>.
    sy-tabix = temp533.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    ls_options = <temp532>-options.
    DATA temp534 TYPE string_table.
    CLEAR temp534.
    INSERT `LFIMG` INTO TABLE temp534.
    INSERT `POSNR` INTO TABLE temp534.
    cl_abap_unit_assert=>assert_equals( exp = temp534 act = ls_options-t_sum ).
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
    FIELD-SYMBOLS <temp536> LIKE LINE OF ls_form-t_element.
    DATA temp537 LIKE sy-tabix.
    temp537 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp536>.
    sy-tabix = temp537.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `REPEAT` act = <temp536>-type ).
    FIELD-SYMBOLS <temp538> LIKE LINE OF ls_form-t_element.
    DATA temp539 LIKE sy-tabix.
    temp539 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp538>.
    sy-tabix = temp539.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `T_ITEMS` act = <temp538>-source ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/ROWS` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MS_SHOW/BLOCK` ) ).
    mo_test->event( `ADD_TEXT` ).
    mo_test->set_model( path = `/MS_EDIT/TEXT`
                        val  = `{POSNR} {ARKTX}` ).
    FIELD-SYMBOLS <temp540> LIKE LINE OF ls_form-t_element.
    DATA temp541 LIKE sy-tabix.
    temp541 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp540>.
    sy-tabix = temp541.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    mo_test->set_model( path = `/MS_EDIT/BLOCK`
                        val  = <temp540>-name ).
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
    DATA temp542 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp542 ?= mo_test->app( ).
    ls_read = zabaputil_cl_util_pdf_form=>parse( zabaputil_cl_util_pdf_source=>form_text(
                        temp542->code( ) ) ).
    cl_abap_unit_assert=>assert_equals( exp = `Delivery` act = ls_read-header_first-center ).
  ENDMETHOD.

  METHOD field_with_a_format.
    DATA lv_text TYPE i.
    DATA lv_field TYPE i.
    DATA ls_now5 TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    lv_text = first_of( zabaputil_cl_util_pdf_form=>cs_type-text ).
    DATA temp543 TYPE string_table.
    CLEAR temp543.
    DATA temp64 LIKE LINE OF temp543.
    temp64 = |{ lv_text - 1 }|.
    INSERT temp64 INTO TABLE temp543.
    mo_test->event( val   = `SELECT`
                    t_arg = temp543 ).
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
    DATA temp545 TYPE string_table.
    CLEAR temp545.
    DATA temp65 LIKE LINE OF temp545.
    temp65 = |{ lv_field - 1 }|.
    INSERT temp65 INTO TABLE temp545.
    mo_test->event( val   = `FIELD`
                    t_arg = temp545 ).
    ls_now5 = form( ).
    FIELD-SYMBOLS <temp547> LIKE LINE OF ls_now5-t_element.
    DATA temp548 LIKE sy-tabix.
    temp548 = sy-tabix.
    READ TABLE ls_now5-t_element INDEX lv_text ASSIGNING <temp547>.
    sy-tabix = temp548.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `Shipped: {VBELN:date}` act = <temp547>-text ).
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
    DATA temp180 TYPE xsdboolean.
    temp180 = boolc( mo_test->model( `/MV_PREVIEW` ) CS `data:application/pdf;base64,` ).
    cl_abap_unit_assert=>assert_true( temp180 ).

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
    DATA temp181 TYPE xsdboolean.
    temp181 = boolc( mo_test->model( `/MV_CALL` ) CS `attach_invoice( lv_invoice_xml )` ).
    cl_abap_unit_assert=>assert_true( temp181 ).
    DATA temp182 TYPE xsdboolean.
    temp182 = boolc( mo_test->model( `/MV_CALL_CLASSIC` ) CS `attach_invoice` ).
    cl_abap_unit_assert=>assert_false( temp182 ).
  ENDMETHOD.

  METHOD canvas_symbology_and_block.
    " what the canvas draws a QR code and a block with, and what it moves
    DATA lv_row TYPE i.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA ls_barcode TYPE zabaputil_cl_util_pdf_form=>ty_s_element.
    DATA temp549 TYPE string_table.
    CLEAR temp549.
    INSERT `DELIVERY_CANVAS` INTO TABLE temp549.
    mo_test->event( val   = `SAMPLE`
                    t_arg = temp549 ).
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
    FIELD-SYMBOLS <temp551> LIKE LINE OF ls_form-t_element.
    DATA temp552 LIKE sy-tabix.
    temp552 = sy-tabix.
    READ TABLE ls_form-t_element INDEX lv_row + 1 ASSIGNING <temp551>.
    sy-tabix = temp552.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    ls_barcode = <temp551>.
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
    FIELD-SYMBOLS <temp553> LIKE LINE OF ls_form-t_element.
    DATA temp554 LIKE sy-tabix.
    temp554 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp553>.
    sy-tabix = temp554.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = zabaputil_cl_util_pdf_form=>cs_type-html act = <temp553>-type ).
    FIELD-SYMBOLS <temp555> LIKE LINE OF ls_form-t_element.
    DATA temp556 LIKE sy-tabix.
    temp556 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp555>.
    sy-tabix = temp556.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    DATA temp183 TYPE xsdboolean.
    temp183 = boolc( <temp555>-text CS `<h2>Heading</h2>` ).
    cl_abap_unit_assert=>assert_true( temp183 ).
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
    DATA temp184 TYPE xsdboolean.
    temp184 = boolc( mo_test->model( `/MV_PREVIEW` ) CS `data:application/pdf;base64,` ).
    cl_abap_unit_assert=>assert_true( temp184 ).

    " what is typed is the element
    mo_test->set_model( path = `/MS_EDIT/TEXT`
                        val  = `<p>Hello <b>world</b></p><p>second</p>` ).
    mo_test->set_model( path = `/MS_EDIT/RTL`
                        val  = abap_true ).
    mo_test->event( `APPLY` ).
    ls_form = form( ).
    FIELD-SYMBOLS <temp557> LIKE LINE OF ls_form-t_element.
    DATA temp558 LIKE sy-tabix.
    temp558 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp557>.
    sy-tabix = temp558.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `<p>Hello <b>world</b></p><p>second</p>` act = <temp557>-text ).
    FIELD-SYMBOLS <temp559> LIKE LINE OF ls_form-t_element.
    DATA temp560 LIKE sy-tabix.
    temp560 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp559>.
    sy-tabix = temp560.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_true( <temp559>-options-rtl ).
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
    DATA temp561 TYPE string_table.
    CLEAR temp561.
    DATA temp66 LIKE LINE OF temp561.
    temp66 = |{ lv_field - 1 }|.
    INSERT temp66 INTO TABLE temp561.
    mo_test->event( val   = `FIELD`
                    t_arg = temp561 ).
    ls_form = form( ).
    FIELD-SYMBOLS <temp563> LIKE LINE OF ls_form-t_element.
    DATA temp564 LIKE sy-tabix.
    temp564 = sy-tabix.
    READ TABLE ls_form-t_element INDEX first_of( zabaputil_cl_util_pdf_form=>cs_type-html ) ASSIGNING <temp563>.
    sy-tabix = temp564.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `<p>To: {ADDRESS-CITY}`
                                        act = <temp563>-text ).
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
    DATA temp565 TYPE string_table.
    CLEAR temp565.
    INSERT `DELIVERY_CANVAS` INTO TABLE temp565.
    mo_test->event( val   = `SAMPLE`
                    t_arg = temp565 ).
    mo_test->event( `NEW` ).
    mo_test->event( `ADD_HTML` ).
    ls_form = form( ).
    FIELD-SYMBOLS <temp567> LIKE LINE OF ls_form-t_element.
    DATA temp568 LIKE sy-tabix.
    temp568 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp567>.
    sy-tabix = temp568.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    lv_html = <temp567>-text.
    FIELD-SYMBOLS <temp569> LIKE LINE OF ls_form-t_element.
    DATA temp570 LIKE sy-tabix.
    temp570 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp569>.
    sy-tabix = temp570.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = 120 act = <temp569>-w ).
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
    FIELD-SYMBOLS <temp571> LIKE LINE OF ls_form-t_element.
    DATA temp572 LIKE sy-tabix.
    temp572 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp571>.
    sy-tabix = temp572.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = zabaputil_cl_util_pdf_form=>cs_type-html act = <temp571>-type ).
    FIELD-SYMBOLS <temp573> LIKE LINE OF ls_form-t_element.
    DATA temp574 LIKE sy-tabix.
    temp574 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp573>.
    sy-tabix = temp574.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = lv_html act = <temp573>-text ).
    FIELD-SYMBOLS <temp575> LIKE LINE OF ls_form-t_element.
    DATA temp576 LIKE sy-tabix.
    temp576 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp575>.
    sy-tabix = temp576.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = 35 act = <temp575>-x ).
    FIELD-SYMBOLS <temp577> LIKE LINE OF ls_form-t_element.
    DATA temp578 LIKE sy-tabix.
    temp578 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp577>.
    sy-tabix = temp578.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = 90 act = <temp577>-w ).
    " a text next to it is still a text the canvas can change
    mo_test->event( `ADD_TEXT` ).
    mo_test->set_model( path = `/MT_DESIGN/1/TEXT`
                        val  = `typed on the canvas` ).
    mo_test->event( `DESIGN` ).
    ls_form = form( ).
    FIELD-SYMBOLS <temp579> LIKE LINE OF ls_form-t_element.
    DATA temp580 LIKE sy-tabix.
    temp580 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 2 ASSIGNING <temp579>.
    sy-tabix = temp580.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `typed on the canvas` act = <temp579>-text ).
    FIELD-SYMBOLS <temp581> LIKE LINE OF ls_form-t_element.
    DATA temp582 LIKE sy-tabix.
    temp582 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp581>.
    sy-tabix = temp582.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = lv_html act = <temp581>-text ).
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
    DATA temp185 TYPE xsdboolean.
    temp185 = boolc( zabaputil_cl_util_pdf_form=>stringify( ls_form ) CS `<RTL>X</RTL>` ).
    cl_abap_unit_assert=>assert_true( temp185 ).
    mo_test->set_model( path = `/MS_HEAD/RTL`
                        val  = abap_false ).
    mo_test->event( `APPLY` ).
    cl_abap_unit_assert=>assert_false( form( )-rtl ).

    " one table alone
    lv_table = first_of( zabaputil_cl_util_pdf_form=>cs_type-table ).
    DATA temp583 TYPE string_table.
    CLEAR temp583.
    DATA temp67 LIKE LINE OF temp583.
    temp67 = |{ lv_table - 1 }|.
    INSERT temp67 INTO TABLE temp583.
    mo_test->event( val   = `SELECT`
                    t_arg = temp583 ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/RTL` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MS_EDIT/RTL` ) ).
    mo_test->set_model( path = `/MS_EDIT/RTL`
                        val  = abap_true ).
    mo_test->event( `APPLY` ).
    ls_form = form( ).
    FIELD-SYMBOLS <temp585> LIKE LINE OF ls_form-t_element.
    DATA temp586 LIKE sy-tabix.
    temp586 = sy-tabix.
    READ TABLE ls_form-t_element INDEX lv_table ASSIGNING <temp585>.
    sy-tabix = temp586.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_true( <temp585>-options-rtl ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_EDIT/RTL` ) ).
    " a text has no direction of its own
    DATA temp587 TYPE string_table.
    CLEAR temp587.
    DATA temp68 LIKE LINE OF temp587.
    temp68 = |{ first_of( zabaputil_cl_util_pdf_form=>cs_type-text ) - 1 }|.
    INSERT temp68 INTO TABLE temp587.
    mo_test->event( val   = `SELECT`
                    t_arg = temp587 ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MS_SHOW/RTL` ) ).
  ENDMETHOD.

ENDCLASS.
