CLASS ltcl_samples DEFINITION FINAL
  FOR TESTING RISK LEVEL HARMLESS DURATION SHORT.

  PRIVATE SECTION.

    METHODS eighteen_samples        FOR TESTING.
    METHODS what_a_form_can_do      FOR TESTING.
    METHODS sales_and_finance       FOR TESTING.
    METHODS logistics_scan          FOR TESTING.
    METHODS barcode_per_row         FOR TESTING.
    METHODS every_sample_is_a_class FOR TESTING.
    METHODS every_form_fits_its_class FOR TESTING.
    METHODS every_sample_prints     FOR TESTING.
    METHODS every_page_keeps_clear  FOR TESTING.
    METHODS bank_details_are_made_up FOR TESTING.
    METHODS unknown_is_the_first    FOR TESTING.

ENDCLASS.

CLASS ltcl_samples IMPLEMENTATION.

  METHOD eighteen_samples.
    DATA lt_sample TYPE /z2ui5/cl_pdf_samples=>ty_t_sample.
    DATA ls_sample LIKE LINE OF lt_sample.
    DATA ls_flow TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA ls_drawn TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    lt_sample = /z2ui5/cl_pdf_samples=>list( ).
    cl_abap_unit_assert=>assert_equals( exp = 18 act = lines( lt_sample ) ).
    LOOP AT lt_sample INTO ls_sample.
      cl_abap_unit_assert=>assert_not_initial( ls_sample-id ).
      cl_abap_unit_assert=>assert_not_initial( ls_sample-title ).
      cl_abap_unit_assert=>assert_not_initial( ls_sample-info ).
      DATA temp1 TYPE xsdboolean.
      temp1 = boolc( `,Sales,Finance,Logistics,Office,` CS |,{ ls_sample-group },| ).
      cl_abap_unit_assert=>assert_true( act = temp1
                                        msg = ls_sample-group ).
    ENDLOOP.
    " two layouts: forms that flow and forms that are drawn
    ls_flow = /z2ui5/cl_pdf_samples=>form( /z2ui5/cl_pdf_samples=>cs_id-delivery ).
    ls_drawn = /z2ui5/cl_pdf_samples=>form( /z2ui5/cl_pdf_samples=>cs_id-invoice ).
    cl_abap_unit_assert=>assert_false( ls_flow-absolute ).
    cl_abap_unit_assert=>assert_true( ls_drawn-absolute ).
  ENDMETHOD.

  METHOD sales_and_finance.
    " the groups follow each other in the menu, each sample once
    DATA lt_group TYPE string_table.
    DATA ls_sample TYPE /z2ui5/cl_pdf_samples=>ty_s_sample.
    DATA ls_dunning TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA ls_items TYPE zabaputil_cl_util_pdf_form=>ty_s_element.
    DATA ls_due TYPE zabaputil_cl_util_pdf_form=>ty_s_element.
    DATA ls_order TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA ls_barcode TYPE zabaputil_cl_util_pdf_form=>ty_s_element.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA temp1 TYPE /z2ui5/cl_pdf_samples=>ty_t_sample.
    temp1 = /z2ui5/cl_pdf_samples=>list( ).
    LOOP AT temp1 INTO ls_sample.
      FIELD-SYMBOLS <temp2> LIKE LINE OF lt_group.
      DATA temp3 LIKE sy-tabix.
      IF NOT ( lt_group IS INITIAL ).
        temp3 = sy-tabix.
        READ TABLE lt_group INDEX lines( lt_group ) ASSIGNING <temp2>.
        sy-tabix = temp3.
        IF sy-subrc <> 0.
          ASSERT 1 = 0.
        ENDIF.
      ENDIF.
      IF lt_group IS INITIAL OR <temp2> <> ls_sample-group.
        DATA temp2 TYPE xsdboolean.
        DATA temp8 LIKE sy-subrc.
        DATA temp10 LIKE sy-subrc.
        DATA temp13 LIKE sy-tabix.
        temp10 = sy-subrc.
        temp13 = sy-tabix.
        READ TABLE lt_group WITH KEY table_line = ls_sample-group TRANSPORTING NO FIELDS.
        temp8 = sy-subrc.
        sy-subrc = temp10.
        sy-tabix = temp13.
        temp2 = boolc( temp8 = 0 ).
        cl_abap_unit_assert=>assert_false( act = temp2
                                           msg = ls_sample-group ).
        INSERT ls_sample-group INTO TABLE lt_group.
      ENDIF.
    ENDLOOP.
    DATA temp4 TYPE string_table.
    CLEAR temp4.
    INSERT `Sales` INTO TABLE temp4.
    INSERT `Finance` INTO TABLE temp4.
    INSERT `Logistics` INTO TABLE temp4.
    INSERT `Office` INTO TABLE temp4.
    cl_abap_unit_assert=>assert_equals(
        exp = temp4
        act = lt_group ).

    " a dunning letter lists the overdue items and says what is due; the
    " order confirmation carries the barcode of the order
    ls_dunning = /z2ui5/cl_pdf_samples=>form( /z2ui5/cl_pdf_samples=>cs_id-dunning ).
    FIELD-SYMBOLS <temp6> LIKE LINE OF ls_dunning-t_element.
    DATA temp7 LIKE sy-tabix.
    temp7 = sy-tabix.
    READ TABLE ls_dunning-t_element WITH KEY name = `Overdue items` ASSIGNING <temp6>.
    sy-tabix = temp7.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    ls_items = <temp6>.
    FIELD-SYMBOLS <temp8> LIKE LINE OF ls_dunning-t_element.
    DATA temp9 LIKE sy-tabix.
    temp9 = sy-tabix.
    READ TABLE ls_dunning-t_element WITH KEY name = `Total due` ASSIGNING <temp8>.
    sy-tabix = temp9.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    ls_due = <temp8>.
    cl_abap_unit_assert=>assert_equals( exp = `T_ITEMS`
                                        act = ls_items-source ).
    DATA temp5 TYPE xsdboolean.
    temp5 = boolc( ls_due-text CS `{TOTAL_DUE}` ).
    cl_abap_unit_assert=>assert_true( temp5 ).
    ls_order = /z2ui5/cl_pdf_samples=>form( /z2ui5/cl_pdf_samples=>cs_id-order_confirm ).
    FIELD-SYMBOLS <temp10> LIKE LINE OF ls_order-t_element.
    DATA temp11 LIKE sy-tabix.
    temp11 = sy-tabix.
    READ TABLE ls_order-t_element WITH KEY type = zabaputil_cl_util_pdf_form=>cs_type-barcode ASSIGNING <temp10>.
    sy-tabix = temp11.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    ls_barcode = <temp10>.
    cl_abap_unit_assert=>assert_equals( exp = `{VBELN}`
                                        act = ls_barcode-text ).
    " every sample of sales and finance carries the logo
    DATA temp12 TYPE /z2ui5/cl_pdf_samples=>ty_t_sample.
    temp12 = /z2ui5/cl_pdf_samples=>list( ).
    LOOP AT temp12 INTO ls_sample
         WHERE group = /z2ui5/cl_pdf_samples=>cs_group-sales OR group = /z2ui5/cl_pdf_samples=>cs_group-finance.
      IF ls_sample-id CP `DELIVERY*`.
        CONTINUE.
      ENDIF.
      " as an element, or in the header of the first page
      ls_form = /z2ui5/cl_pdf_samples=>form( ls_sample-id ).
      DATA temp6 TYPE xsdboolean.
      DATA temp14 LIKE sy-subrc.
      READ TABLE ls_form-t_element WITH KEY name = `Logo` TRANSPORTING NO FIELDS.
      temp14 = sy-subrc.
      temp6 = boolc( temp14 = 0 OR ls_form-header_first-image IS NOT INITIAL ).
      cl_abap_unit_assert=>assert_true( act = temp6
                                        msg = ls_sample-id ).
    ENDLOOP.
  ENDMETHOD.

  METHOD barcode_per_row.
    " the goods receipt: the handling unit and its bin of every row as a
    " barcode to scan, the bars drawn in the printout
    DATA ls_form    TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA ls_element TYPE zabaputil_cl_util_pdf_form=>ty_s_element.
    DATA ls_column  TYPE zabaputil_cl_util_pdf_form=>ty_s_column.
    DATA lv_symbols TYPE string.
    DATA lr_data    TYPE REF TO data.
    DATA lv_content TYPE string.
    DATA lv_bars    TYPE i.
    FIELD-SYMBOLS <data>    TYPE data.
    FIELD-SYMBOLS <element> LIKE LINE OF ls_form-t_element.
    FIELD-SYMBOLS <column>  LIKE LINE OF <element>-t_column.

    ls_form = /z2ui5/cl_pdf_samples=>form( /z2ui5/cl_pdf_samples=>cs_id-goods_receipt ).
    READ TABLE ls_form-t_element WITH KEY type = zabaputil_cl_util_pdf_form=>cs_type-table INTO ls_element.
    cl_abap_unit_assert=>assert_subrc( ).
    LOOP AT ls_element-t_column INTO ls_column WHERE symbology IS NOT INITIAL.
      lv_symbols = lv_symbols && ls_column-name && ` `.
    ENDLOOP.
    cl_abap_unit_assert=>assert_equals( exp = `HU TO_BIN ` act = lv_symbols ).

    lr_data = zabaputil_cl_util_pdf_source=>sample_data(
                  /z2ui5/cl_pdf_samples=>definition( /z2ui5/cl_pdf_samples=>cs_id-goods_receipt ) ).
    " without the data there is nothing to print: a failure, not a dump
    cl_abap_unit_assert=>assert_bound( act = lr_data
                                       msg = `no sample data of the goods receipt` ).
    ASSIGN lr_data->* TO <data>.
    lv_content = zabaputil_cl_util_pdf_form=>build( val  = ls_form
                                               data = <data> )->page( 1 )->content( ).
    lv_bars = count( val = lv_content
                     sub = ` re f` ).

    " the same table with texts: only the bars of the receipt are left
    LOOP AT ls_form-t_element ASSIGNING <element> WHERE type = zabaputil_cl_util_pdf_form=>cs_type-table.
      LOOP AT <element>-t_column ASSIGNING <column>.
        CLEAR <column>-symbology.
      ENDLOOP.
    ENDLOOP.
    lv_content = zabaputil_cl_util_pdf_form=>build( val  = ls_form
                                               data = <data> )->page( 1 )->content( ).
    DATA temp7 TYPE xsdboolean.
    temp7 = boolc( lv_bars > count( val = lv_content
sub = ` re f` ) ).
    cl_abap_unit_assert=>assert_true( temp7 ).
  ENDMETHOD.

  METHOD logistics_scan.
    " the documents of a warehouse carry barcodes - the pallet label GS1
    " data, its SSCC last - and the logo, as bytes of a PNG
    DATA lv_barcodes TYPE i.
    DATA ls_sample TYPE /z2ui5/cl_pdf_samples=>ty_s_sample.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA ls_label TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA ls_last TYPE zabaputil_cl_util_pdf_form=>ty_s_element.
    DATA lv_logo TYPE xstring.
    DATA lo_logo TYPE REF TO zabaputil_cl_util_pdf_image.
    DATA temp13 TYPE /z2ui5/cl_pdf_samples=>ty_t_sample.
    temp13 = /z2ui5/cl_pdf_samples=>list( ).
    LOOP AT temp13 INTO ls_sample WHERE group = `Logistics`.
      ls_form = /z2ui5/cl_pdf_samples=>form( ls_sample-id ).
      DATA temp8 TYPE xsdboolean.
      DATA temp16 LIKE sy-subrc.
      DATA temp17 LIKE sy-subrc.
      DATA temp18 LIKE sy-tabix.
      temp17 = sy-subrc.
      temp18 = sy-tabix.
      READ TABLE ls_form-t_element WITH KEY type = zabaputil_cl_util_pdf_form=>cs_type-barcode TRANSPORTING NO FIELDS.
      temp16 = sy-subrc.
      sy-subrc = temp17.
      sy-tabix = temp18.
      temp8 = boolc( temp16 = 0 ).
      cl_abap_unit_assert=>assert_true(
          act = temp8
          msg = ls_sample-id ).
      DATA temp9 TYPE xsdboolean.
      DATA temp19 LIKE sy-subrc.
      DATA temp20 LIKE sy-subrc.
      DATA temp21 LIKE sy-tabix.
      temp20 = sy-subrc.
      temp21 = sy-tabix.
      READ TABLE ls_form-t_element WITH KEY type = zabaputil_cl_util_pdf_form=>cs_type-image TRANSPORTING NO FIELDS.
      temp19 = sy-subrc.
      sy-subrc = temp20.
      sy-tabix = temp21.
      temp9 = boolc( temp19 = 0 ).
      cl_abap_unit_assert=>assert_true(
          act = temp9
          msg = ls_sample-id ).
      LOOP AT ls_form-t_element TRANSPORTING NO FIELDS WHERE type = zabaputil_cl_util_pdf_form=>cs_type-barcode.
        lv_barcodes = lv_barcodes + 1.
      ENDLOOP.
    ENDLOOP.
    DATA temp10 TYPE xsdboolean.
    temp10 = boolc( lv_barcodes >= 6 ).
    cl_abap_unit_assert=>assert_true( temp10 ).

    ls_label = /z2ui5/cl_pdf_samples=>form( /z2ui5/cl_pdf_samples=>cs_id-pallet_label ).
    FIELD-SYMBOLS <temp14> LIKE LINE OF ls_label-t_element.
    DATA temp15 LIKE sy-tabix.
    temp15 = sy-tabix.
    READ TABLE ls_label-t_element INDEX lines( ls_label-t_element ) ASSIGNING <temp14>.
    sy-tabix = temp15.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    ls_last = <temp14>.
    cl_abap_unit_assert=>assert_equals( exp = `(00){SSCC}`
                                        act = ls_last-text ).
    cl_abap_unit_assert=>assert_equals( exp = `A5`
                                        act = ls_label-format ).

    lv_logo = /z2ui5/cl_pdf_samples=>logo( ).
    cl_abap_unit_assert=>assert_equals( exp = `89504E47`
                                        act = |{ lv_logo(4) }| ).
    CREATE OBJECT lo_logo EXPORTING content = lv_logo resource = `Im1`.
    cl_abap_unit_assert=>assert_equals( exp = 160
                                        act = lo_logo->width( ) ).
  ENDMETHOD.

  METHOD every_sample_is_a_class.
    " a definition somebody can maintain: a class with the interface of a
    " form and fields, each sample its own
    DATA lt_name TYPE string_table.
    DATA ls_sample TYPE /z2ui5/cl_pdf_samples=>ty_s_sample.
    DATA lv_definition TYPE string.
    DATA lv_name TYPE string.
    DATA lt_line TYPE string_table.
    DATA temp16 TYPE /z2ui5/cl_pdf_samples=>ty_t_sample.
    temp16 = /z2ui5/cl_pdf_samples=>list( ).
    LOOP AT temp16 INTO ls_sample.
      lv_definition = /z2ui5/cl_pdf_samples=>definition( ls_sample-id ).
      lv_name = zabaputil_cl_util_pdf_source=>class_name( lv_definition ).
      cl_abap_unit_assert=>assert_not_initial( act = lv_name
                                               msg = ls_sample-id ).
      DATA temp11 TYPE xsdboolean.
      DATA temp22 LIKE sy-subrc.
      READ TABLE lt_name WITH KEY table_line = lv_name TRANSPORTING NO FIELDS.
      temp22 = sy-subrc.
      temp11 = boolc( temp22 = 0 ).
      cl_abap_unit_assert=>assert_false( act = temp11
                                         msg = lv_name ).
      INSERT lv_name INTO TABLE lt_name.
      cl_abap_unit_assert=>assert_true( act = zabaputil_cl_util_pdf_source=>has_interface( lv_definition )
                                        msg = ls_sample-id ).
      cl_abap_unit_assert=>assert_not_initial( act = zabaputil_cl_util_pdf_source=>fields( lv_definition )
                                               msg = ls_sample-id ).
      cl_abap_unit_assert=>assert_equals( exp = lv_definition
                                          act = zabaputil_cl_util_pdf_source=>definition( lv_definition )
                                          msg = ls_sample-id ).
      " nothing the check of a definition has to say about it
      cl_abap_unit_assert=>assert_initial( act = zabaputil_cl_util_pdf_source=>check( lv_definition )
                                           msg = ls_sample-id ).
      " no line a source could not hold, nothing a system would trim
      SPLIT lv_definition AT |\n| INTO TABLE lt_line.
      DATA lv_line LIKE LINE OF lt_line.
      LOOP AT lt_line INTO lv_line.
        DATA temp12 TYPE xsdboolean.
        temp12 = boolc( strlen( lv_line ) <= 100 ).
        cl_abap_unit_assert=>assert_true( act = temp12
                                          msg = lv_line ).
      ENDLOOP.
    ENDLOOP.
  ENDMETHOD.

  METHOD every_form_fits_its_class.
    " what a form names, its class declares: every placeholder a value,
    " every table a table, every column a column of it
    DATA ls_sample TYPE /z2ui5/cl_pdf_samples=>ty_s_sample.
    DATA lv_definition TYPE string.
    DATA lt_field TYPE zabaputil_cl_util_pdf_form=>ty_t_field.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA lr_data TYPE REF TO data.
    FIELD-SYMBOLS <data> TYPE data.
    DATA lt_text TYPE string_table.
    FIELD-SYMBOLS <element> LIKE LINE OF ls_form-t_element.
    DATA lv_source TYPE string.
    FIELD-SYMBOLS <column> LIKE LINE OF <element>-t_column.
    DATA lv_text LIKE LINE OF lt_text.
    DATA lv_resolved TYPE string.
    DATA temp17 TYPE /z2ui5/cl_pdf_samples=>ty_t_sample.
    temp17 = /z2ui5/cl_pdf_samples=>list( ).
    LOOP AT temp17 INTO ls_sample.
      lv_definition = /z2ui5/cl_pdf_samples=>definition( ls_sample-id ).
      lt_field = zabaputil_cl_util_pdf_source=>fields( lv_definition ).
      ls_form = /z2ui5/cl_pdf_samples=>form( ls_sample-id ).
      lr_data = zabaputil_cl_util_pdf_source=>sample_data( lv_definition ).
      cl_abap_unit_assert=>assert_bound( act = lr_data
                                         msg = ls_sample-id ).
      ASSIGN lr_data->* TO <data>.


      DATA temp18 TYPE string_table.
      CLEAR temp18.
      INSERT ls_form-header INTO TABLE temp18.
      INSERT ls_form-footer INTO TABLE temp18.
      lt_text = temp18.
      LOOP AT ls_form-t_element ASSIGNING <element>.
        " a block names the components of a row: check( ) judges it
        IF <element>-block IS NOT INITIAL.
          CONTINUE.
        ENDIF.
        INSERT <element>-text INTO TABLE lt_text.
        IF <element>-type <> zabaputil_cl_util_pdf_form=>cs_type-table.
          CONTINUE.
        ENDIF.
        lv_source = to_upper( <element>-source ).
        DATA temp13 TYPE xsdboolean.
        DATA temp23 LIKE sy-subrc.
        READ TABLE lt_field WITH KEY path = lv_source kind = zabaputil_cl_util_pdf_form=>cs_field_kind-table TRANSPORTING NO FIELDS.
        temp23 = sy-subrc.
        temp13 = boolc( temp23 = 0 ).
        cl_abap_unit_assert=>assert_true(
            act = temp13
            msg = |{ ls_sample-id }: { lv_source }| ).
        LOOP AT <element>-t_column ASSIGNING <column>.
          DATA temp20 TYPE string.
          temp20 = to_upper( <column>-name ).
          DATA temp14 TYPE xsdboolean.
          DATA temp24 LIKE sy-subrc.
          READ TABLE lt_field WITH KEY path = temp20 kind = zabaputil_cl_util_pdf_form=>cs_field_kind-column parent = lv_source TRANSPORTING NO FIELDS.
          temp24 = sy-subrc.
          temp14 = boolc( temp24 = 0 ).
          cl_abap_unit_assert=>assert_true(
              act = temp14
              msg = |{ ls_sample-id }: { lv_source }-{ <column>-name }| ).
        ENDLOOP.
      ENDLOOP.

      " nothing the form names that the class does not declare
      cl_abap_unit_assert=>assert_initial( act = zabaputil_cl_util_pdf_form=>check( val  = ls_form
                                                                          data = <data> )
                                           msg = ls_sample-id ).

      " a placeholder that is no field stays as it is written
      LOOP AT lt_text INTO lv_text.
        lv_resolved = zabaputil_cl_util_pdf_form=>resolve( val  = lv_text
                                                        data = <data> ).
        lv_resolved = replace( val = lv_resolved sub = `{page}` with = `` occ = 0 ).
        lv_resolved = replace( val = lv_resolved sub = `{pages}` with = `` occ = 0 ).
        DATA temp15 TYPE xsdboolean.
        temp15 = boolc( lv_resolved CS `{` ).
        cl_abap_unit_assert=>assert_false( act = temp15
                                           msg = |{ ls_sample-id }: { lv_resolved }| ).
      ENDLOOP.
    ENDLOOP.
  ENDMETHOD.

  METHOD every_sample_prints.
    " with the sample values of its class, on one page, and its text reads
    " as the form again
    DATA ls_sample TYPE /z2ui5/cl_pdf_samples=>ty_s_sample.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA lr_data TYPE REF TO data.
    FIELD-SYMBOLS <data> TYPE data.
    DATA lo_pdf TYPE REF TO zabaputil_cl_util_pdf.
    DATA lv_file TYPE xstring.
    DATA temp21 TYPE /z2ui5/cl_pdf_samples=>ty_t_sample.
    temp21 = /z2ui5/cl_pdf_samples=>list( ).
    LOOP AT temp21 INTO ls_sample.
      ls_form = /z2ui5/cl_pdf_samples=>form( ls_sample-id ).
      lr_data = zabaputil_cl_util_pdf_source=>sample_data( /z2ui5/cl_pdf_samples=>definition( ls_sample-id ) ).
      cl_abap_unit_assert=>assert_bound( act = lr_data
                                         msg = ls_sample-id ).
      ASSIGN lr_data->* TO <data>.
      lo_pdf = zabaputil_cl_util_pdf_form=>build( val  = ls_form
                                               data = <data> ).
      cl_abap_unit_assert=>assert_equals( exp = 1
                                          act = lo_pdf->page_count( )
                                          msg = ls_sample-id ).
      lv_file = lo_pdf->render( ).
      cl_abap_unit_assert=>assert_equals( exp = `255044462D`
                                          act = |{ lv_file(5) }|
                                          msg = ls_sample-id ).
      cl_abap_unit_assert=>assert_equals(
          exp = ls_form
          act = zabaputil_cl_util_pdf_form=>parse( zabaputil_cl_util_pdf_form=>stringify( ls_form ) )
          msg = ls_sample-id ).
    ENDLOOP.
  ENDMETHOD.

  METHOD every_page_keeps_clear.
    " what stands on every page stands in a margin: on the second page the
    " flow, or a table that goes on, begins at the top margin - a sender
    " printed there would lie on its first row
    DATA ls_sample TYPE /z2ui5/cl_pdf_samples=>ty_s_sample.
    DATA ls_form TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA lv_bottom TYPE p LENGTH 8 DECIMALS 2.
    DATA lv_found TYPE string.
    FIELD-SYMBOLS <element> LIKE LINE OF ls_form-t_element.
    DATA temp22 TYPE /z2ui5/cl_pdf_samples=>ty_t_sample.
    temp22 = /z2ui5/cl_pdf_samples=>list( ).
    LOOP AT temp22 INTO ls_sample.
      ls_form = /z2ui5/cl_pdf_samples=>form( ls_sample-id ).
      " the samples are A4 or smaller: what is below this is in the bottom margin
      lv_bottom = 297 - ls_form-margin_bottom.
      IF ls_form-format = `A5`.
        lv_bottom = 210 - ls_form-margin_bottom.
      ENDIF.
      IF ls_form-orientation = `L`.
        CONTINUE.
      ENDIF.
      LOOP AT ls_form-t_element ASSIGNING <element> WHERE every_page = abap_true.
        IF ( <element>-y + <element>-h > ls_form-margin_top OR <element>-y >= ls_form-margin_top ) AND <element>-y < lv_bottom
            AND <element>-type <> zabaputil_cl_util_pdf_form=>cs_type-rect.
          lv_found = |{ lv_found } { ls_sample-id }/{ <element>-name }|.
        ENDIF.
      ENDLOOP.
    ENDLOOP.
    cl_abap_unit_assert=>assert_initial( act = lv_found
                                         msg = lv_found ).
  ENDMETHOD.

  METHOD bank_details_are_made_up.
    " a sample is read by everybody: the account it names is nobody's. An
    " IBAN in a form is one of zeros, so that no real one is printed by
    " accident - and no text of a sample holds two letters and twenty digits
    " of another kind
    DATA ls_sample TYPE /z2ui5/cl_pdf_samples=>ty_s_sample.
    DATA lv_text TYPE string.
    DATA lv_digits TYPE string.
    DATA lv_found TYPE string.
    DATA lv_at TYPE i.
    DATA temp23 TYPE /z2ui5/cl_pdf_samples=>ty_t_sample.
    temp23 = /z2ui5/cl_pdf_samples=>list( ).
    LOOP AT temp23 INTO ls_sample.
      lv_text = zabaputil_cl_util_pdf_form=>stringify( /z2ui5/cl_pdf_samples=>form( ls_sample-id ) ).
      lv_at = find( val = lv_text
                    sub = `IBAN DE` ).
      WHILE lv_at >= 0.
        lv_digits = condense( val  = substring( val = lv_text
                                                off = lv_at + 7
                                                len = nmin( val1 = 26
                                                            val2 = strlen( lv_text ) - lv_at - 7 ) )
                              from = ` `
                              to   = `` ).
        IF strlen( lv_digits ) >= 20 AND lv_digits(20) CN `0`.
          lv_found = |{ lv_found } { ls_sample-id }|.
        ENDIF.
        lv_at = find( val = lv_text
                      sub = `IBAN DE`
                      off = lv_at + 7 ).
      ENDWHILE.
    ENDLOOP.
    cl_abap_unit_assert=>assert_initial( act = lv_found
                                         msg = lv_found ).
  ENDMETHOD.

  METHOD what_a_form_can_do.
    " an invoice adds up per order and in total, over a page break, with
    " areas of three parts on every page and a first page of its own
    DATA ls_invoice TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA ls_items TYPE zabaputil_cl_util_pdf_form=>ty_s_element.
    DATA ls_discount TYPE zabaputil_cl_util_pdf_form=>ty_s_element.
    DATA ls_parcel TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA ls_fragile TYPE zabaputil_cl_util_pdf_form=>ty_s_element.
    DATA ls_packing TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA ls_repeat TYPE zabaputil_cl_util_pdf_form=>ty_s_element.
    DATA lv_in_block TYPE i.
    DATA ls_letter TYPE zabaputil_cl_util_pdf_form=>ty_s_form.
    DATA ls_body TYPE zabaputil_cl_util_pdf_form=>ty_s_element.
    ls_invoice = /z2ui5/cl_pdf_samples=>form( /z2ui5/cl_pdf_samples=>cs_id-invoice_totals ).
    FIELD-SYMBOLS <temp24> LIKE LINE OF ls_invoice-t_element.
    DATA temp25 LIKE sy-tabix.
    temp25 = sy-tabix.
    READ TABLE ls_invoice-t_element WITH KEY name = `Items` ASSIGNING <temp24>.
    sy-tabix = temp25.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    ls_items = <temp24>.
    DATA temp26 TYPE string_table.
    CLEAR temp26.
    INSERT `NETWR` INTO TABLE temp26.
    cl_abap_unit_assert=>assert_equals( exp = temp26 act = ls_items-options-t_sum ).
    cl_abap_unit_assert=>assert_equals( exp = `AUBEL` act = ls_items-options-group ).
    cl_abap_unit_assert=>assert_true( ls_items-options-carry ).
    cl_abap_unit_assert=>assert_true( ls_invoice-first_page ).
    DATA temp16 TYPE xsdboolean.
    temp16 = boolc( ls_invoice-footer_area-right CS `{pages}` ).
    cl_abap_unit_assert=>assert_true( temp16 ).
    FIELD-SYMBOLS <temp28> LIKE LINE OF ls_invoice-t_element.
    DATA temp29 LIKE sy-tabix.
    temp29 = sy-tabix.
    READ TABLE ls_invoice-t_element WITH KEY name = `Discount` ASSIGNING <temp28>.
    sy-tabix = temp29.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    ls_discount = <temp28>.
    cl_abap_unit_assert=>assert_equals( exp = `DISCOUNT` act = ls_discount-condition ).

    " a parcel: the three symbologies besides Code 128, and a turned
    " warning that is there only when it applies
    ls_parcel = /z2ui5/cl_pdf_samples=>form( /z2ui5/cl_pdf_samples=>cs_id-shipping_label ).
    DATA temp17 TYPE xsdboolean.
    DATA temp27 LIKE sy-subrc.
    DATA temp28 LIKE sy-subrc.
    DATA temp30 LIKE sy-tabix.
    temp28 = sy-subrc.
    temp30 = sy-tabix.
    READ TABLE ls_parcel-t_element WITH KEY symbology = `QR` TRANSPORTING NO FIELDS.
    temp27 = sy-subrc.
    sy-subrc = temp28.
    sy-tabix = temp30.
    temp17 = boolc( temp27 = 0 ).
    cl_abap_unit_assert=>assert_true( temp17 ).
    DATA temp18 TYPE xsdboolean.
    DATA temp32 LIKE sy-subrc.
    DATA temp34 LIKE sy-subrc.
    DATA temp36 LIKE sy-tabix.
    temp34 = sy-subrc.
    temp36 = sy-tabix.
    READ TABLE ls_parcel-t_element WITH KEY symbology = `DATAMATRIX` TRANSPORTING NO FIELDS.
    temp32 = sy-subrc.
    sy-subrc = temp34.
    sy-tabix = temp36.
    temp18 = boolc( temp32 = 0 ).
    cl_abap_unit_assert=>assert_true( temp18 ).
    DATA temp19 TYPE xsdboolean.
    DATA temp37 LIKE sy-subrc.
    DATA temp38 LIKE sy-subrc.
    DATA temp39 LIKE sy-tabix.
    temp38 = sy-subrc.
    temp39 = sy-tabix.
    READ TABLE ls_parcel-t_element WITH KEY symbology = `EAN13` TRANSPORTING NO FIELDS.
    temp37 = sy-subrc.
    sy-subrc = temp38.
    sy-tabix = temp39.
    temp19 = boolc( temp37 = 0 ).
    cl_abap_unit_assert=>assert_true( temp19 ).
    FIELD-SYMBOLS <temp30> LIKE LINE OF ls_parcel-t_element.
    DATA temp31 LIKE sy-tabix.
    temp31 = sy-tabix.
    READ TABLE ls_parcel-t_element WITH KEY name = `Fragile` ASSIGNING <temp30>.
    sy-tabix = temp31.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    ls_fragile = <temp30>.
    cl_abap_unit_assert=>assert_equals( exp = 90 act = ls_fragile-angle ).
    cl_abap_unit_assert=>assert_equals( exp = `FRAGILE` act = ls_fragile-condition ).

    " a packing list: a block per package
    ls_packing = /z2ui5/cl_pdf_samples=>form( /z2ui5/cl_pdf_samples=>cs_id-packing_list ).
    FIELD-SYMBOLS <temp32> LIKE LINE OF ls_packing-t_element.
    DATA temp33 LIKE sy-tabix.
    temp33 = sy-tabix.
    READ TABLE ls_packing-t_element WITH KEY type = zabaputil_cl_util_pdf_form=>cs_type-repeat ASSIGNING <temp32>.
    sy-tabix = temp33.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    ls_repeat = <temp32>.
    cl_abap_unit_assert=>assert_equals( exp = `T_PACKAGES` act = ls_repeat-source ).
    lv_in_block = 0.
    LOOP AT ls_packing-t_element TRANSPORTING NO FIELDS WHERE block = ls_repeat-name.
      lv_in_block = lv_in_block + 1.
    ENDLOOP.
    cl_abap_unit_assert=>assert_equals( exp = 4 act = lv_in_block ).

    " a letter on its paper - a PDF -, with markup and justified paragraphs
    ls_letter = /z2ui5/cl_pdf_samples=>form( /z2ui5/cl_pdf_samples=>cs_id-letterhead ).
    cl_abap_unit_assert=>assert_equals( exp = `255044462D` act = |{ ls_letter-background(5) }| ).
    FIELD-SYMBOLS <temp34> LIKE LINE OF ls_letter-t_element.
    DATA temp35 LIKE sy-tabix.
    temp35 = sy-tabix.
    READ TABLE ls_letter-t_element WITH KEY name = `Body` ASSIGNING <temp34>.
    sy-tabix = temp35.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    ls_body = <temp34>.
    cl_abap_unit_assert=>assert_true( ls_body-markup ).
    cl_abap_unit_assert=>assert_equals( exp = `J` act = ls_body-align ).
  ENDMETHOD.

  METHOD unknown_is_the_first.
    cl_abap_unit_assert=>assert_equals( exp = /z2ui5/cl_pdf_samples=>definition( /z2ui5/cl_pdf_samples=>cs_id-delivery )
                                        act = /z2ui5/cl_pdf_samples=>definition( `no such sample` ) ).
    cl_abap_unit_assert=>assert_equals( exp = /z2ui5/cl_pdf_samples=>form( /z2ui5/cl_pdf_samples=>cs_id-delivery )
                                        act = /z2ui5/cl_pdf_samples=>form( `` ) ).
    " lower case is the same sample
    cl_abap_unit_assert=>assert_equals( exp = /z2ui5/cl_pdf_samples=>form( /z2ui5/cl_pdf_samples=>cs_id-letter )
                                        act = /z2ui5/cl_pdf_samples=>form( `letter` ) ).
  ENDMETHOD.

ENDCLASS.
